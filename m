Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221102;
	b=Jukgh5Uns7k+fN9bSa7vD8AJySrpINyPYXOoCeHAhO9zgbNIiCh0EDVa2dOMGFYiCRgK
	 g+2EMbLoyweR238YgbrlFulU4JtjC1fhZTzjlDYTRgEQcEBGuK9zQ3/uZquhDmEoTrWLV
	 FSZVSTd8nxJqTV0jCex61O1LgCGWmrtVjSkVIGvg/BGbhhbyPX8Jx/D7ajll3Lbh+Glb1
	 Kjys+qSzg9NPELBhIjycSQR5sdr4BOpliD6QDxNgaxzkxEKIdZRhrCgqCAXSwrVZLZJXK
	 Y1XUoiF1hnYK+QUK2Oe37f+EIFjGHH42Vl4n7GBd9aqcsseWNPpxlcIlmQrpoJp/ueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221102;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gmWUi2J8YYr6Q8j2Iy/DJwxxBLP8tVEwbGN3FeloMBE=;
	b=rxwDp91YMG66NYsVhm+SXZF3wOPT+CMskqDI9fAvDQMvsJxTQfnvyWFh0pXcVHBTfng/
	 se6rWznddc/UoP4Jm7ntsCUgpiY6u4O3VC3v3j9vpskHhOj3bRISD2HcSHXj9EqEzyzFK
	 RT/gtXROaizsJ7ulZ0me8RvVhThcaL2URIqM30y98Z4wkgmdtZBcjCJul29i6YfFZ5bbY
	 Iym6qhyDJs43jBqHjXXECkaqQZCNMwV9u3TzrEwfJ96zgBsI2Xl6OrH79+2hW3THsTIwb
	 pwmCB2k5OFwJEH2au/OKgLQU63lHcuUz6W4mu2RaSUfhWgRd4DL+AUkmWGZBr6mFCFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (unknown [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8997606A338
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 14:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8997606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from mewpvdipd1070.citrite.net (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 524668548087;
	Wed,  2 Dec 2026 09:16:26 -0500 (EST)
From: Mark Syms <mark.syms@citrix.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Mark Syms <mark.syms@citrix.com>,
	gfs2@lists.linux.dev
Subject: [PATCH] gfs2: Revalidate the cached writeback mapping after a punch
Date: Wed,  2 Dec 2026 14:18:13 +0000
Message-ID: <20261202141814.668810-1-mark.syms@citrix.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

gfs2_writeback_range() keeps using the mapping cached in wpc->iomap
for every folio it covers, but punch_hole() can free blocks inside
that mapping while writeback is still walking the file.

This happens on an ordinary buffered write. gfs2_file_buffered_write()
runs with page faults disabled, so a source page that is not resident
makes the write come up short, and gfs2_iomap_end() punches the
unwritten blocks it had just allocated. The retry allocates new
blocks, but writeback writes the retried folios to the freed ones
through the stale mapping. The new blocks are never written and keep
whatever they held before, exposing another file's data. On a
cluster the freed blocks may already belong to another node.

Found in XenServer, where suspend images on GFS2 picked up other
guests' memory. A reproducer that writes 512 KiB extents from a buffer
whose tail is repeatedly dropped with MADV_DONTNEED, with
sync_file_range() running alongside, corrupted 11 blocks in 20 rounds
before this change and none after.

Count deallocations per inode and reuse the cached mapping only while
the count is unchanged.

Signed-off-by: Mark Syms <mark.syms@citrix.com>
---
 fs/gfs2/bmap.c   | 13 +++++++++++--
 fs/gfs2/incore.h |  1 +
 fs/gfs2/super.c  |  1 +
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
index 35b0d8d41..9be06b8be 100644
--- a/fs/gfs2/bmap.c
+++ b/fs/gfs2/bmap.c
@@ -1999,6 +1999,9 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
 	}
 
 out:
+	/* Writeback may hold a mapping to the blocks just freed. */
+	smp_mb__before_atomic();
+	atomic_inc(&ip->i_dealloc_seq);
 	if (gfs2_holder_initialized(&rd_gh))
 		gfs2_glock_dq_uninit(&rd_gh);
 	if (current->journal_info) {
@@ -2515,17 +2518,23 @@ int __gfs2_punch_hole(struct file *file, loff_t offset, loff_t length)
 static ssize_t gfs2_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
-	if (WARN_ON_ONCE(gfs2_is_stuffed(GFS2_I(wpc->inode))))
+	struct gfs2_inode *ip = GFS2_I(wpc->inode);
+	u32 seq;
+
+	if (WARN_ON_ONCE(gfs2_is_stuffed(ip)))
 		return -EIO;
 
+	seq = atomic_read_acquire(&ip->i_dealloc_seq);
 	if (offset < wpc->iomap.offset ||
-	    offset >= wpc->iomap.offset + wpc->iomap.length) {
+	    offset >= wpc->iomap.offset + wpc->iomap.length ||
+	    wpc->iomap.validity_cookie != seq) {
 		int ret;
 
 		memset(&wpc->iomap, 0, sizeof(wpc->iomap));
 		ret = gfs2_iomap_get(wpc->inode, offset, INT_MAX, &wpc->iomap);
 		if (ret)
 			return ret;
+		wpc->iomap.validity_cookie = seq;
 	}
 
 	return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);
diff --git a/fs/gfs2/incore.h b/fs/gfs2/incore.h
index 1ff19f87d..997c9de9b 100644
--- a/fs/gfs2/incore.h
+++ b/fs/gfs2/incore.h
@@ -414,6 +414,7 @@ struct gfs2_inode {
 	struct gfs2_blkreserv i_res; /* rgrp multi-block reservation */
 	u64 i_goal;	/* goal block for allocations */
 	atomic_t i_sizehint;  /* hint of the write size */
+	atomic_t i_dealloc_seq; /* bumped when blocks are deallocated */
 	struct rw_semaphore i_rw_mutex;
 	struct list_head i_ordered;
 	__be64 *i_hash_cache;
diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index c7777b856..f89e18317 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -1551,6 +1551,7 @@ static struct inode *gfs2_alloc_inode(struct super_block *sb)
 	RB_CLEAR_NODE(&ip->i_res.rs_node);
 	ip->i_diskflags = 0;
 	ip->i_rahead = 0;
+	atomic_set(&ip->i_dealloc_seq, 0);
 	return &ip->i_inode;
 }
 
-- 
2.56.0

