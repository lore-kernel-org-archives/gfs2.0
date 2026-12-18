Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604017;
	b=ceQmnBToV+2TTeT+9gqFaXCB0rrGYqFJ9rHIdjb7ANMc5Y6ZBR6jhyaUy3Jw3ospw3Am
	 gPo+JfdQES5BN+9x6O73Dmv+oBtACTMmNvbiDo/PL3xmJMuQAQdHgJdBLiwCKevZccqnB
	 EmWLmx2xx2HE2vvzgXKzwJEUyRrYiclsAAUkTpPkoQ8SphY4+Vrnysw0sj0dXKrv+Sirk
	 aFctm9c1FFuE62Y1tcY+7yvUsDB4HZWuqjPwjFZul3OUFmSlBbPFiRVSlukJ7bMDYzH65
	 zKt09GQKX/vdYQQnKOlFXLcQuRZyEIPDJsO0uLLfyOrm50QuxAZG4rpbIJt2u1Hu4+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
	b=C+8L3UUlgUC+5+HQ9k6AAbmDXtag+CjeOTESv9L9y+YHCCXv6jv3J1eCQWIcFrGw4RQh
	 trbZSMMuLcscFl7aJFIJnlm+GXEjx/WhNH7xoe7GkI8mj/SBEPEu0IbtNl/65cmjn5zZ/
	 2GuzofE46/6oL8EFJbiA4V2LBSqYVQfQC2rJh4LRxX9A3Rv4FoORJAFHgbD6tMXkebVEc
	 PLna4AKtGjWSO75XUFmzt/2A18J4plZ/jd6ZNljvxRHH6Z3EzUyhq8qbjV1q6/bY8+vbt
	 Sm+basNHecA5mlwVIXxw+bhnwADt0lHIWsHA7dCuFUXkrsNgv9y0GWv4+YFt01bncbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NG1VLeBS;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0814606A32E
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 14:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0814606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NG1VLeBS
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so857748a91.0
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 06:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604016; x=1798208816; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
        b=NG1VLeBSJz4Eh8p2YnJdM6ocCR/Kt5UgDM8KXLQEbu/uKkdcSigC8yhqcaVtou3ipL
         x8LNLm6edtQwA3rtKDcPy4hZ+vxJgcB4r6Cn5tunjGf5hjlx050u4+S8wCYywfIy2wWF
         +60fsayxk7E72eEliHkO0rF6X4IK3aJtqwiRhf1WjV0mP6mS6ZnjdMc8EoxCL4tlxeIL
         ogKtiD5751KsUMCRoXVO564l3NZ21NFP7c3twfXlGD6SpVp4unY3Hoh53pdY6+JyHXoc
         CwXn+NQMOnD2aIdtHCIH0IwzjiMUdQ3EmhAOvf728tiL28xZyJGnkB7ATNRA7SD9n1Dz
         uuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604016; x=1798208816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
        b=m2Ly5ks8EKg65qxaZm5ok8F4tiySN4Sctu0P9ZuIWGSbct/bTYhIH6PaIrkydO1+pH
         UCeyZ3g3wZaXxisVSK7PKeBGV5xeh8CYF+1z9bdQMRIMBDkh5mhKKZzR3PVTndG2XYX2
         VGjxwnTBFxJXQPvzwcaa89HV4F8FOTccN1jx+05bgqJDJnEgzByRBH2ermxmHy86HlSB
         TpMSRhFYg569XnEnNk2sWVRouRCL02EAsiYcnfaJaMREcvaUf75HLqXlciln5eCBc4vH
         h61PfYGjjXOk5UPn+vJbn7EZmPnu2QsfB94DtaZRQK5OQHx6qbzt5Aw0+Bx2JEh1wtJk
         8LMA==
X-Forwarded-Encrypted: i=1; AL+hErGmC2aWFF1TsXX0LwCGPYVNN2+50Wl7FVQ1hiiwxCPm3pp8PEk1u1UM39e9X1JTqwWALiNo@lists.linux.dev
X-Gm-Message-State: AB4q+uGdRDG6EnYmWK/rGLJ51KzdTNO7xj2gorD+4rI6zO7t54/iiPma
	ASq3uNkI8nnZX2jgWCfiOaIcKouV0qHxuNe2RpsDCZ5LRWV5nHnlyAZm
X-Gm-Gg: AZFdTZcdGZL+POvz6UGhlwyXHClcMVENy69mP/VNnCeYoridpVouc45yspbHohsJLFg
	2EJyKge24wJlclQ0ZfgL7+me+5RmHVe69uIUSR20JBK11A1NasdskQ1Lpn+859VUqJgT+dKEWS3
	7GFvKqCnIkUdOmba2H0uzeRZHCTdkiOf18d3YWSZR0LmtpP3ayT1h9OoWnSlM8A7eSmm9C+tRQT
	2EtOrsiZZHNiOVd8MZ+HyNcbeYsqPO1L/FUyMUlibe6PjSEoA1gCTtWVl/XsodSAA/2KTcDOvLS
	NSMcvPHNkXz1Nc/Vup4XaHFmSU/4aJCh76ihuWV4neBIlW3fmtqBM1dvNYcvdXlt76bQfqNpBbT
	bcHlVvTTDxc+BsdFwdwNdNmS/dJ+Xxljf9rdcKtmubynJUtvzEOBkY8UZubyXn85bjKJzp6c7MY
	vxSNamMjfhcH9O8wITtzw6Kg/bLxpXk/qhnmuisXDgBTJoyff4SmsnpmaVV1tn2XIVm4iBnSBvI
	NmZhWBoOTFA7gO3DnzUuJTna+5FYGS9bu1cQH5vzhjlRvGNOOf+Qjh+qSgwsODxbWY9UhnxaKqm
	lLGK24iBHERoLoJhagEcq486hVInQzGUf2sRyabgibjykasuRAxxrOm6rHAwupw=
X-Received: by 2002:a17:90b:3910:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3b98f6b4bfamr1809692a91.42.1797604015799;
        Fri, 18 Dec 2026 06:26:55 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm12659911a91.6.2026.12.18.06.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:26:55 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 22:26:48 +0800
Message-ID: <20261218142648.396382-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When creating a new file or directory, gfs2_create_inode() allocates a
dinode block via alloc_dinode() and inserts the new inode into the
inode hash table keyed by its block address, retrying unconditionally
on -EBUSY:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

If a corrupt resource group bitmap marks a live dinode block (such as
statfs, rindex, quota, root, or an open-unlinked file) as
GFS2_BLKST_FREE, gfs2_alloc_blocks() hands out that live block address
and marks it allocated.  insert_inode_locked4() then finds the live
inode still hashed, drops its temporary reference, and returns -EBUSY.

Given a corrupted image, gfs2_create_inode() then spins forever while
holding inode_lock(dir) and the exclusive directory glock.  Concurrent
lookups block forever in gfs2_permission().

Check the inode hash table locklessly with find_inode_rcu() under
rcu_read_lock() in gfs2_alloc_blocks() when allocating a dinode, before
gfs2_alloc_extent() modifies the bitmap.  While the exclusive resource
group glock is held and the block is still GFS2_BLKST_FREE, a live
cached inode proves bitmap corruption.

Under inode->i_lock, skip unhashed inodes (to stay safe against
iget_failed()) and inodes with I_NEW, I_CREATING, I_FREEING, or
I_WILL_FREE so concurrent lookups, failing creates, and evictions are
unaffected; on a live collision, jump to rgrp_error to mark the
resource group read-only and return -EIO without touching the bitmap.

Also defer gfs2_cancel_delete_work(io_gl) and io_gl->gl_no_formal_ino
assignment in gfs2_create_inode() until after insert_inode_locked4()
succeeds, and yield with cond_resched() on transient -EBUSY retries.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v5:
- Drop the second patch.
- v4: https://lore.kernel.org/lkml/20261218083232.251194-1-r772577952@gmail.com/

Changes in v4:
- Switch gfs2_inode_in_cache() from find_inode_nowait() to lockless
  find_inode_rcu() under rcu_read_lock(), checking !inode_unhashed()
  with i_state under inode->i_lock against concurrent iget_failed().
- v3: https://lore.kernel.org/lkml/20261218054520.84792-1-r772577952@gmail.com/

Changes in v3:
- Detect live cached dinodes in gfs2_alloc_blocks() before
  gfs2_alloc_extent() modifies the bitmap, failing via rgrp_error (-EIO).
- Drop ilookup5(), the 5-second timeout, -EBUSY create failures, and
  deferred ip->i_gl assignment in gfs2_create_inode().
- Defer gfs2_cancel_delete_work(io_gl) until after
  insert_inode_locked4() succeeds and add cond_resched() on retry.
- v2: https://lore.kernel.org/lkml/20261217181651.3636178-1-r772577952@gmail.com/

Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

 fs/gfs2/inode.c | 10 +++++++---
 fs/gfs2/rgrp.c  | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..b8a06007e62e 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE, &io_gl);
 	if (error)
 		goto fail_dealloc_inode;
-	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 retry:
 	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
+	if (error == -EBUSY) {
+		cond_resched();
 		goto retry;
+	}
 	if (error)
 		goto fail_gunlock2;
 
+	gfs2_cancel_delete_work(io_gl);
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
+
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);
 	if (error)
diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
index 3ac751eea055..0aed7f614d0b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -15,6 +15,7 @@
 #include <linux/prefetch.h>
 #include <linux/blkdev.h>
 #include <linux/rbtree.h>
+#include <linux/rcupdate.h>
 #include <linux/random.h>
 
 #include "gfs2.h"
@@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *rbm,
 	}
 }
 
+static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
+{
+	u64 no_addr = *(u64 *)data;
+	bool live;
+
+	if (GFS2_I(inode)->i_no_addr != no_addr)
+		return 0;
+
+	spin_lock(&inode->i_lock);
+	live = !inode_unhashed(inode) &&
+	       !(inode_state_read(inode) &
+		 (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
+	spin_unlock(&inode->i_lock);
+	return live;
+}
+
+static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
+{
+	bool found;
+
+	rcu_read_lock();
+	found = find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
+			       &no_addr) != NULL;
+	rcu_read_unlock();
+	return found;
+}
+
 /**
  * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dinode
  * @ip: the inode to allocate the block for
@@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
 		goto rgrp_error;
 	}
 
-	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	block = gfs2_rbm_to_block(&rbm);
+	if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
+		fs_warn(sdp, "dinode block %llu already in inode cache\n",
+			(unsigned long long)block);
+		goto rgrp_error;
+	}
+
+	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	rbm.rgd->rd_last_alloc = block - rbm.rgd->rd_data0;
 	if (!dinode) {
 		ip->i_goal = block + *nblocks - 1;

base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

