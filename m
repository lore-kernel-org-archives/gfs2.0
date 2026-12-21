Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830870;
	b=beMji8ULwu42GqGBWlIxiR26HQhlMtQNs/mfN9q9FiM5o9POtv7PwbESupZj6b/TUtS0
	 wLxDDb7J60bD6e0WF92aqB3Z7ImcEoLVvNdXp6KqhvrCp5nbcj3ogUBiqsBLUsdVFeGSS
	 zSeYaBwsHQ1OQUdjiHssYsN9wzSyGgiZQAjW80DqaV5lhzxkFSwI9HHj8r4tsOe9wa9e6
	 MBWRerr/DHekUu3TvQRcQ1sv3W33F+UI6WQ1kAJLYG0BJgW+/A9vCCgfaBrdscXKABlUG
	 o0AGG2gc+rOUQ7GP4zJc57kKIEC+8XkX02jI8wJ0Mwm5fTYpYccEx3YiLOzIVKw8j4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xr1kjIr4l9Yeqk0LMtli9tfJT91BfzroklZZptBCyfQ=;
	b=a7lgUyAU0nzCH6BJoXYsWjQwisAbMzzJ6uklq2xTrZyP4Ryt1yoD9q4K3tdNjFiVOYtE
	 PGM4rSRBl7TnQ6Mnf/xyfc+oAAeMKRJmMe1P5cFC1EgmoOMfKNbJt4kQ3gR/i4+FY/91f
	 Yk/fAQw8XLiCBOu8GSu+5LJNoBVECakunY40WtQVnEqm+H/o06EjzMFnEkM8slZ6FTeQP
	 ukkh93zMkcAkpn5zICitF4oqotwIHRToea+eOjwaPPIZ5mSqIk0xjUqZJ5i3qHJQz/AhD
	 duzbtWCAeBStQr+9LCP3Lj878nTyIlUOaSmDLbjH7q9T1PYKXVyYOBpw4LxUGvofk7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTQrCX7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7278D606A31A
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 05:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTQrCX7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BF6A1F000D9;
	Mon, 21 Dec 2026 05:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797830870;
	bh=xr1kjIr4l9Yeqk0LMtli9tfJT91BfzroklZZptBCyfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lTQrCX7rkXNcgXH6Xnkuc94jflS6kppRew21zigIBUbc8d4hCrnGz07F67kJjdrpX
	 axZvZJjV0GR9ywnigkWlwxCU66myl7U8Z5pqIc3WMGXP+tbYb1c0JmOsWiJbWdBAi+
	 QV1Mc2nT3cts3pcaUO5QJ47mUYlMyMG4+aNr1kqAlXGWXVFrRsQmqAnCuT+YYwTsG/
	 qoaZZ5iF2ra27plYXBpqMtFtxS8W0PKptwIaMcvQuX+Z3VQmQkyBLdzeMLpKlOHIrB
	 OnBnfv1BLyA5IJqNTBN0cdlk5RJq7bPqr1mQ5KTjhHI1OqAw18pc94wkWu1eNPMQ+R
	 0TN8s2c0sMsyQ==
Message-ID: <sashiko-outbox-280949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: add smp_mb__after_atomic() before wake_up_bit()
 in gfs2_clear_glop_pending()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, "Andreas Gruenbacher" <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn>
References: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:27:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gfs2: open-coded clear_and_wake_up_bit() in
  gfs2_clear_glop_pending()
- [Low] gfs2: missing Fixes trailer for gfs2_clear_glop_pending() bug
  fix
--

commit 1b60c06bd1b0c2bfe8d4fa035ed836fff0371076
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> gfs2: add smp_mb__after_atomic() before wake_up_bit() in gfs2_clear_glop_=
pending()
>
> Insert `smp_mb__after_atomic()` between `clear_bit_unlock()` and `wake_up=
_bit(&ip->i_flags, GIF_GLOP_PENDING)` in `gfs2_clear_glop_pending()` (`fs/g=
fs2/glops.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/gfs2/glops.c:277`
>
> ```c
> static void gfs2_clear_glop_pending(struct gfs2_inode *ip)
> {
>         if (!ip)
>                 return;
>
>         clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
>         wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
> }
>
> /**
>  * gfs2_inode_metasync - sync out the metadata of an inode
>  * @gl: the glock protecting the inode
>  *
> ```
>
> Analysis:
> `wake_up_bit()` missed-wakeup defect in `fs/gfs2/glops.c:276-277`.
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a missed-wakeup bug in gfs2_clear_glop_pending().  Should
this include:

  Fixes: 4fd1a5795214 ("gfs2: Get rid of flush_delayed_work in gfs2_evict_i=
node")

> diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
> index 2073bbf5c8cff..081c409dff71b 100644
> --- a/fs/gfs2/glops.c
> +++ b/fs/gfs2/glops.c
> @@ -273,6 +273,7 @@ static void gfs2_clear_glop_pending(struct gfs2_inode=
 *ip)
>  		return;
> =20
>  	clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
> +	smp_mb__after_atomic();
>  	wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
>  }

[Severity: Low]
Can this use clear_and_wake_up_bit(GIF_GLOP_PENDING, &ip->i_flags)
instead?  It already encapsulates clear_bit_unlock(),
smp_mb__after_atomic(), and wake_up_bit(), and fs/gfs2 already uses it
in gfs2_instantiate() and elsewhere.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946959.383472=
6.6501716882243598480@otcaix.iscas.ac.cn?part=3D1
