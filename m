Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572732;
	b=iUtn5TafwFPBj+2m+exoEoz5ZlkLFAKpbA2s+TmHMcyTmyg54KW7ZAuaaXJ1Mdul0W4H
	 RPN2vHWw2S/gfS0tx6KmPmKOnOAOeCAe3waNIYXeG/CYDOiujDTAszVQFxtAqhnOgHUfH
	 K9F33GoSi/c8Gt6juH1qavWJBB2sw5vEmbOpVSnxLnb7a8EPYzP0PNf3mvG6BLaGuEzZc
	 F0A8ZYUKFSKQ6ef6QBL5ke1QiIfuWmn5LUafbmjCgw347iOfpLa6dkTasIplHwlH6bD9R
	 Nmh53oNgli+CTbESlaSGG0IJd+B570ijSZAmV4knzjGQHBi7h2wiCsNnF2FuIyqanuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
	b=bwCc5oxnU5jyVTMlwQ+T8XIrrU0+pelsKxObM4ZIRKPLdnYQB2KIE9Kgj9hHEPy6LrNj
	 I/J7ALdkRY9fOioNhItutdk1eRgHhAC5fSXF9GujJGz9qjzE5lQUhy6vRzWyJgb1G1Lqq
	 lW0rw+y/x7RfvQM97gB+L6wYBokAUYIkRktRpdhhUrWeQbXChqNrebrRpko39/qSYN2yk
	 MxDlOI9K+psiu4/UTseXlBGwuI23S1nRogIX0hFVkbkdKSAopiDa/DFVLh0JSINkkcWo5
	 Gi1A7C0ahPbOjQ36bz9zI+8keTNxK3uMppTRL7ce6gfH2veNqNovtrWbSO19/2JOJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5Q1ft2V;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D87606A31D
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 05:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5Q1ft2V
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1416308a12.0
        for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 21:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572731; x=1798177531; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
        b=w5Q1ft2VB9rCgcryMe/U9nNxeEPMaUbMf3F9dZnXictAR/o5zUEbhR/jw9W+kJu5PC
         ocLfi1/O1/Yw3Tzsb/DUc8jXx0CBLZWdxP1al3K0rqpy7gaVzOwCONCgpUQ72+j3uzVU
         2oVnNsb71FfqJUH1tmbYcL65yxTzSM5lkjOfYZwVNDTftTcNOGb6uLYo+qcUgmRlN5Sd
         N02mMjIlV+8mL8BocUFCW5ErGmpX2AE619yEQYMIIKF+5evp/5p/ptins0gKdvG/Rsq2
         jsIlnBCS2bgOQ1MyIB7uuPVTg46Wc2BEvMtgo2cV+6DFzBUZ1yWkT3KvzoAk+TyBNNnJ
         18/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572731; x=1798177531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ToScl3+YyHRgevB3l7N/GLWQCTkQaXWygz3cRTYaVg=;
        b=xewbQtC/R5hwf86lxKuA/aQkeUWkX3WJc1IB9999m4Vl98vxAffMnCDnVZ+At1H7yq
         0gmA37wfD4c7lR2BTgds02f914PsVHI2XL7GiQtvIZSvaUj0jswlOf5rmRYjrNMs1V29
         shiAjWFzDp9Gu5lgZRpTXCmqtfRsd9SmWIf8ZGIvx+Qc18Ietd3XJWrBUKjxj8roSkyk
         cb25XfgM2OaCckLlfu/dlWJlF4QTHGhK4uIQQDkdZBzw1UT3/eIfkzzoZN3oJ3l8xM0t
         Zt6WFAD63TDAwBWnm2zNrINVhysO0uoGlU/j8zVLiQ57ukk4+7VPXADYNtHtF5cEE8yG
         Ir7w==
X-Forwarded-Encrypted: i=1; AL+hErGHr1tkBhC5S3DfA+AWfRBIsdVI4Bde0N/4vETTARbphw6GHD/zZ5rArzDjgyoMiohQSs9Y@lists.linux.dev
X-Gm-Message-State: AB4q+uEMweRWr2qXdhNUWCfWoNoF/JgmclUgAMvXbJvrJGOP+i3SXGuA
	tA65Nk/P8EuDpgq8chf4ncTF2r+++CV7ykJ0fWjA8ZjLx1p3D15KLs1A
X-Gm-Gg: AZFdTZdU4q7UhUPAtvVUeYeW1qklyaCHg0x6KmEcmio9oNSexIzFPKXVEcD/VmyMgRY
	j/lSiIQ+UG5OeSTP5DNBf4iwYMYaPcJTgTcW6ujTCi7YU7H8PFKtlSSgKtPUB0IAa/LBJ2qXpGt
	9dIa6xhZd25VE1g/lR/gDg+IrqKza/D17AoKnkLDtc6g2YNGDYAAa6l+XJScQqtI8my3Ig86rlN
	qRg9Fua8FU3yslxeJrphNxMneL92juPppi0zA/kz1VxaY0JZS3uKLkuHkMHj3zQzvd37kdfrMUT
	sbJ/CUkjTLOdoR6snSS4hdyaKP0EWQE+uFeVJfEyooAwryKXMalMAQSoCj3DQ25Ad+e/rHLZalI
	qMnR+onHCXirtJJG57u48bO6jTo1tyWC/RZ5kCJ9fs+K35EJMPp2oHHf6/YqcfczIO96W6gidhb
	JFXjkRlWCEsRGREBM9eCham/eyApWY9VkqA8Tood38lZDn1Tv+IyOwsdjNIWOHvtoEqk73hQyD8
	DvIp2vjm1NooF/OJJd+fFbGlB3gdFdUchvGdFB/PofAFumF/ad57aWk4nJqzUaoUqGGfpljVI+b
	bR4mTRNiAC9Rr4ZiVSoHT21qBYdC4UuHWORIIklg+LBYTdi+m/0IEpEqA1CD6qgFmisMDFAIVOQ
	LXmGK1EJh
X-Received: by 2002:a05:6a21:6116:b0:408:d8f0:5424 with SMTP id adf61e73a8af0-42b4640f34cmr1151127637.68.1797572731242;
        Thu, 17 Dec 2026 21:45:31 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:30 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 13:45:19 +0800
Message-ID: <20261218054520.84792-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218054520.84792-1-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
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

Check the inode hash table with find_inode_nowait() in
gfs2_alloc_blocks() when allocating a dinode, before
gfs2_alloc_extent() modifies the bitmap.  While the exclusive resource
group glock is held and the block is still GFS2_BLKST_FREE, a live
cached inode proves bitmap corruption.

Skip inodes with I_NEW, I_CREATING, I_FREEING, or I_WILL_FREE so
concurrent lookups, failing creates, and in-progress evictions are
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
 fs/gfs2/rgrp.c  | 35 ++++++++++++++++++++++++++++++++++-
 2 files changed, 41 insertions(+), 4 deletions(-)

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
index 3ac751eea055..a775d7fdac5b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -2410,6 +2410,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *rbm,
 	}
 }
 
+static int gfs2_inode_in_cache_match(struct inode *inode, u64 hashval,
+				     void *data)
+{
+	bool *found = data;
+
+	if (GFS2_I(inode)->i_no_addr != hashval)
+		return 0;
+
+	spin_lock(&inode->i_lock);
+	if (!(inode_state_read(inode) &
+	      (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE))) {
+		*found = true;
+		spin_unlock(&inode->i_lock);
+		return -1;
+	}
+	spin_unlock(&inode->i_lock);
+	return 0;
+}
+
+static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
+{
+	bool found = false;
+
+	find_inode_nowait(sb, no_addr, gfs2_inode_in_cache_match, &found);
+	return found;
+}
+
 /**
  * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dinode
  * @ip: the inode to allocate the block for
@@ -2451,8 +2478,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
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

