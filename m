Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808190;
	b=vqlY2wT2BifPRrlLhHaQRjC6OzWW7+fg5fxpuIVLOSs4yXVr0EP+VRj3MufRKIyBTpLR
	 GUcw2DKsDf6SzmVR+N9o1Ryu5nvXn7wmPKi/wsRGxQlU0WhaJwY/SEM3mSZWyE8ghb0m9
	 fuVNQ9A2n5jr6FWx6m9fZGYaTefje4eR2z6a5i/DabQTsSYo4wShy3yWQWg4fG/6nSxYG
	 VZJ1nKgmf3WRgRsvm2W68QVQsw76fxH0gobrlNFu1Yncri8x2SJslfkSb5s5yti7UXxcP
	 FF1MWAlXAEtnb+aTMezC961YmHZasjKb5Kh0wSwCTdeH4m/4+1wt954vovp93DrzmYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808190;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Kc6OC8MuIttukBMuLc5ZE295T6CTcSy++8AseHGRgPo=;
	b=sJk84l9g56fdTu3DSdEo26JW/AKV9hghl3fTP+ZwSFaTu40VWKBLVZUD1QxJsj9NvdaM
	 AuKqhqtjw3FPV0ZuO3S0BDHCtuYSbIU1orYX1fpAFL19orPgFQOyZ+rvQmJfsM91wRkjL
	 R/RK8sLcOOB5q+/BYoNEKrV3BlO8rx7PbM8Dnr+XF2Zlz4GJxrCJo90Ef/3qwV7eIE5Gq
	 FmimW+1UNJCpZLeI5AOpgUjdYrkmcXvXtJCDAlagTXNt9aMUPj9L4Mw7k9vcTuQtUrv0D
	 jF/C6rsKt+o9IjVA/CWs0W7U3Wim2nfpSVP1EQOdkUOYJkorVsb81ZGXij93j31j1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=G3UbztM3;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3FB606A31F
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=G3UbztM3
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f38d841;
	Fri, 1 Jan 2027 20:56:25 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: avoid WARN_ON on invalid userspace lock conversion arguments
Date: Fri,  1 Jan 2027 12:56:25 +0000
Message-Id: <20270101125625.903761-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d152ac3103a2kunmf502a2dbaee86
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkNJVk9OTB5PH0NJHxpPHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=G3UbztM3i0z9GbkdEvJvGqVG6EpaMwRGWm9yK8XUIguE2Hy7yv7okZf9evbgfBi7HTM6kHB//AEjANDrfNqk6cHXxuYnXo927WEkkEBARFu4uFcmrSRuC5GpFp2avYck+ZJsnX83d4L9mX18ycl0/Vxr+XHJ9M97XNZwXWYkIFw=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=Kc6OC8MuIttukBMuLc5ZE295T6CTcSy++8AseHGRgPo=;
	h=date:mime-version:subject:message-id:from;

Commit 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()") added
WARN_ON(1) to the -EINVAL path in validate_lock_args() to catch buggy
in-kernel DLM callers.

However, userspace lock conversions via dlm_user_convert() also flow
into validate_lock_args() once the rsb is locked, where DLM_LKF_QUECVT
compatibility against lkb->lkb_grmode is checked via
__quecvt_compat_matrix. Any userspace caller holding a lock can send a
DLM_LKF_CONVERT | DLM_LKF_QUECVT request with an incompatible target
mode and directly trigger WARN_ON(1) (panicking the kernel when
panic_on_warn=1 is set).

Restrict the WARN_ON(1) and log_error() in validate_lock_args() to
in-kernel locks (!DLM_DFL_USER_BIT).

Fixes: 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM by the author (reproducer available upon request):

  WARNING: fs/dlm/lock.c:2875 at validate_lock_args+0x391/0xb80
  Call Trace:
   <TASK>
   convert_lock+0xf6/0x1a0
   dlm_user_convert+0x403/0x670
   device_write+0x17db/0x1f90
   </TASK>

 fs/dlm/lock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e17..3fa6f17 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -2871,12 +2871,16 @@ static int validate_lock_args(struct dlm_ls *ls, struct dlm_lkb *lkb,
 	case 0:
 		break;
 	case -EINVAL:
-		/* annoy the user because dlm usage is wrong */
-		WARN_ON(1);
-		log_error(ls, "%s %d %x %x %x %d %d", __func__,
-			  rv, lkb->lkb_id, dlm_iflags_val(lkb), args->flags,
-			  lkb->lkb_status, lkb->lkb_wait_type);
-		break;
+		if (!test_bit(DLM_DFL_USER_BIT, &lkb->lkb_dflags)) {
+			/* annoy the user because dlm usage is wrong */
+			WARN_ON(1);
+			log_error(ls, "%s %d %x %x %x %d %d", __func__,
+				  rv, lkb->lkb_id, dlm_iflags_val(lkb),
+				  args->flags, lkb->lkb_status,
+				  lkb->lkb_wait_type);
+			break;
+		}
+		fallthrough;
 	default:
 		log_debug(ls, "%s %d %x %x %x %d %d", __func__,
 			  rv, lkb->lkb_id, dlm_iflags_val(lkb), args->flags,
-- 
2.34.1

