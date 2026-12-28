Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478115;
	b=pWIx9gkH9YfmBB4Ir7AkZpeHrdPMEj+3l4TRGn5sSRGT5G8KoMGLc1Hu6PXtrbnw4r7f
	 BKQaAwo7ggevuqRQp7CCySCD5cUoLOJ8alqq3lVQTIZESOkxZ+77rcAwot0EDpZxgmOWJ
	 q8G7QPzy9kQqNzcG7sh2+tKp1QicM7nqEVR57cIgQ1KtOLnyBmGrFjnemEsDXmXWtJ/9O
	 iB7Ile7gNJZJZIhSNPpZ85ch6yWBYA/mAU4J1bCSr3YSTXw+vQdmaev+BQc9YRfi3COud
	 rap5HjGhGLnSX7m44kRmMFt7TTKwXh5LoE0dBWabD+AJwqY8S3xh/WgX/yeqRa2gArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=97HXBBON8B5Qm9JJVyHNuPt7b0Yf+g2pRCbpHcJB+4M=;
	b=YSgSdel1r3OsuUGBipmjnciLrllBG6qGKD257PFnM9Nyu0vBkd7cJAoMLxn6op8jJ2fm
	 HLjH3a0XPUniy4bhg6ZpiO+lhGRh1z1LqjBYfoE/nTnrKdTDvlKmj00mX+9gnR3AK8FIP
	 GOA4TqFDzOTu9mhXu5wTmIYK19msmijkG6TY04g8e6p22k4SFFpIatLWbG5p+6KJtCR/P
	 Jwt1nzouavlIkQed+mJ/zPlkXSWx9LBG+QzKX1v3ncsGEW3L4SOtjxU18HCR0oDoRv1BZ
	 efive+JPpSJTBHnhwWJ5WDNEeah6XrUbJDNvudiHs5keIyd902L9XaPCWNT8DPqFWJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm5IlvBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9167606A335;
	Mon, 28 Dec 2026 17:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm5IlvBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815FD1F008B4;
	Mon, 28 Dec 2026 17:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478115;
	bh=97HXBBON8B5Qm9JJVyHNuPt7b0Yf+g2pRCbpHcJB+4M=;
	h=From:To:Cc:Subject:Date;
	b=dm5IlvBIPI/HIDAnXwGMT33a1G+MMHQGFh911+Lo47hrUsp/KPOa9GVgZrlPt8k/v
	 f3+epTBNUzKRHbO8MT+Zc9/k2PnpZyT5HZub/lC+Fp98g3pVOWtu/EHQgdXAPgUPol
	 E6x+bPw6ZDNXcxNSCc9oxAVeNVM+Zi4CpEEP355WCg1Iz63J4Ua3EN4BwTibxnowvY
	 bbqliq8E4Mn1S5wsYPCdiXjIOhwtjKDcoYlHBVVfUMiTwnEaT/+W1HP1Ez7iQMZBeg
	 Em8z1hmGIy837cL9OAj/FWH57bmdTdDg8/I4nvVRPO3XRFXVPzO0UcWfJGkIKni5/1
	 JLzGaFDz7mVYQ==
From: Sasha Levin <sashal@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] gfs2: limit the fallocate chunk by the journal size
Date: Mon, 28 Dec 2026 12:15:12 -0500
Message-ID: <20261228171513.467827-1-sashal@kernel.org>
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

On a filesystem with small blocks, a small journal and large resource
groups, fallocate() of a large range fails with -EINVAL and

  warning: assertion "tr->tr_reserved <= sdp->sd_jdesc->jd_blocks" failed

A range just below that size is worse: the call never returns. The task
loops in __gfs2_log_reserve(), cannot be killed and keeps the inode
glock, and gfs2_logd spins on a CPU. With 1 KiB blocks, an 8 MiB journal
and 2 GiB resource groups this starts at about 900 MiB.

__gfs2_fallocate() allocates a chunk of up to half of the largest
resource group in one transaction. That transaction reserves log space
for the indirect blocks of the chunk and, for a jdata inode, for its
data blocks, and nothing relates their number to the size of the
journal.

Limit a chunk so that these blocks come to about sd_log_thresh1, two
fifths of the journal. That leaves room for the bitmap blocks of the
resource group, which are part of the transaction as well.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 3921120e757f ("GFS2: fallocate support")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/gfs2/file.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
index 3798ac4bce6f4..4c8971349ba85 100644
--- a/fs/gfs2/file.c
+++ b/fs/gfs2/file.c
@@ -1286,6 +1286,16 @@ static long __gfs2_fallocate(struct file *file, int mode, loff_t offset, loff_t
 	bytes = sdp->sd_max_rg_data * sdp->sd_sb.sb_bsize / 2;
 	if (!bytes)
 		bytes = UINT_MAX;
+	/*
+	 * A chunk is allocated in a single transaction, which reserves log
+	 * space for the indirect blocks of the chunk and, for a jdata inode,
+	 * for its data blocks.  Limit the chunk so that the transaction fits
+	 * into the journal.
+	 */
+	max_blks = atomic_read(&sdp->sd_log_thresh1);
+	if (!gfs2_is_jdata(ip))
+		max_blks *= sdp->sd_inptrs;
+	bytes = min(bytes, max_blks << sdp->sd_sb.sb_bsize_shift);
 	bytes &= bsize_mask;
 	if (bytes == 0)
 		bytes = sdp->sd_sb.sb_bsize;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

