Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810335;
	b=wZgOdKM6fFYYLECdKF9wpNl79svluHHvVceDjqXQhPwGgECLmWTWDbLr9AWFhzyz9S3F
	 M5tWWs7sASEou4kysF6Kxy5mKRQbNdofc2jt//I5aTDyyKaO1mXbM1BG+W+FPcURDdtBt
	 5Tb1Ni+yknFQrzzq8OcKEJy3gGZb8HLuovJxTpTzTEOBXlYe5SvaYxOnn6RZmKfk+sbEz
	 pxPexW5KupecsOt+DIG+eGcF2mhL60LZ76OZRYE5OqoTmOdZtjCqeZAFxXhJ5P9JGAqnN
	 Uxh8kHy6gHSkhlOoEYKkhAmBjxTvoqGmgKtyXZ6Jr9yscGoMjnhRJGU/ygSyRg9zkhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810335;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rRT6a+/nchsrWg5Vkfa+4/iHS2uh37cDAFqdA4Pi1+4=;
	b=mvSf5EWgsb56dxx0EJzeY5BQ2rh5JQ0FuT1Kf1WbWa46pABInm4evrYM6ZaF9o8fX/7e
	 xZa7be4wKjIg/fUNldZz3VPQXN5AP+/NOxytBOi3/1vWfx1ERL6nDOvuVCL+6HSfH6y8S
	 g3QSFVnL8kc7fRqQefojWH6W+KLG+jGQUg2hcbjZm5gSrtP9E8K8XlNWhai+RNII7EdV4
	 sO+QYjrSmUCwX6DGeExrRIwHw6Kwps4xEYdGFL3biNBNalmN3gsQVQ0pwyd9TNYP8H4BM
	 2QLJWrTyibVkSrZnegLK9z+UdDUn1slhhsF/kgVQYBIFrBJ5Ws/h7XWDwFscC3nscCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmzeDBLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B08606A31F
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 13:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmzeDBLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AFB1F000C4;
	Fri,  1 Jan 2027 13:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798810335;
	bh=rRT6a+/nchsrWg5Vkfa+4/iHS2uh37cDAFqdA4Pi1+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NmzeDBLUtiARBqTFBbyN6yJpGy2+RGA+EK+vAwsLdnPgLkpzD6KPJVZiM2tR5avKV
	 uifZAks7M3MaRBf0QSvvbtD+olBvHMzGR7U4mZWf3tAdakN4w86xLyr/oBgbhFMZEj
	 pkC/QTaLX6WEhpKpCovJ7Pn/kcvMvPD+ta1e0+rxyKz1VZeD5Y9DZYZTC8g9QJjE9u
	 JQAOczyTB0j4wAoCH6lb5WpaKwEY6DH8MqP4eMwahYLiER7lgpfDf5FfDo9wZFN1So
	 ztg2sF7vTXrNCqKyobkWwRXPgyfE+sIkvOOIerQeNPRhR4sdsv9GuFhDDpAzmnTbFY
	 Ttr8xY2sJA+fg==
Message-ID: <sashiko-outbox-294732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dlm: reject unlock-only flags in lock and deadlock
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <20270101131125.905647-1-ptilopsis@cuc.edu.cn>
References: <20270101131125.905647-1-ptilopsis@cuc.edu.cn>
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
Date: Fri, 01 Jan 2027 13:32:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dlm: stale DLM_LKF_CANCEL in lkb_exflags breaks repeat
  deadlock cancel
--

commit efadf04b8b76ffe3d5cdaed9784f6ce81fcf09c7
Author: Yihuai Zhang <ptilopsis@cuc.edu.cn>

dlm: reject unlock-only flags in lock and deadlock requests

This patch rejects DLM_LKF_FORCEUNLOCK in set_lock_args(), enforces
DLM_LKF_CANCEL in dlm_user_deadlock(), and restricts the WARN_ON(1) on
-EINVAL in validate_unlock_args() to in-kernel locks.

> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index 934afc93464fc..f2828625e95b1 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c

[ ... ]

> @@ -6072,7 +6076,7 @@ int dlm_user_deadlock(struct dlm_ls *ls, uint32_t f=
lags, uint32_t lkid)
> =20
>  	ua =3D lkb->lkb_ua;
> =20
> -	error =3D set_unlock_args(flags, ua, &args);
> +	error =3D set_unlock_args(flags | DLM_LKF_CANCEL, ua, &args);
>  	if (error)
>  		goto out_put;

[Severity: Medium]
Can unconditionally ORing DLM_LKF_CANCEL leave a stale DLM_LKF_CANCEL bit in
lkb->lkb_exflags and break repeat dlm_user_deadlock() calls?

When dlm_user_deadlock() cancels a pending conversion with flags =3D=3D 0,
validate_unlock_args() sets lkb->lkb_exflags |=3D args->flags.  Neither
revert_lock() nor receive_flags_reply() clears DLM_LKF_CANCEL when the
lock returns to DLM_LKSTS_GRANTED.

On a subsequent dlm_user_deadlock() call while the lock is granted,
validate_unlock_args() checks lkb->lkb_exflags & DLM_LKF_CANCEL before
the DLM_LKSTS_GRANTED check and returns -EINVAL instead of -EBUSY (which
dlm_user_deadlock() converts to 0, as repeat flags =3D=3D 0 calls did befor=
e).

Clearing DLM_LKF_CANCEL from lkb->lkb_exflags when a conversion cancel
reverts the lock to granted would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101131125.9056=
47-1-ptilopsis@cuc.edu.cn?part=3D1
