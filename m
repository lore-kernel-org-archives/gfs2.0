Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531422;
	b=rpFjumELAEdSMibS4vr+d6TrrykB+1oB1DAh8I0/Lb/ul7vDLkbXqeggGJn798rda4w7
	 AqefomwAGxK1azuvsSpsCAn7orm6P7nEnec3rYWq48KVOsLbPFujEKsZ6LCXGyGuUgltw
	 XTLla8tzwtlHYUQuqHiNiSDXr4RmY1EXeHbICFj4hL1eWV1N/KNF3nDpjsNnvvYPzwC/A
	 J+6TJSgWYq0uJrfxVehBu95SFJMsdKwiA1hyqLfSZyTcRg1U1oo/tjupn7Zn/UpxhY3RY
	 2lPwWhewEBq8jg22YMm5C941hBKXyD1dIaeb9vEYbki2EyMdhRTkcQPbv7LwZFdEvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
	b=NxX2bEeHWRNLokR1UKK7H8ZRjFU+w9sSvR5yeuIvLnQ15YbTdNzUMRDdAbT1C1l4u9uz
	 HFsiSQ7hImnjeFR0k5uiMcgn7yoUBuwob2Ymf+JpY9t62TBkOt9CHInHQO7Pd/NNPFv6R
	 WfWeYoBCNo+9hz83lUNzXnHyYkIvObA0uHRNY+UvPeiyGqyiTtUbOs7UAUHXrnatolkuY
	 /4EZms3QF2GtF1vgsWmj+kRaJTH9uqs3BKxWScNFv5XOjFATgxpnJCg3fUwVUH3riIrVQ
	 XDgicpP3SdFyxxrA8PqySNOOivWLvMT9KllYzF3PAjcN2x4ubqXlraE5JonZZLPojGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoIqo0Gd;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BA9606A329
	for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8BA9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoIqo0Gd
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso486722a91.1
        for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531421; x=1798136221; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
        b=XoIqo0GduloJr9nyJIHiaA2P02ArSkOS3tRB9GfFF7OngIerNYM1cu7Vw4M4pDSDrW
         INMk82gorJst37JOQgOBvUxxhidrw4ctwc0dg8FvTyQR6QmYOCnzPCK8McTHf8f6azyK
         7YX3anH84XfCu4zlfFCPkAq7gRtWHSiDAxPAYIVuwzbXbc3R+xFWH3UndQHg5vvFarVJ
         bTQNMf0RP+LpnENA2fhbRTZsLm+JibhS1MvgK2iGDOGT+KtijLOsoehqbJkN/Cf5Mc3B
         TcxBeHuxMY7l4GxJq6fh/SZDlgsPTKgZIOli0yOqdZz45p8EiSqCZXuSBcFXeEBBzf+j
         wkCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531421; x=1798136221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
        b=VNplr57rZ1wFIyyV7qg01JP/hoBU+olY7Asp25JrEpj7VSQYW8zn9MiVPBOWpcIc2T
         TYuB2yq5wXMTJuHOvvb8rMPom90rT9UX+xV7tT73R4LapgWHIkIr/N0DD8Et152TYSjz
         USO/9RgdljdJEzRUyvs+Kv2kqgj1YSZm7vUQVxu12kK8WZtf5kvujs9cGlZ4JIw/XUGv
         zPYMX9DYHNrjhHZQkVO9IqKlbkZ0E1JOzUh0gqqQuknskEQj98akydq85ePt9Ven+0BC
         lWa1KhUA14zVC8YpW1ilTbHZpqEprVcIV17Vel1PRDBUqWIdFquBwXx7XWKJjfC3/IBl
         RSmQ==
X-Forwarded-Encrypted: i=1; AL+hErFFMMOO/YA6GANQkzoZPFW7h89sQSneA5TTYhBUZt8vmOJwT71s8GJzxCJzA2HoSYJ7iZN5@lists.linux.dev
X-Gm-Message-State: AB4q+uHt1SW0kBF3yQM1WdL6hpsQv1rGgmGVQj2gLACJhdXMMi+8TQA1
	av6kzF6V1K8w8KwJ8Sp6tOWlbikPuMzyNmUGF5GejZvY5RGBBdRQiUYh
X-Gm-Gg: AZFdTZdfVtOYcbsmJkbqTrwINA4KvrW1d7wr2UK3GX7KZLxbiKneSZK2ioM4pcwga9P
	z8IDZuzis5jZjLgStH3dQvT/wTpYEXt0CI4/sPUZezQ/HK3Z1kYCT1pZraW0phAtMXdlFWmsvJ1
	5UF9yZzAm/Ej5lHj6qQvAPzZBIHMOTJrzGdjDrSCl/pEv8hW77BckBQ5DKxfPS5StvNCiN6ii24
	cfu6miX+0ZAvyYUhone+6jLcDeWacoushJkprhV6KqKMwYWaTZStW9VLyJMue0F3Ow0AoMB6th+
	rUWjA6k0THLendPCB6En4gKvOKmgCvthmuwytYHndHmZgS1iRKu/nFyV/9B471khlNDOlhFxiny
	riXSGA6HBzH6mZLIPDFztj2xVUPI0XlDViG9v1II7ekN5XrGOaeXxhnbeZ20SNnKwPIRJTER0xd
	S9ayjFAL2SuZk3A5nqshgR+PE5lRv1omqRDQ1bAJxsRckq6GS03LWQjeGHfa/zbWdYX/tvnnH+9
	c3owkrkecyoM1DbE2NioFIZWoShBBH8U9tbwZJYAanmlqE3E3JMycBvTgW0mbJeO7CixqLEdB83
	/Sfe10dcDjwFWhFyd4uFIQ/oTUv/B/9z+TT0YIF3/IZspBxFk8uz6VkmSfNjBAw=
X-Received: by 2002:a17:90b:590f:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b9701fa1b7mr2111563a91.21.1797531420881;
        Thu, 17 Dec 2026 10:17:00 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm17296650a91.3.2026.12.17.10.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:00 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 02:16:51 +0800
Message-ID: <20261217181651.3636178-1-r772577952@gmail.com>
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
disk block and inserts the new inode into the inode hash table keyed by
its block address, retrying unconditionally on -EBUSY:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

If a corrupt resource group bitmap marks a live dinode block (such as
statfs, rindex, quota, or root) as GFS2_BLKST_FREE, alloc_dinode()
returns that live block address.  insert_inode_locked4() finds the live
inode still hashed, drops its temporary reference, and returns -EBUSY.

Given a corrupted image, gfs2_create_inode() then spins forever while
holding inode_lock(dir) and the exclusive directory glock.  Concurrent
lookups block forever in gfs2_permission().

On -EBUSY, inspect the colliding inode with ilookup5().  If it is live
(i_nlink != 0), report corruption on that inode via
gfs2_consist_inode(), skip deallocating its block, and fail with -EIO.

Otherwise retry for up to 5 seconds, and unwind via fail_gunlock2
without withdrawing on SIGKILL (-EINTR) or timeout. Defer writing
io_gl->gl_no_formal_ino and ip->i_gl until insertion and
gfs2_trans_begin() succeed so early aborts safely free the new blocks.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Use a boolean retry flag and sample the deadline before each attempt.
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

 fs/gfs2/inode.c | 49 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..f2cfca90d37d 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched/signal.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -716,8 +717,10 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	int error, dealloc_error;
 	u32 aflags = 0;
 	unsigned blocks = 1;
+	unsigned long deadline = 0;
 	struct gfs2_diradd da = { .bh = NULL, .save_loc = 1, };
 	bool xattr_initialized = false;
+	bool retried = false;
 
 	if (!name->len || name->len > GFS2_FNAMESIZE)
 		return -ENAMETOOLONG;
@@ -840,20 +843,53 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_inode_glops, CREATE, &gl);
 	if (error)
 		goto fail_dealloc_inode;
-	rcu_assign_pointer(ip->i_gl, gl);
 
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE, &io_gl);
 	if (error)
 		goto fail_dealloc_inode;
 	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
-retry:
-	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
-		goto retry;
+	for (;;) {
+		bool timed_out = retried && time_after_eq(jiffies, deadline);
+		struct inode *old;
+
+		error = insert_inode_locked4(inode, ip->i_no_addr, iget_test,
+					     &ip->i_no_addr);
+		if (error != -EBUSY)
+			break;
+
+		old = ilookup5(sdp->sd_vfs, ip->i_no_addr, iget_test,
+			       &ip->i_no_addr);
+		if (old) {
+			bool live = old->i_nlink != 0;
+
+			if (live)
+				gfs2_consist_inode(GFS2_I(old));
+			iput(old);
+			if (live) {
+				error = -EIO;
+				gfs2_glock_put(io_gl);
+				ip->i_no_addr = 0;
+				goto fail_free_inode;
+			}
+		}
+		if (fatal_signal_pending(current)) {
+			error = -EINTR;
+			break;
+		}
+		if (timed_out)
+			break;
+		if (!retried) {
+			retried = true;
+			deadline = jiffies + 5 * HZ;
+			cond_resched();
+		} else {
+			schedule_timeout_killable(1);
+		}
+	}
 	if (error)
 		goto fail_gunlock2;
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);
@@ -869,6 +905,7 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	if (error)
 		goto fail_gunlock3;
 
+	rcu_assign_pointer(ip->i_gl, gl);
 	if (blocks > 1) {
 		gfs2_init_xattr(ip);
 		xattr_initialized = true;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

