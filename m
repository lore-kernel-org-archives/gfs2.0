Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558174;
	b=VF9pePj6R+ezn+Nb29x4qO/gSl9+DAo/g/TFMTXVfEHDW0Og/+tIa++IGQznKMFiKQaC
	 XeGvKiCviWFfRSwLf2/H7HPMx4zYNLRKSCky3WBGtTVsIxTol9WyVYkBq3a4yIjL/la6s
	 hqGePjuxQMDSiTy8M5zDJ5vbQqkE3KhiK9HYtu3kgwQ/CHJoW/xozVU9u9m/2pM2sNI5z
	 52eqopjLCa7ruMjshVbCv/EbN6OYBe69QpSIdEYwYNeEZ6iKzbvcdo2vS9xWzFt8nyfLE
	 HUOmOKoktvCURHU2sPLsnPBTh9wDTpVOzFrx8/4WNczuCzZKB5t6sYkizdysFmdpb2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WFiqMV8A7yudCkFFy4kUQHwVjLG+y+WnEdMy/SK22qA=;
	b=pFBSdkgHx7WpvlCl80ExSWSC6AQP4QqlwYjL/yQAkBexDLAT5H8jJkCM4IzlujO6Ev3d
	 lGO0mGid35BAEJyVT1OcZbYMfTshfJ4CisWqqAWEJuJEeeagmwLuZAMRCtIND3WRT13f5
	 /ZWkQp7z/jel3uy+U82K9rRybPoCXKHsaWxgT2mWhVaNEgUPR4wZnynAWeZEC5epaaUYq
	 yohY7zitLaTAGv6njZfheUlzo+dBBsz0SvuPPRu2MZxMwiKN/gdSHtPEL/2OIDctX5bgP
	 8tI2H9Ah7jwvdkVOMJqhY4gYH9LdosdDjriM1MQeVyAhJjEb4uPFsy1VtT93A94MC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD0vS9sI;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3863C606A321
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 11:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3863C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD0vS9sI
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0481b35c9so16336035ad.0
        for <gfs2@lists.linux.dev>; Sun, 06 Dec 2026 03:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558172; x=1797162972; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFiqMV8A7yudCkFFy4kUQHwVjLG+y+WnEdMy/SK22qA=;
        b=BD0vS9sIdMA899pr7gzFGL5xMKGjFZ7B2KJTYM9gXOJqwP/BUSk1v/pDCAZC1sAgPH
         XboObU8kd6I4kRuAPc8pRqsDaI4Lq/74g5S1ZnUFZaeF+QfAox7pdIyc15uxK0OXTrCw
         +CQ/eKU1VWsTaZ/N694g5FLVheog+jhsBhz4kEo/BT1PXoC+Q8j40Osn23R+s8wCxLNa
         x+EUawQBbUm7qNoHA47f/gBRr0FSI3FVoWBxIInQbNPyCNjFVBm6oPVwqwDgQt8wrtWE
         O08ZlXeCDpwVwN6mdf8KoMU6YJ2dmhWxcbzCTUbK5DOq/0N2nKEs51rTMQdU52JG2TDa
         rYPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558172; x=1797162972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFiqMV8A7yudCkFFy4kUQHwVjLG+y+WnEdMy/SK22qA=;
        b=LDBAgVoctGwArEXNN6RauHCBjJdJv+Xqs9sve5vQMWqzf3Y1SbWWQIWvoFQnSe6Fr8
         mqysXKhyr0U6hfmpegyDEbg3F6EynibYGk8UXDMJlEYHwXx1SAl512m1uF8ICYRyXhCy
         NXg/zf+xbpNsvuUGy8H3Y0LExVmpNrqXzQcVTOioXOiR4DXqmlQ166GesgdqkhR5ZtAV
         XdxE2OFId8ebm96Ld8NylQ09EabtVn/ydLN2Ya0mhz1vUzBaBUuNvnR0fFIcKz8rIJZe
         kvyCsk3joCebCqX8m5ZWjZAbr5QQnekh/lm+M7be/iN5eLcNXqcYCmmBI1t2ucRpPXxM
         Tjug==
X-Forwarded-Encrypted: i=1; AL+hErHd20u9b3mkAad78cnAQts7nMnYgjXSsi0n92/f/GUqgSAqPjDXDIX2h2Htyq/tSR5uHW8t@lists.linux.dev
X-Gm-Message-State: AB4q+uEF25SNnGbFBIvEn1rGWN5NgiAZDhhpaOi4RguPUXG/I0yBwqaG
	ZYUwBxTU2fp5PdL+JbIG/rwZMGO9CT0NJzvTDqqsNnlNeKDrQHDrG52+
X-Gm-Gg: AZFdTZdKYawm6QoDXICBLlov7TIGPXczQjhx2VeGMvJZd2IvmLRuNpoHYkWiRtDz4g3
	ASACVdM1qXKpktyuFsFOsevqAu8+Z5ZWLYUVTe4SXrPNN/1HjsRMtXgjrwUsDF/gvJsUX09WEmh
	T5BIZ6lUEJl2AcGz+wdoihzQOes/5hf7ALF9Oxc0+EQD/wPbyrcKuz37Nv4bYPNuptkOMS2N+eZ
	/UfORO9Kt8K1DUGBXcQdEfxmT3OnrzWRNq4wMepYu54cfEaeIS1J0RgN50QR1T3xSFA9RbloaXy
	e4GRGXC951kqspvMw4oAE0wPd+QSSC70gREJusYY80RF5re/6MD1/4K7F8GUwHNTJqtGjCknD0D
	loIiXjwG2lcJ5VbhqhM0J/teIM1hB2QJZX0DOzxTPNCakszzkBEoquYXAl+XfFHcwEUKlBg0TQN
	lCqkioY3Ba0B6onNT2DwlYvg+je4h0KxiPTLa+0+4cF3jGootlU6akgI/xTtMTL+kLPl8rKVsmR
	yqE7FUxZGxv03ftPJXP+EtdxbQto6BNprWo/RS2N7NzQ/d3zA5uEWnMZg92t2d5GXG0I0CVB2Qk
	eqt5yHEi7wc9f0zkf+NNAgqM93jo2trAeNQN/1yU2U4=
X-Received: by 2002:a17:903:4590:b0:2ef:eaa8:9b55 with SMTP id d9443c01a7336-2f1ba16f003mr67354135ad.53.1796558172191;
        Sun, 06 Dec 2026 03:56:12 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21b9acbsm25894195ad.63.2026.12.06.03.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:11 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Sun,  6 Dec 2026 19:56:01 +0800
Message-ID: <20261206115601.482515-1-r772577952@gmail.com>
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
free disk block via alloc_dinode() and hashes the new VFS inode by its
block address ip->i_no_addr, assuming any -EBUSY collision from
insert_inode_locked4() is transient:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

Commit 4ec3c19d058f ("gfs2: Handle -EBUSY result of
insert_inode_locked4") added that retry loop for brief races against a
concurrent lookup or failing create of a prior inode at that block.

On a corrupt image whose resource group bitmap marks a live dinode
block (such as statfs, rindex, quota, or root) as GFS2_BLKST_FREE,
alloc_dinode() hands out that already-live block address.

inode_insert5() finds the live inode in inode_hashtable, increments its
reference count, and returns it; insert_inode_locked4() drops that
extra reference without unhashing the live inode and returns -EBUSY.
gfs2_create_inode() then spins at retry forever while holding
inode_lock(dir) and the exclusive directory glock.

Any concurrent lookup or permission check on that directory blocks
forever in TASK_UNINTERRUPTIBLE waiting on the directory glock, hanging
the directory and triggering a hung-task report in gfs2_permission().
Triggering this requires mounting a crafted GFS2 image (CAP_SYS_ADMIN)
and creating a file in a directory.

Use inode_insert5() directly after setting I_CREATING and defer writing
io_gl->gl_no_formal_ino until insertion succeeds.  Retry with a bounded
1-second deadline only when the colliding inode is NULL (I_CREATING) or
has zero links; otherwise report corruption via gfs2_consist_inode(),
skip deallocating the live block, and fail with -EIO.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 35 ++++++++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..2541c04b9d1f 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched/signal.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -709,13 +710,14 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	const struct qstr *name = &dentry->d_name;
 	struct posix_acl *default_acl, *acl;
 	struct gfs2_holder d_gh, gh;
-	struct inode *inode = NULL;
+	struct inode *inode = NULL, *old;
 	struct gfs2_inode *dip = GFS2_I(dir), *ip;
 	struct gfs2_sbd *sdp = GFS2_SB(&dip->i_inode);
 	struct gfs2_glock *gl = NULL, *io_gl;
 	int error, dealloc_error;
 	u32 aflags = 0;
 	unsigned blocks = 1;
+	unsigned long deadline = 0;
 	struct gfs2_diradd da = { .bh = NULL, .save_loc = 1, };
 	bool xattr_initialized = false;
 
@@ -846,14 +848,33 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	if (error)
 		goto fail_dealloc_inode;
 	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
+	inode_state_set_raw(inode, I_CREATING);
 retry:
-	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
-		goto retry;
-	if (error)
-		goto fail_gunlock2;
+	old = inode_insert5(inode, ip->i_no_addr, iget_test, NULL,
+			    &ip->i_no_addr);
+	if (old != inode) {
+		bool retry = !old || !old->i_nlink;
+
+		iput(old);
+		if (retry && !fatal_signal_pending(current)) {
+			if (!deadline) {
+				deadline = jiffies + HZ;
+				cond_resched();
+				goto retry;
+			}
+			if (time_before(jiffies, deadline)) {
+				schedule_timeout_killable(1);
+				goto retry;
+			}
+		}
+		gfs2_consist_inode(dip);
+		error = -EIO;
+		gfs2_glock_put(io_gl);
+		ip->i_no_addr = 0;
+		goto fail_free_inode;
+	}
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

