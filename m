Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893873;
	b=EjMY+CsFXD/bZuM/H+zWyG/N75iP7xo2NFHiY5QpJY8x2Ghu1xBLMYx840q/vvlKj5PN
	 RFV5Ba0qsAvehfxZuuao19VtspDbNU6FfK+cbBa/vm0P1hJaRflE9FfthxVzp73kj9INs
	 B4j53q7LSqdJIBVrYTJ0ZwvrlNIQgr6JrcsFd8qAL09NNzeg9Lbx7PTg/ZNeNCNzSfPs4
	 UmQQIY38l1YVIARq5kWkzlahiOFkTBNCUI6v1Bd8fXhOLzaEtTxqHhbSTytan108Q0oPg
	 z05hij+xdscE8dx/5+I+tPSA5iy2UjqNDykxayjlMuX27/7+WsGfiAhbRopfGGXfYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893873;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=me0cYyzEYMnFBPjLThr0+cpkP2T796zPKwNS+qvzGzk=;
	b=lcFhVEQY2OskvaPekDrnJsPGMAh4vcjII5v9xEttzSIUi9s3r9Qzk0bLjQBgNThKjI9H
	 L1GTNmYO4HOUhF4TjVeT92AfRaDWnJNWNCmNLVlu+oreLXRTBD5rjFX6Tc9ZDEu5wViGr
	 skaN8zYzE331stPF7oGEdPV8lTlWAgQ2y7aVlGyeDPu5hUkDm6SotzHXVltajDxrLlgs+
	 yUgRZXp5+shsa38yeuGA8OatrNw4o0mLHNsmjczXf70Abtlhga1C0TbNaze5jPwK0adCK
	 YomxGIaX7QN1Ua1qZ3Z7TYJuLkeFtibIQCjWl0qZZNEXGVKX2CQQYgy/DtYEpxxq2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=ZfzbM7Za;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12C6606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 12:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12C6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=ZfzbM7Za
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7301142bf;
	Sat, 2 Jan 2027 20:44:29 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH v2] dlm: reject unlock-only flags in lock and deadlock requests
Date: Sat,  2 Jan 2027 12:44:28 +0000
Message-Id: <20270102124428.1394019-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d66e17e703a2kunme3fc82fae397a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUhKVkgYSUhITkpLSRhJGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=ZfzbM7ZaK//2LqPJlxDMdFzOgiSj/6yNJxHKm8szEoXmQk0AKT1lV3GhlCg3CycCDI6xcZ+iKNK81ZnWyeDbl6/DBZb2uy6QOKPk3ZLdh6J/suGUFmJfVByQHXsGRreGK96Lzv53H6lkQ5aJ21voVgMDNN2RE5TUTkt1OXU+894=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=me0cYyzEYMnFBPjLThr0+cpkP2T796zPKwNS+qvzGzk=;
	h=date:mime-version:subject:message-id:from;

set_lock_args() rejects DLM_LKF_CANCEL on lock request and conversion
paths, but does not reject DLM_LKF_FORCEUNLOCK. Similarly,
device_user_lock() passes raw userspace flags into
dlm_user_adopt_orphan(), which records them in lkb->lkb_exflags without
calling set_lock_args(), and dlm_user_deadlock() passes raw userspace
flags to set_unlock_args() without enforcing DLM_LKF_CANCEL, allowing
DLM_LKF_FORCEUNLOCK to be recorded in lkb->lkb_exflags on a granted
lock that _cancel_lock() leaves active.

When lkb->lkb_exflags carries DLM_LKF_FORCEUNLOCK on an owned userspace
lock and the file descriptor is closed, dlm_clear_proc_locks() calls
unlock_proc_lock() with DLM_LKF_FORCEUNLOCK | DLM_LKF_IVVALBLK.
validate_unlock_args() sees DLM_LKF_FORCEUNLOCK already set in
lkb->lkb_exflags, returns -EINVAL, triggers WARN_ON(1), and aborts the
cleanup unlock while dropping the process list reference.

Reject DLM_LKF_FORCEUNLOCK alongside DLM_LKF_CANCEL in set_lock_args()
and device_user_lock(), enforce DLM_LKF_CANCEL in dlm_user_deadlock() so
set_unlock_args() rejects DLM_LKF_FORCEUNLOCK and validates through the
cancel path, clear DLM_LKF_CANCEL from lkb->lkb_exflags once a
conversion cancel reverts to granted, fails to send, completes during
recovery, or becomes moot so repeat cancel/deadlock requests do not trip
on a stale flag, and restrict the WARN_ON(1) on -EINVAL in
validate_unlock_args() to in-kernel locks (!DLM_DFL_USER_BIT).

Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
Fixes: 8b4021fa436f ("[DLM] canceling deadlocked lock")
Fixes: 2ab4bd8ea3a6 ("dlm: adopt orphan locks")
Fixes: 9ac8ba46a701 ("fs: dlm: handle -EINVAL as log_error()")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Changes in v2:
- Clear DLM_LKF_CANCEL from lkb->lkb_exflags in revert_lock(),
  _remove_from_waiters(), send_cancel(), _receive_cancel_reply(), and
  dlm_recover_waiters_post() when a conversion cancel reverts the lock
  to granted, fails to send, completes during recovery, or becomes moot,
  so subsequent dlm_user_deadlock(..., flags=0) calls on the granted
  lock continue to return 0 instead of -EINVAL.
- Reject DLM_LKF_CANCEL | DLM_LKF_FORCEUNLOCK upfront in
  device_user_lock() so userspace DLM_USER_LOCK orphan adoption cannot
  record unlock-only flags in lkb->lkb_exflags either.
- Link to v1: https://lore.kernel.org/r/20270101131125.905647-1-ptilopsis@cuc.edu.cn

Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM (CONFIG_DLM=y, KASAN, lockdep) by the author.

 fs/dlm/lock.c | 33 +++++++++++++++++++++++----------
 fs/dlm/user.c |  3 ++-
 2 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..456587a8ae3e 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -1817,6 +1817,7 @@ static int _remove_from_waiters(struct dlm_lkb *lkb, int mstype,
 			  lkb->lkb_id);
 		lkb->lkb_wait_type = 0;
 		lkb->lkb_wait_count--;
+		lkb->lkb_exflags &= ~DLM_LKF_CANCEL;
 		unhold_lkb(lkb);
 		goto out_del;
 	}
@@ -2035,6 +2036,7 @@ static int revert_lock(struct dlm_rsb *r, struct dlm_lkb *lkb)
 	int rv = 0;
 
 	lkb->lkb_rqmode = DLM_LOCK_IV;
+	lkb->lkb_exflags &= ~DLM_LKF_CANCEL;
 
 	switch (lkb->lkb_status) {
 	case DLM_LKSTS_GRANTED:
@@ -2769,7 +2771,7 @@ static int set_lock_args(int mode, struct dlm_lksb *lksb, uint32_t flags,
 	if (!(flags & DLM_LKF_CONVERT) && (namelen > DLM_RESNAME_MAXLEN))
 		goto out;
 
-	if (flags & DLM_LKF_CANCEL)
+	if (flags & (DLM_LKF_CANCEL | DLM_LKF_FORCEUNLOCK))
 		goto out;
 
 	if (flags & DLM_LKF_QUECVT && !(flags & DLM_LKF_CONVERT))
@@ -3014,13 +3016,17 @@ static int validate_unlock_args(struct dlm_lkb *lkb, struct dlm_args *args)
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
@@ -3670,7 +3676,12 @@ static int send_unlock(struct dlm_rsb *r, struct dlm_lkb *lkb)
 
 static int send_cancel(struct dlm_rsb *r, struct dlm_lkb *lkb)
 {
-	return send_common(r, lkb, DLM_MSG_CANCEL);
+	int error;
+
+	error = send_common(r, lkb, DLM_MSG_CANCEL);
+	if (error)
+		lkb->lkb_exflags &= ~DLM_LKF_CANCEL;
+	return error;
 }
 
 static int send_grant(struct dlm_rsb *r, struct dlm_lkb *lkb)
@@ -4673,6 +4684,7 @@ static void _receive_cancel_reply(struct dlm_lkb *lkb,
 		queue_cast(r, lkb, -DLM_ECANCEL);
 		break;
 	case 0:
+		lkb->lkb_exflags &= ~DLM_LKF_CANCEL;
 		break;
 	default:
 		log_error(r->res_ls, "receive_cancel_reply %x error %d",
@@ -5286,6 +5298,7 @@ int dlm_recover_waiters_post(struct dlm_ls *ls)
 				break;
 			case DLM_MSG_CONVERT:
 				if (oc) {
+					lkb->lkb_exflags &= ~DLM_LKF_CANCEL;
 					queue_cast(r, lkb, -DLM_ECANCEL);
 				} else {
 					lkb->lkb_exflags |= DLM_LKF_FORCEUNLOCK;
@@ -6044,7 +6057,7 @@ int dlm_user_deadlock(struct dlm_ls *ls, uint32_t flags, uint32_t lkid)
 
 	ua = lkb->lkb_ua;
 
-	error = set_unlock_args(flags, ua, &args);
+	error = set_unlock_args(flags | DLM_LKF_CANCEL, ua, &args);
 	if (error)
 		goto out_put;
 
diff --git a/fs/dlm/user.c b/fs/dlm/user.c
index 0b0a7e1bd109..2df33fad080c 100644
--- a/fs/dlm/user.c
+++ b/fs/dlm/user.c
@@ -258,7 +258,8 @@ static int device_user_lock(struct dlm_user_proc *proc,
 	if (!ls)
 		return -ENOENT;
 
-	if (!params->castaddr || !params->lksb) {
+	if (!params->castaddr || !params->lksb ||
+	    (params->flags & (DLM_LKF_CANCEL | DLM_LKF_FORCEUNLOCK))) {
 		error = -EINVAL;
 		goto out;
 	}
-- 
2.34.1

