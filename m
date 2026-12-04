Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400536;
	b=DXoIVRpoug5uMpKkAToGlW5yxR6oXdYhm6NXT0YY1BTw0NJiYCzcJALVNmO8EaefExqi
	 SY78oFyUgF0ZEwsJpqJtCj7957MKIexm5eSNICWmnysfVnXkXWH5kpvk3S5QcUsxCWwLL
	 2vVSy1cDrtnogjuRQ8BPQkbyJNwAU6p5JczEQOZp6LtLddDOloXiOjxa9fLdn6/JCA/nT
	 HiPno8x1DkgFnFS0h8SCSLMll9Bk4rK2D1TyES8vpE+qH0uL4vgm72e/naKdJiaQMwTTL
	 T4rhh2PErwHHbL5022fUuiP+lGUk9y3IOduWofL/dfhCvW8DkFF2jlMeuOFVTV4g2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400536;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uzpgyWcuVHQBRxnTsoUUHv4yzz/osgwQqsTZMpQeh6k=;
	b=Q2X7dhQJ/XS4ARWg4WO2EdpQoqflNzrUSklUp6vNs/nKdzLoTv841JPxMnb33kMZiZN4
	 wwx6HI4HgEWGwudILwpkfxroXYfwRDc+80JVolfA4fq+YKpWO2fJOovI+OQoVOsfSE/Kl
	 YeYQt9uHzwMy6OsGZ/1Ch/JBM1mLCz5yiA0D8sVjzSsAxAmRAGSPgaNM6Cp1SC/gEgLSf
	 VWrWf4dXacgg7xKw50BY1mJ6mQOC/Oo+JzI5WMMzxUS9JeYvFCCXUxH/EpFHze9r7eD/B
	 e7UTUyaUGF9NW460r1td44NRznpI2211YlLD1Lcnxi/HBmv2bpxvfzkGQQ+IL9km/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (unknown [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C57606A32D
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 16:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from mewpvdipd1070.citrite.net (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id E020B8600174;
	Fri,  4 Dec 2026 11:07:02 -0500 (EST)
From: Mark Syms <mark.syms@citrix.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Mark Syms <mark.syms@citrix.com>,
	gfs2@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] gfs2: Revalidate the cached writeback mapping after a punch
Date: Fri,  4 Dec 2026 16:08:52 +0000
Message-ID: <b343c8ea19e798312edda5237e673ae0a6b7d1fa.1796393524.git.mark.syms@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796393524.git.mark.syms@citrix.com>
References: <20261202155751.690482-1-mark.syms@citrix.com> <cover.1796393524.git.mark.syms@citrix.com>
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

Count block allocations and deallocations per inode.  In writeback,
treat a mapping as valid only while the count is unchanged.

Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
Cc: Christoph Hellwig <hch@lst.de>
Cc: stable@vger.kernel.org
Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Mark Syms <mark.syms@citrix.com>
---
 fs/gfs2/bmap.c   | 35 +++++++++++++++++++++++++++++++++--
 fs/gfs2/incore.h |  1 +
 fs/gfs2/super.c  |  1 +
 3 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
index bb9cd9ef8329..087362bc76c5 100644
--- a/fs/gfs2/bmap.c
+++ b/fs/gfs2/bmap.c
@@ -88,6 +88,20 @@ static int gfs2_unstuffer_folio(struct gfs2_inode *ip, struct buffer_head *dibh,
 	return 0;
 }
 
+/* Callers hold i_rw_mutex for write; gfs2_iomap_valid() reads locklessly. */
+static u64 gfs2_update_mapping_seq(struct gfs2_inode *ip)
+{
+	u64 seq = ip->i_mapping_seq + 1;
+
+	WRITE_ONCE(ip->i_mapping_seq, seq);
+	return seq;
+}
+
+static bool gfs2_iomap_valid(struct inode *inode, const struct iomap *iomap)
+{
+	return iomap->validity_cookie == READ_ONCE(GFS2_I(inode)->i_mapping_seq);
+}
+
 static int __gfs2_unstuff_inode(struct gfs2_inode *ip, struct folio *folio)
 {
 	struct inode *inode = &ip->i_inode;
@@ -167,6 +181,8 @@ int gfs2_unstuff_dinode(struct gfs2_inode *ip)
 	if (IS_ERR(folio))
 		goto out;
 	error = __gfs2_unstuff_inode(ip, folio);
+	if (!error)
+		gfs2_update_mapping_seq(ip);
 	folio_unlock(folio);
 	folio_put(folio);
 out:
@@ -780,6 +796,7 @@ static int __gfs2_iomap_alloc(struct inode *inode, struct iomap *iomap,
 	ip->i_height = mp->mp_fheight;
 	gfs2_add_inode_blocks(&ip->i_inode, alloced);
 	gfs2_dinode_out(ip, dibh->b_data);
+	iomap->validity_cookie = gfs2_update_mapping_seq(ip);
 out:
 	up_write(&ip->i_rw_mutex);
 	return ret;
@@ -862,6 +879,7 @@ static int __gfs2_iomap_get(struct inode *inode, loff_t pos, loff_t length,
 		return -EINVAL;
 
 	down_read(&ip->i_rw_mutex);
+	iomap->validity_cookie = READ_ONCE(ip->i_mapping_seq);
 
 	ret = gfs2_meta_inode_buffer(ip, &dibh);
 	if (ret)
@@ -1011,9 +1029,18 @@ static void gfs2_iomap_put_folio(struct inode *inode, loff_t pos,
 	}
 }
 
+/*
+ * gfs2 holds the inode glock of the affected inode across iomap operations.
+ * This prevents mappings from being invalidated, so .iomap_valid doesn't need
+ * to be wired up here.
+ *
+ * The one exception is writeback; see gfs2_writeback_range() for that.
+ */
+
 const struct iomap_write_ops gfs2_iomap_write_ops = {
 	.get_folio = gfs2_iomap_get_folio,
 	.put_folio = gfs2_iomap_put_folio,
+	/* .iomap_valid = gfs2_iomap_valid, */
 };
 
 static int gfs2_iomap_begin_write(struct inode *inode, loff_t pos,
@@ -1627,6 +1654,7 @@ static int sweep_bh_for_rgrps(struct gfs2_inode *ip, struct gfs2_holder *rd_gh,
 			gfs2_trans_add_meta(gl, dibh);
 			gfs2_dinode_out(ip, dibh->b_data);
 			brelse(dibh);
+			gfs2_update_mapping_seq(ip);
 			up_write(&ip->i_rw_mutex);
 			gfs2_trans_end(sdp);
 			buf_in_tr = false;
@@ -1983,7 +2011,9 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
 
 out:
 	if (btotal) {
-		if (current->journal_info == NULL) {
+		if (current->journal_info) {
+			gfs2_update_mapping_seq(ip);
+		} else {
 			int ret2;
 
 			ret2 = gfs2_trans_begin(sdp, RES_DINODE + RES_STATFS +
@@ -2523,7 +2553,8 @@ static ssize_t gfs2_writeback_range(struct iomap_writepage_ctx *wpc,
 		return -EIO;
 
 	if (offset < wpc->iomap.offset ||
-	    offset >= wpc->iomap.offset + wpc->iomap.length) {
+	    offset >= wpc->iomap.offset + wpc->iomap.length ||
+	    !gfs2_iomap_valid(wpc->inode, &wpc->iomap)) {
 		int ret;
 
 		memset(&wpc->iomap, 0, sizeof(wpc->iomap));
diff --git a/fs/gfs2/incore.h b/fs/gfs2/incore.h
index 1ff19f87d3bd..21997b05fdad 100644
--- a/fs/gfs2/incore.h
+++ b/fs/gfs2/incore.h
@@ -414,6 +414,7 @@ struct gfs2_inode {
 	struct gfs2_blkreserv i_res; /* rgrp multi-block reservation */
 	u64 i_goal;	/* goal block for allocations */
 	atomic_t i_sizehint;  /* hint of the write size */
+	u64 i_mapping_seq; /* changes when blocks are allocated or freed */
 	struct rw_semaphore i_rw_mutex;
 	struct list_head i_ordered;
 	__be64 *i_hash_cache;
diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index c7777b8565a2..70d1fe5d0964 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -1551,6 +1551,7 @@ static struct inode *gfs2_alloc_inode(struct super_block *sb)
 	RB_CLEAR_NODE(&ip->i_res.rs_node);
 	ip->i_diskflags = 0;
 	ip->i_rahead = 0;
+	ip->i_mapping_seq = 0;
 	return &ip->i_inode;
 }
 
-- 
2.56.0

