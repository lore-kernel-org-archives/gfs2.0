Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809091;
	b=lBtGSNTOyHmjTrfzjP4xgh0TzUjYgo8NYKIOx3h65p4ojSIOPl+k6NZ6wx4LL/jowbtB
	 5U1JGv24UCJX2qWhUrVFvqOkqnZQKP5fK6tko7bt/zPVMG1tGTfyvLVI915N7rxg8lyvV
	 gbJFpv0CPDbNIwYatGphzGVm2QX5D4cjrFDOHZuOHMr/PavhxOtDMMy5TIVEex/HlqZvj
	 ioebbQP0vwWmcyavHHmlnnw5E+ajd6i4VfqsiXGwAJo9s2Z3kOUsDMSHELMIBdHrDqvh6
	 3XIQoUcY9oHBlVI0jPKqJmnNbEu9xkbaX+w34iCOEJ9rqWHKIsmdQpw8puICCNFo+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809091;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pISaPQINGu2dgnLU+CF4n03Op/UW97H1W8RdTg14yi0=;
	b=zzzEQXvKuG0yWHLps9jZow9+gJidFX0QV3Tm+48ZduT/lLXewr1vm0CWI9R6LYTHZ9iV
	 kumAAZODEwu3XFcqJzWyh2fTekJuGvNPgzd+QDIM40TLiGII5l/5LhktvWcuuZkr7xRcL
	 zurtz8DPknmPXU8Wc+N/8xoc/N9NWyeaGDywmwD5N7hFWAI5pai4asjZenjF2tuHIi0Kt
	 ls1J7uVWZ9FyFvOUT8VKZU5MIgsDcAtQGhE7VsiyarnIRYnSZOD6GI3+v/CfpDqqN9EcW
	 /MES/2F+2pWdloWk1bh7zMddW6hfxt1/s+ao+DTZQaLxcPjcSTwXJ6adnFqo0YCohZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=QJowb1ee;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A71606A683
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 13:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A71606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=QJowb1ee
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f3ba7e6;
	Fri, 1 Jan 2027 21:11:25 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: reject unlock-only flags in lock and deadlock requests
Date: Fri,  1 Jan 2027 13:11:25 +0000
Message-Id: <20270101131125.905647-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d160663203a2kunm80eb8cf1af738
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGE5CVh0dTB5IH0NIQkoZGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=QJowb1eeuyQh45+uj3L3CbmkHHsECMlZN0QX7jNcosHIPaTNvIQnIrC9nLafGOqLpV/UpQYyk4BLQQj1WE936TvLJvXVgptlmwmopBwp6SdchsWJ/vOp56HNRkR33rH8a4+5GKDlL527EGEzzcxw/FeAtn4Na1Sw/MgQwiL7ddc=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=pISaPQINGu2dgnLU+CF4n03Op/UW97H1W8RdTg14yi0=;
	h=date:mime-version:subject:message-id:from;

set_lock_args() rejects DLM_LKF_CANCEL on lock request and conversion
paths, but does not reject DLM_LKF_FORCEUNLOCK. Likewise,
dlm_user_deadlock() passes raw userspace flags to set_unlock_args()
without enforcing DLM_LKF_CANCEL, allowing DLM_LKF_FORCEUNLOCK to be
recorded in lkb->lkb_exflags on a granted lock that _cancel_lock()
leaves active.

When lkb->lkb_exflags carries DLM_LKF_FORCEUNLOCK on an owned userspace
lock and the file descriptor is closed, dlm_clear_proc_locks() calls
unlock_proc_lock() with DLM_LKF_FORCEUNLOCK | DLM_LKF_IVVALBLK.
validate_unlock_args() sees DLM_LKF_FORCEUNLOCK already set in
lkb->lkb_exflags, returns -EINVAL, triggers WARN_ON(1), and aborts the
cleanup unlock while dropping the process list reference.

Reject DLM_LKF_FORCEUNLOCK alongside DLM_LKF_CANCEL in set_lock_args(),
enforce DLM_LKF_CANCEL in dlm_user_deadlock() so set_unlock_args()
rejects DLM_LKF_FORCEUNLOCK and validates through the cancel path, and
restrict the WARN_ON(1) on -EINVAL in validate_unlock_args() to
in-kernel locks (!DLM_DFL_USER_BIT).

Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
Fixes: 8b4021fa436f ("[DLM] canceling deadlocked lock")
Fixes: 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM (CONFIG_DLM=y, KASAN, lockdep) by the author. A
standalone C reproducer has been shared privately with the DLM
maintainers.

 fs/dlm/lock.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..19665becf1d5 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -2769,7 +2769,7 @@ static int set_lock_args(int mode, struct dlm_lksb *lksb, uint32_t flags,
 	if (!(flags & DLM_LKF_CONVERT) && (namelen > DLM_RESNAME_MAXLEN))
 		goto out;
 
-	if (flags & DLM_LKF_CANCEL)
+	if (flags & (DLM_LKF_CANCEL | DLM_LKF_FORCEUNLOCK))
 		goto out;
 
 	if (flags & DLM_LKF_QUECVT && !(flags & DLM_LKF_CONVERT))
@@ -3014,13 +3014,17 @@ static int validate_unlock_args(struct dlm_lkb *lkb, struct dlm_args *args)
 	case 0:
 		break;
 	case -EINVAL:
-		/* annoy the user because dlm usage is wrong */
-		WARN_ON(1);
-		log_error(ls, "%s %d %x %x %x %x %d %s", __func__, rv,
-			  lkb->lkb_id, dlm_iflags_val(lkb), lkb->lkb_exflags,
-			  args->flags, lkb->lkb_wait_type,
-			  lkb->lkb_resource->res_name);
-		break;
+		if (!test_bit(DLM_DFL_USER_BIT, &lkb->lkb_dflags)) {
+			/* annoy the user because dlm usage is wrong */
+			WARN_ON(1);
+			log_error(ls, "%s %d %x %x %x %x %d %s", __func__, rv,
+				  lkb->lkb_id, dlm_iflags_val(lkb),
+				  lkb->lkb_exflags, args->flags,
+				  lkb->lkb_wait_type,
+				  lkb->lkb_resource->res_name);
+			break;
+		}
+		fallthrough;
 	default:
 		log_debug(ls, "%s %d %x %x %x %x %d %s", __func__, rv,
 			  lkb->lkb_id, dlm_iflags_val(lkb), lkb->lkb_exflags,
@@ -6044,7 +6048,7 @@ int dlm_user_deadlock(struct dlm_ls *ls, uint32_t flags, uint32_t lkid)
 
 	ua = lkb->lkb_ua;
 
-	error = set_unlock_args(flags, ua, &args);
+	error = set_unlock_args(flags | DLM_LKF_CANCEL, ua, &args);
 	if (error)
 		goto out_put;
 
-- 
2.34.1

