Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582764;
	b=YJGcBkuN20rx3GB7fyzloQIJiSKQV8Rzg5oHOPShEXG+8VagoGuCX3oq8iQwis8rsc/x
	 OO6Hn3PVYT0UQRL7TefPn3LfFc4QO4LemzXcEZwlYtoE9UOe2N8RcX779gMEf3ETeao8e
	 QJp0YB9o91JGjNn7bofJ6A2GTB3ZgrWsfpy/6wcCXIlAqyzAdt1oIiLMVFlSJaygDoGes
	 E3z+gvX1mjXtaERn6Rmc82WrmI8BAJRV5MGh0Dkq7zWW3vO9IgjBkcf7l5aiQ2UyD5L/X
	 KgBtcag7XYreV987HJyUfZrnStVsLJ+uBOpfdks22jDMftUGLf6jgj+M9q1Iqou8HQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
	b=s/aoaAQU0faPRiZbhwBVvupgU+UHoKScHBlS+3ji1Kw8lTP0GeATkFM4VzWsyEPtpUif
	 bxOGLL8TGEveCQsIyqZfKCVpfuyglLpRG63sWt/qIMUde1i59QlJRqQi5eU8J8teB30fR
	 mIaCWr2ZR9jrmS/ZZCMZwivlsUyZosjkj6StKvEpHHglcd7AQ7xMzjAY9Pu3vGSoUukXe
	 2Day62qUkNPMMLIpCXZxrO4fCryf/X9IdlVGGPXL5CyQN/q9FCNumsXj/+P2TFj4Q33NZ
	 0gRFu8JU97wPjA1pjPqBGGSC+dJflC3mZ6+SMhJMoa5asNza5AoaNfHiIRL1Gm07Vug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0XHwBfe;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA155606A336
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA155606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0XHwBfe
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so742969b3a.1
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 00:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582763; x=1798187563; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=v0XHwBfeBZqZyv5EtKCyunZFwNNCRGxUBQTa/Sk2rlD3TKPpI2jhXn+8vx+mucKszD
         PvGEHCevzPgF+92HyYlb3GA376erq58tv7iH1fG5/zBlOX4FdjCvvDSk3xcRL82n6HtW
         i61NzCssovWP4sQ6WrQIFNiSn8uXJpokZHjrj2FTA9X9/fn5J5t9P8+DeOtxG9heQ9Pz
         pr34J6lRistS7ufagzFdQ5HQQlkd4hwuVUZGrgaVFMnFMkkLHrYz2uFf5ngWusow309q
         OaCDcg7Q45PMqDEliL9Pz17GsVkBzQ2blgTZxvC6YMm+d5B0YipmdWvfxtZ1w61iK+Zh
         TtNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582763; x=1798187563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=FQr6SqsTJ5vXEnbEUR9U4O8ixpVUN9DCjT2q56535t8dCvhsx7iskyKlyyhRZ3pKfO
         iFcKqw1Q8kLFXiFT4ipxI0oSty7Wt21xQZmKPjUgbgV6vQS91ozX6iQRWlSKdxDiLDxF
         wJwjvlJpzlwouseRjr9vtvrZzwomtiFacFpApFUKgDamrfvtI8WonldcNhht19rsmfpT
         PyvCve1og67ZM9fLBz99ZKE+g5e3VNyTuTEXLNL+oIVtSGwjiyU3x3ASQQ7+L4ybDLgs
         y2UzVCYcMA07XfWdpmhyKJYyFzn2L6vk0COik4lAORFVr+u8lgRDFACqbL8hi55/E2r9
         UEAg==
X-Forwarded-Encrypted: i=1; AL+hErFZs/wGRCtUsH4iyI/MUI4HebqWME5hOyxNqz4gUxtMjDKLeTfJkPwxTK0PF9+X4KTAE/K/@lists.linux.dev
X-Gm-Message-State: AB4q+uGIxnyAIpiuas4ksih0pQykLr1Q7O7o/rfokHFuCbsESAijdUff
	jGLBHLjb1ju9DLoq3GkD2jLuEFHm7uyPaAqO8GUJ3GYKa3XD8pnWR83e
X-Gm-Gg: AZFdTZf1wr7DGUSIkBWKt4rjm12NVVhb1vrN863ieGG2O8PbUrEFEecg0B5IXzeoZii
	6Q3B2K22Q/2HmFtnYFJkrcj2Y/9Hvg+RO8c6PQlkRMpxQQaRj0mvJb3PFrYAhxilds/YCgRftKa
	/X49IyvBAcrng1zNZR4L4mjAbeoPTcnLa90B7HmwLqizh6nYFi5MQok11FwuC1cIXUxooeebdCg
	U+NZTau+aoD/+H5Avo+77uSxShW0Bk1q9060EEmJBDekwoeTknoui0cyeGW0AdWvPnYKfKIFV/z
	baqJIqWyt0ZDWSSRvPFIj5gfcTNjyzAUPv653t4QuVRgO40XvsmKKjv9eWAUFyx7zmFp4n6KW6E
	W6lqOJ3j1S1waXzE7cO91s0y/SPZP07MEsBnovfYeY7aB6fghC1qbDGut8ArSbN0E8sxi6raGNs
	ggyeiuhZcAKMeKF9kZLdN64qau1RyBpDwlyMMwiGwd0vhKsAaKcxI+3UjWpyIdhKD+FhRd8o33u
	9CqQu74/vu6zFhV3v1F5ItiZnrB+AVq0N1G6XxhPWAf5aFxV3S8AfiyiX9xAX+0RLUKjYA3xjOI
	RKql4vNBsTFP0Wao1/kmGJd46+/l6F7cOwrPSiUEcBINPiqwZR4P5/iXeUfqECXHZLvp8dK8nYk
	6wQvLZPzxVA==
X-Received: by 2002:a05:6a00:847:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f23ad8446fmr252827b3a.24.1797582762846;
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 16:32:31 +0800
Message-ID: <20261218083232.251194-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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
-- 
2.43.0

