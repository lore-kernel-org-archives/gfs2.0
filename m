Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894895;
	b=xFryH3tuMzVE8qee/85Y9U6uRwtDRzox8YneMDbkzM4DWERblG6y+R5lOcu9xhxPq2Cj
	 vXfBHjmb/+TzBehlPCO8/oZP88nihJfCyt31aCv+ySqd9vIUZU3t5dtaF2FjFdfzubaKM
	 SpiiE6LrzZCqZ95b0KjLZxUXZ+QKLvf80DLJFsQoBe3YkWV0qlKMA8DU1nMvojCdpFoBA
	 ZU7hFFz2++n42olDHTt3pfM/V8ASeTP3U4iVi/hVU9nQKwdhvIqZx24Bgfjjpla4+tokl
	 NxHwpI/n3154GFzh++mBsV1kOstXuUrr+5KnRNsj6Kde6F2GlcLMrF/Ln0lc2/4iZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R2aiXrbf3nEwI8sk8pDz6bpoRVWwSgyQnMuZEuQesCo=;
	b=eZDrYSg7eJ9n3NScgWgVq0RjLs5GmpBuT6n5l+OAAaZHTPj2huJBtR0ygy1u9A7GhRaf
	 jorhRbdc3w90yJuvYUYexYwKyg37r7Ad2mgiU7vkY5/rp2H0/PEDIRT/Ghq5AkZvATVhH
	 QvsTIQve529Iv9+4rnfGP6CRY0Hych1ZLDTxMYORDDDRpSLa6jRdVmfvDUuIEz0K7Aa+a
	 syLN3gjsTQOBSDl/MLzeIUCm+hV4VvJTSLfH7kW+IXrev2lKjgbtix0crbwH93+QfbHjF
	 lx/JBaW+hmnzBlVuhUxPYhbh4pzF0yVYcM35ZJES/RlDxBC0VyOjxl1qeoqeTWLS8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7yX8cLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA2F606A31F
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 13:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X7yX8cLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D563F1F000C4;
	Sat,  2 Jan 2027 13:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894895;
	bh=R2aiXrbf3nEwI8sk8pDz6bpoRVWwSgyQnMuZEuQesCo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X7yX8cLeF7V8lv2GSFIoBiSGY4mnbU2LWYFf5WboSBBC+7m0g1b0yosmWs8onq+cK
	 QJawHNo6wt1qrtPbwB2g7FPlTk7fTaTps0ybyDZGAFUUWR1MyeIKgo/OSdARnsiMqb
	 +FuiyA0X4lfj8ozcd778DjUn4kJQrlF9VtZuwdaPzV7NrvitSAa/kB3GXeea+67SWj
	 kXQgCfU5JCAzvi6LIu7f2tEZj5P1GEXbW8Eb1lDzo7ZWIL28NRBf7/ggcxKmNea+Ll
	 PCTPed8xEUjAZHkMGHuqViGxMv681Y76xYaC9MeL/Pa8fVASFHyVeP5fo+/VBM8ETB
	 H7KCwUKqXwzRw==
Message-ID: <sashiko-outbox-295430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dlm: reject unlock-only flags in lock and deadlock
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <20270102124428.1394019-1-ptilopsis@cuc.edu.cn>
References: <20270102124428.1394019-1-ptilopsis@cuc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 13:01:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dlm: dlm_user_deadlock() skips DEADLOCK_CANCEL_BIT on -EBUSY
  cancel paths
- [Medium] dlm: stale DEADLOCK_CANCEL_BIT left set on failed or moot
  remote cancel
- [Low] dlm: unlocked lkb_exflags reads race with remote cancel flag
  clears
--

commit 76a6e422c0850c46e4143053e479324281d42eda
Author: Yihuai Zhang <ptilopsis@cuc.edu.cn>

dlm: reject unlock-only flags in lock and deadlock requests

This commit rejects DLM_LKF_FORCEUNLOCK alongside DLM_LKF_CANCEL in
set_lock_args() and device_user_lock(), enforces DLM_LKF_CANCEL in
dlm_user_deadlock(), clears DLM_LKF_CANCEL on several cancel completion and
failure paths, and limits the -EINVAL WARN_ON(1) in validate_unlock_args()
to in-kernel locks.

> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index 934afc93464fc..e9595e8201013 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -1828,6 +1828,7 @@ static int _remove_from_waiters(struct dlm_lkb *lkb=
, int mstype,
>  			  lkb->lkb_id);
>  		lkb->lkb_wait_type =3D 0;
>  		lkb->lkb_wait_count--;
> +		lkb->lkb_exflags &=3D ~DLM_LKF_CANCEL;
>  		unhold_lkb(lkb);
>  		goto out_del;
>  	}

[Severity: Low]
Can clearing DLM_LKF_CANCEL here (and in _receive_cancel_reply(),
revert_lock(), and send_cancel()) introduce a data race on lkb->lkb_exflags
with device_close()?

Remote reply handlers update lkb->lkb_exflags under lock_rsb(r), while
del_proc_lock() and dlm_clear_proc_locks() read lkb->lkb_exflags without
holding lock_rsb(r) or using READ_ONCE():

CPU0 (device_close)               CPU1 (remote reply)
dlm_clear_proc_locks()            _receive_convert_reply()
  del_proc_lock()                   lock_rsb(r)
    lkb->lkb_exflags & ...            _remove_from_waiters()
      <-- data race                     lkb->lkb_exflags &=3D ~DLM_LKF_CANC=
EL

Although the two sides access disjoint bits (DLM_LKF_PERSISTENT vs
DLM_LKF_CANCEL), the unmarked concurrent access is a data race under KCSAN.
Using WRITE_ONCE() and READ_ONCE() on lkb->lkb_exflags would avoid it.

[ ... ]

> @@ -3686,7 +3692,12 @@ static int send_unlock(struct dlm_rsb *r, struct d=
lm_lkb *lkb)
> =20
>  static int send_cancel(struct dlm_rsb *r, struct dlm_lkb *lkb)
>  {
> -	return send_common(r, lkb, DLM_MSG_CANCEL);
> +	int error;
> +
> +	error =3D send_common(r, lkb, DLM_MSG_CANCEL);
> +	if (error)
> +		lkb->lkb_exflags &=3D ~DLM_LKF_CANCEL;
> +	return error;
>  }
> =20
>  static int send_grant(struct dlm_rsb *r, struct dlm_lkb *lkb)

[Severity: Medium]
Should send_cancel() also clear DLM_IFL_DEADLOCK_CANCEL_BIT when
send_common() fails, and similarly in _remove_from_waiters() and
_receive_cancel_reply() when a remote cancel turns out to be moot?

dlm_user_deadlock() sets DLM_IFL_DEADLOCK_CANCEL_BIT before calling
_cancel_lock(), and queue_cast() only clears that bit when delivering
-DLM_ECANCEL.

When a deadlock cancel fails to send or is preempted by a convert grant,
clearing DLM_LKF_CANCEL lets a subsequent normal dlm_user_cancel() proceed,
and the stale DLM_IFL_DEADLOCK_CANCEL_BIT causes queue_cast() to report
-EDEADLK instead of -DLM_ECANCEL.

[ ... ]

> @@ -6072,7 +6085,7 @@ int dlm_user_deadlock(struct dlm_ls *ls, uint32_t f=
lags, uint32_t lkid)
> =20
>  	ua =3D lkb->lkb_ua;
> =20
> -	error =3D set_unlock_args(flags, ua, &args);
> +	error =3D set_unlock_args(flags | DLM_LKF_CANCEL, ua, &args);
>  	if (error)
>  		goto out_put;

[Severity: Medium]
Does forcing DLM_LKF_CANCEL here cause dlm_user_deadlock() to report
-DLM_ECANCEL instead of -EDEADLK when validate_unlock_args() returns -EBUSY?

With DLM_LKF_CANCEL set, validate_unlock_args() cancels an lkb on
lkb_rsb_lookup immediately (queuing -DLM_ECANCEL) or arms
DLM_IFL_OVERLAP_CANCEL_BIT for a lock waiting on lookup, request, or
resend, and returns -EBUSY.

In dlm_user_deadlock(), any non-zero return from validate_unlock_args()
skips setting DLM_IFL_DEADLOCK_CANCEL_BIT:

fs/dlm/lock.c:dlm_user_deadlock() {
    ...
	error =3D validate_unlock_args(lkb, &args);
	if (error)
		goto out_r;
	set_bit(DLM_IFL_DEADLOCK_CANCEL_BIT, &lkb->lkb_iflags);
    ...
}

Because dlm_user_deadlock() then converts -EBUSY to 0, the lock is canceled
without DLM_IFL_DEADLOCK_CANCEL_BIT set, so queue_cast() delivers
-DLM_ECANCEL instead of -EDEADLK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102124428.1394=
019-1-ptilopsis@cuc.edu.cn?part=3D1
