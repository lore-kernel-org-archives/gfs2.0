Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921048;
	b=rXuIm9Plipjzf+bVbVdWGO4JJDieY69SyQmiDJl2ULaywG961Stq5RVufnhNHUQqvXiB
	 q7QVd1Z+Wy7ESSI5Y9WRxhoxnzJBbVEHmjQnZzCr2rk0BHokirVHVoSUitokGhmqSyVsz
	 Smy2QejLbHy2+H+qBo9CrK0enO8WiDgeYGkMZ+9cAE8lbOSotQbmbZXqf4EItQ4JOjZbM
	 xn3Zj99pC0Tc8anb8oU1pFX7+9KGngXOcbUMqfGbzdWL+TFHP8ftgaI7TWSP1lOWQe25B
	 QqoIA8h7X7wD7DIjhNqrAkpGPIrNCnN4FlAPC0tVMyJ1rCO474+oWyoGf/ps2A/8gqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921048;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=On51G71fzauACdB2b3iZ4TdoCgQmFmh3DAdDXEDkZ0M=;
	b=L1Tc1Sw5v7/YZQ001bOu4FmQmJVxgTiPiE0ptFPfpAEptzYVKzMqvalTQFs6C/+Of9AK
	 CZ1yzCXiVdAQhKzklpmNEyVNyi7/avxZu2Xqn3ddHaYuh6WnDmahBsRUzUNZDpRsgjZfi
	 TArnbbFpV/5zmFcVKJkF8Sjzr1zI5+lM2GKOn539GOhlpor06Gnn6GnK3lhjyz9xucUcI
	 6ba7i3rv5PaUmDBi0kgn/pw4gVmYO2Dudd0A5u5dkADY4Qm6H4AFt2QzcM5sRw9BPsdlA
	 bcZnZ00oeEoIUF4kHuNseQoKYFnY340BdHISS1vz1TQhi62vqjA7gA4drCV1T1Sr05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o8q7KL+Y;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D894E606A31A
	for <gfs2@lists.linux.dev>; Tue, 22 Dec 2026 06:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D894E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o8q7KL+Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=On
	51G71fzauACdB2b3iZ4TdoCgQmFmh3DAdDXEDkZ0M=; b=o8q7KL+YRWDTH1H883
	TXeSqFmFxiKGEZS3FpIBfCMSrzORhA5jlYT2Zc64Ow7nTi/AqslFgIM6usaJDnFt
	Fik7inTCKmcQK+JA6zR5hc3qhTtnrhxcVK/FYiZ9oimBZpQ3M0Jz/zESh/B9nLtB
	CCPtDqg/WUiWUu7ZmKklJ6DBY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wCHjJUTGSprBMk9Pg--.54964S2;
	Tue, 22 Dec 2026 14:30:43 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: gfs2@lists.linux.dev
Cc: agruenba@redhat.com
Subject: [PATCH] gfs2: detect cycles in directory leaf chains
Date: Tue, 22 Dec 2026 06:30:43 +0000
Message-Id: <20261222063043.1681705-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wCHjJUTGSprBMk9Pg--.54964S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtr13KFW7KF45tr1ruF4UArb_yoW7uF13pr
	Wjy3s0qrs5Gr47uF1SyrWFvw13KayfJFWUJry7G39YyF12qr9aq3WxKw4avFW5KrWrG3W2
	qF4YgF1agr48tF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Up6wZUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BOvvWsqGROQ8AAA36

gfs2: detect cycles in directory leaf chains

The lf_next field links overflow leaves. Directory reads, lookups, leaf
allocation, and deallocation follow this chain until a zero pointer is
found, but do not detect cycles. A malformed GFS2 image can therefore make
directory operations loop indefinitely.

Track each chain with Brent's cycle detection algorithm using constant
space. Treat a repeated block as an inode consistency error so GFS2
withdraws the filesystem and returns -EIO.

Fixes: c752666c17f8 ("[GFS2] Fix bug in directory code and tidy up")
Fixes: 71b86f562b5e ("[GFS2] Further updates to dir and logging code")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: x86-64 bzImage build; QEMU baseline and patched runs; clean-image
        control; git apply --check;
        scripts/checkpatch.pl --no-tree --strict.
Reproducer: Available to maintainers on request.
Patch summary: https://gist.github.com/shaos26/d47fcd82aa72035a18133e36dfd73717

 fs/gfs2/dir.c |   56 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
index 52248d7eb075a..785e0a2d29728 100644
--- a/fs/gfs2/dir.c
+++ b/fs/gfs2/dir.c
@@ -61,6 +61,7 @@
 #include <linux/vmalloc.h>
 #include <linux/bio.h>
 #include <linux/log2.h>
+#include <linux/limits.h>
 
 #include "gfs2.h"
 #include "incore.h"
@@ -779,6 +780,41 @@ static int get_leaf(struct gfs2_inode *dip, u64 leaf_no,
 	return error;
 }
 
+/* Use Brent's algorithm to detect leaf-chain cycles with constant space. */
+struct gfs2_leaf_chain {
+	u64 checkpoint;
+	u64 power;
+	u64 steps;
+};
+
+static void gfs2_leaf_chain_init(struct gfs2_leaf_chain *chain, u64 first)
+{
+	chain->checkpoint = first;
+	chain->power = 1;
+	chain->steps = 0;
+}
+
+static int gfs2_leaf_chain_check(struct gfs2_inode *dip,
+				 struct gfs2_leaf_chain *chain, u64 next)
+{
+	if (!next)
+		return 0;
+
+	if (next == chain->checkpoint) {
+		gfs2_consist_inode(dip);
+		return -EIO;
+	}
+
+	if (++chain->steps == chain->power) {
+		chain->checkpoint = next;
+		if (chain->power <= U64_MAX / 2)
+			chain->power *= 2;
+		chain->steps = 0;
+	}
+
+	return 0;
+}
+
 /**
  * get_leaf_nr - Get a leaf number associated with the index
  * @dip: The GFS2 inode
@@ -827,6 +863,7 @@ static struct gfs2_dirent *gfs2_dirent_search(struct inode *inode,
 
 	if (ip->i_diskflags & GFS2_DIF_EXHASH) {
 		struct gfs2_leaf *leaf;
+		struct gfs2_leaf_chain chain;
 		unsigned int hsize = BIT(ip->i_depth);
 		unsigned int index;
 		u64 ln;
@@ -839,6 +876,7 @@ static struct gfs2_dirent *gfs2_dirent_search(struct inode *inode,
 		error = get_first_leaf(ip, index, &bh);
 		if (error)
 			return ERR_PTR(error);
+		gfs2_leaf_chain_init(&chain, bh->b_blocknr);
 		do {
 			dent = gfs2_dirent_scan(inode, bh->b_data, bh->b_size,
 						scan, name, NULL);
@@ -849,6 +887,9 @@ static struct gfs2_dirent *gfs2_dirent_search(struct inode *inode,
 			brelse(bh);
 			if (!ln)
 				break;
+			error = gfs2_leaf_chain_check(ip, &chain, ln);
+			if (error)
+				return ERR_PTR(error);
 
 			error = get_leaf(ip, ln, &bh);
 		} while(!error);
@@ -1384,6 +1425,7 @@ static int gfs2_dir_read_leaf(struct inode *inode, struct dir_context *ctx,
 	struct gfs2_sbd *sdp = GFS2_SB(inode);
 	struct buffer_head *bh;
 	struct gfs2_leaf *lf;
+	struct gfs2_leaf_chain chain;
 	unsigned entries = 0, entries2 = 0;
 	unsigned leaves = 0, leaf = 0, offset, sort_offset;
 	struct gfs2_dirent **darr, *dent;
@@ -1391,6 +1433,7 @@ static int gfs2_dir_read_leaf(struct inode *inode, struct dir_context *ctx,
 	struct buffer_head **larr;
 	int error, i, need_sort = 0, sort_id;
 	u64 lfn = leaf_no;
+	gfs2_leaf_chain_init(&chain, leaf_no);
 
 	do {
 		error = get_leaf(ip, lfn, &bh);
@@ -1403,6 +1446,9 @@ static int gfs2_dir_read_leaf(struct inode *inode, struct dir_context *ctx,
 		leaves++;
 		lfn = be64_to_cpu(lf->lf_next);
 		brelse(bh);
+		error = gfs2_leaf_chain_check(ip, &chain, lfn);
+		if (error)
+			goto out;
 	} while(lfn);
 
 	if (*depth < GFS2_DIR_MAX_DEPTH || !sdp->sd_args.ar_loccookie) {
@@ -1737,6 +1783,7 @@ static int dir_new_leaf(struct inode *inode, const struct qstr *name)
 	struct gfs2_glock *gl = gfs2_inode_glock(inode);
 	struct gfs2_inode *ip = GFS2_I(inode);
 	struct gfs2_leaf *leaf, *oleaf;
+	struct gfs2_leaf_chain chain;
 	u32 dist = 1;
 	int error;
 	u32 index;
@@ -1746,6 +1793,7 @@ static int dir_new_leaf(struct inode *inode, const struct qstr *name)
 	error = get_first_leaf(ip, index, &obh);
 	if (error)
 		return error;
+	gfs2_leaf_chain_init(&chain, obh->b_blocknr);
 	do {
 		dist++;
 		oleaf = (struct gfs2_leaf *)obh->b_data;
@@ -1753,6 +1801,9 @@ static int dir_new_leaf(struct inode *inode, const struct qstr *name)
 		if (!bn)
 			break;
 		brelse(obh);
+		error = gfs2_leaf_chain_check(ip, &chain, bn);
+		if (error)
+			return error;
 		error = get_leaf(ip, bn, &obh);
 		if (error)
 			return error;
@@ -1991,6 +2042,7 @@ static int leaf_dealloc(struct gfs2_inode *dip, u32 index, u32 len,
 	struct gfs2_leaf *tmp_leaf;
 	struct gfs2_rgrp_list rlist;
 	struct buffer_head *bh, *dibh;
+	struct gfs2_leaf_chain chain;
 	u64 blk, nblk;
 	unsigned int rg_blocks = 0, l_blocks = 0;
 	char *ht;
@@ -2015,6 +2067,7 @@ static int leaf_dealloc(struct gfs2_inode *dip, u32 index, u32 len,
 
 	/*  Count the number of leaves  */
 	bh = leaf_bh;
+	gfs2_leaf_chain_init(&chain, leaf_no);
 
 	for (blk = leaf_no; blk; blk = nblk) {
 		if (blk != leaf_no) {
@@ -2029,6 +2082,9 @@ static int leaf_dealloc(struct gfs2_inode *dip, u32 index, u32 len,
 
 		gfs2_rlist_add(dip, &rlist, blk);
 		l_blocks++;
+		error = gfs2_leaf_chain_check(dip, &chain, nblk);
+		if (error)
+			goto out_rlist;
 	}
 
 	gfs2_rlist_alloc(&rlist, LM_ST_EXCLUSIVE, LM_FLAG_NODE_SCOPE);

