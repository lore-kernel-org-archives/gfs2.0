Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436435;
	b=UYPU8AvadnHcbJnMS0wokDQlSOYMgAcUrbSozUTkJ21RZcybwBQ2sBQiAfYXDhpPEcCs
	 IAeHbsxnnzSHWlQn4r9gvvrJXCClm/rcSxzOtoajaTQ5yWcd1K4MiQ8b9TzBYFQHjzz0X
	 /Q0Xxy39rdBhTmODymPhr4Mt0aDIO0zDUTz4HybBJrxOR+v0JUIvv9XkThsMTDW1bOyqG
	 Wwvp5bHl7bZ5nXRJpEDWr+nbObk4xnmr4kCQ/OoXRsyyYrZqyg8z44ES++nCfMGbUHSff
	 l/to3xtY7MA7jWxZYVq3Bx+gZjGUy85I0YJlkgnOxZ9XXasleuxHdcHKF2vDwOvqxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JIxPRXDkbR5WAhT5EzsGsgeWWr2DbxqSB1kzlICzpy4=;
	b=W/EDtkqsGkgWpeZ0B5kRL8fUyRi5LiRM3xQfC5MtDNgI8SfBmD2BAxkQXWdceNlgJpge
	 CiR8leossKXVnZ5wt4D0lnTtLjBds7OJX7YKQ+BAnaMuvkLpMWXJ1Y0QGZ40eTeSr1c4U
	 ihvzM0SvWF9efRMihIPaEFHCMrRPQldeIuEYgkwsyGmvpm+HQ87gMvZOBq6cfomcd+zQe
	 nyhf41rZYLVV7YUbsUYqWoP0EkfEP4Idv8pnRgxZVyQW3uVlNpXfestpgbOIG/0gzG/PZ
	 Gy/gStX3MYDXU2SaZzwxRxPV87xSOADN+kZlKchqG/fTx/htJYDOQ2tC7SYWTt2GYJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CwacK/Mb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FB0606A320
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 15:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwacK/Mb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B00D91F00936;
	Wed, 16 Dec 2026 15:53:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436435;
	bh=JIxPRXDkbR5WAhT5EzsGsgeWWr2DbxqSB1kzlICzpy4=;
	h=From:To:Cc:Subject:Date;
	b=CwacK/MbRKTJRUL3+fFrTR+gcRi+aGQa6Xa127jTgqCKQHUWva7x1lIrU2rBdcEf6
	 xAKURNh7B1VmzTTQWcamg6oYP28RipI2n7SJwxH21CUTxJMtuYdJAKCrg1gPc1wxXD
	 tnNMz3ZcimAP56dsx/n+CBOXhj2mNXGLsNEi8HKkQUCOlnf5CyikD26kdkxNeYoc0O
	 eo5tJgjJBNQwYQAUIjeIpQAoSIdyEnyYYEkrkNtPEWK3THSRC3oSxSA7U84BgklYv/
	 W3fw1G1uFHAVo81S5snSJ/KLlazs4fGSQj5VN7NuiMEpsaKD/zFjb2/q5GwDmDSH88
	 JBHHLD/I8OGHA==
From: Sasha Levin <sashal@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
Subject: [PATCH] gfs2: Don't dump rgrp glocks while holding rd_rsspin
Date: Wed, 16 Dec 2026 10:53:53 -0500
Message-ID: <20261216155353.896476-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When one of the resource group accounting checks in
gfs2_inplace_release() or gfs2_alloc_blocks() fails, the CPU spins
forever on a spinlock before it can print the resource group part of
the glock dump and reach BUG(). These checks only fire after some other
gfs2 bug has already broken the reservation counters, so the resource
group counters and reservations are missing from the log exactly when
they are needed to find that bug.

The checks run under rgd->rd_rsspin. GLOCK_BUG_ON() first calls
gfs2_dump_glock(), which for a resource group glock calls
gfs2_rgrp_go_dump() and then gfs2_rgrp_dump(). That function takes
rgd->rd_rsspin of the same resource group, which this task already
holds, so it spins forever.

Evaluate each condition under the lock, and only run GLOCK_BUG_ON()
once the lock is dropped. The counters are not decremented when a check
fails. The rd_reserved and rd_free assertions in gfs2_alloc_blocks()
are removed: the check just above already bails out on the same
conditions, so they can never fire.

Found with slockdep.

Fixes: c98c2ca5eae9 ("gfs2: Switch some BUG_ON to GLOCK_BUG_ON for debug")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/gfs2/rgrp.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
index 3ac751eea0550..313d661398f0b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -2211,11 +2211,14 @@ void gfs2_inplace_release(struct gfs2_inode *ip)
 
 	if (rs->rs_reserved) {
 		struct gfs2_rgrpd *rgd = rs->rs_rgd;
+		bool underflow;
 
 		spin_lock(&rgd->rd_rsspin);
-		GLOCK_BUG_ON(rgd->rd_gl, rgd->rd_reserved < rs->rs_reserved);
-		rgd->rd_reserved -= rs->rs_reserved;
+		underflow = rgd->rd_reserved < rs->rs_reserved;
+		if (!underflow)
+			rgd->rd_reserved -= rs->rs_reserved;
 		spin_unlock(&rgd->rd_rsspin);
+		GLOCK_BUG_ON(rgd->rd_gl, underflow);
 		rs->rs_reserved = 0;
 	}
 	if (gfs2_holder_initialized(&ip->i_rgd_gh))
@@ -2429,6 +2432,7 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
 	u64 block; /* block, within the file system scope */
 	u32 minext = 1;
 	int error = -ENOSPC;
+	bool underflow;
 
 	BUG_ON(ip->i_res.rs_reserved < *nblocks);
 
@@ -2473,13 +2477,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
 		spin_unlock(&rbm.rgd->rd_rsspin);
 		goto rgrp_error;
 	}
-	GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_reserved < *nblocks);
-	GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_free_clone < *nblocks);
-	GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_free < *nblocks);
-	rbm.rgd->rd_reserved -= *nblocks;
-	rbm.rgd->rd_free_clone -= *nblocks;
-	rbm.rgd->rd_free -= *nblocks;
+	underflow = rbm.rgd->rd_free_clone < *nblocks;
+	if (!underflow) {
+		rbm.rgd->rd_reserved -= *nblocks;
+		rbm.rgd->rd_free_clone -= *nblocks;
+		rbm.rgd->rd_free -= *nblocks;
+	}
 	spin_unlock(&rbm.rgd->rd_rsspin);
+	GLOCK_BUG_ON(rbm.rgd->rd_gl, underflow);
 	if (dinode) {
 		u64 generation;
 
-- 
2.53.0

