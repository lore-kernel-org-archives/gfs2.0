Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587592;
	b=nX/GsPVXn7L5RthljqXwVfucHnh/f7z8JlbrHHPOda2egzZm1Ru3KtltZd43P7tbBbTq
	 LL0Bnz6fKe3RySKmncWMNml3TgwySsT8ong4AhdmE1jDDeOwXggPGUQTYhM1+rwqtaYA7
	 W3mLeqB9J+XjDlRJr5KC1cjWztI+mwf3NNAgS1JuH/WuFpHwfyff27Uy9xnugClqIgx6H
	 16nzMWLaHvQ+oJVYOxyhlyNoRwxJdCzM+TsOAOK4linH7OXM+sM4DmUQ0u+8h08ZMqT3I
	 xB6nHdy1KohfQgEd9HjA13rgtd6s1CKTYR7e+UB+lHPcsl4qhNMyOFSE5Fc91DAhArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
	b=rmx7fapzA69Ry3M6l6P9EVJ5394NvAO52LNhCnDWo4Ji5sNC/c9Cyf+5ljrfal/egXfO
	 qWx3hIBv64MSrvbqsZlPsDATNpveNo04QTG6b5Ki3HhRiCIgqd0XuhKayXY5NBDvI7FBU
	 TSJCNwsNUELrRXyWH24Sstofhuz1cFGCO+3s8y4WbP6i5lmhWGjqfzk5EblcCbv/3RDus
	 Y4vmg2quM47JuxfuUPg79tv6xlMFTX8VqpYRrLTmman8sTbVgAr3eaJ/iDsfQ8f5rZy9f
	 47pvwy0jVmW81n1tkuk7pErjcEhxrjucdAZNloD7pPLBOz4DQphnWv/3cic0u282d4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CqZvJKYY;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3719606A32D
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 09:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3719606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CqZvJKYY
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1165233f8f.3
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 01:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797587590; x=1798192390; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
        b=CqZvJKYY8ym6fOgOzhJMCQPGItdA+a939YsM7Juq4lvR2ncjcqnb1+/m5kWqRymU8q
         0iH+93bd5ekrAvcyfo09R3sDIXgsUJCC8OZHcKTofQKuqNhQi7tly87h+zQmjXPQGYg3
         oFTYeN4arWiJSokgLUXDf4mIghjXAbP8WAkKA3DQ5cVHRLGt3kUhOPye1loSgZILkCuC
         IR+mxXoeiANG0VzMzsxrD9Ng0SKS7AJY4ZOOXXMzSaWUlr3b81KgfgZAsOhHpTxBy3w5
         i+KAkD4E01pyswnhSv9bpRe6vvIvtlEokXg28reV8wQqm7aeK9dPyFdeXdRirP9oXYOA
         TvNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587590; x=1798192390;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uv/v5PkmbuUdyJmIB8qod5BIvcX+clyTKDNBjZOhTz0=;
        b=WPMPNU+ncZa1NMHeZiRkb90blwIWaMS2hX1FCU8VZuD6oUEgta8dXmlJ8BBtYrzKWY
         QMrt8qQD2YhpvAG0a02phGNuziFU72p6tK+OqUyKPkRabgCcdI3dYhiY6Li4jxr55lVS
         320P37w3W6u3y2vtJoWOg2b+tx6PslGaNUua6G42/q3pv+sFwtXpaNiZ9fnDyyBd4C7n
         j7DYoNdFa8WOyK1xroGEx3HKLYL1Mwo9SDTzxQaVGyIMlOzkznCSJy833jD5yplDlTka
         O5lNqyYx9vrF+UqZi5QBlDkqTKSAPFGMO+//73FpkHLSbLMQZlQhUNDe2jaj6Moz4FtV
         TyJw==
X-Gm-Message-State: AB4q+uFAB63UCiZPXKHxZkw3Jo3RvmMoIEShcstW3WfR/gafCMYEGO2U
	qRC6LzunDa21H8ZYRNScSGv2FGfxQXikNRSdPNtg5X4DaNEfZ/il6JRhyE8QHzAN6Fbs
X-Gm-Gg: AZFdTZeLSUVK72l8EheonAioeZr8FtISCiPVuLl5NKWsWcPPF2vp2tAYI/n7ajelPdm
	os1aGhzh0yzxuFeH2g2+iaGMSwljhNcf8AYh27v4CmxupyuQ4W0XktYW18DvqbsMtzC+lwGc3SW
	7pei+ZasnyG5uw+XuzmnP/7jWjVPWICML0SHMTJCW7sUI6iYI0gw+NXpcXotjlwa/L4G/2SU9QR
	/riRi++i+grtT/SVRn1BwonapixKc26ZA2Std53iO1T91PxOms2+vAL1lo6nQL9Wl54fZHDGv30
	lHSeKMMXRLYorxwMtJv8Ke2Cc6mmN+CiyVQQCt5OGNdFsq1WoXM0uV3fIbBEcG/LyD77RfX9+Mk
	Q1ZkCQKGJhwtU16XE6Hdc2+z9MKv02osnopn6UqGdnr0EgrwH3+inFVYqRAijObOeJ0YoaWWd6w
	22AopoJcyQhiW34GAIaX/2b71fkNWUurNW84tw9JUOKnFtJhWmj6p6nMBQvVQ/FuvwHNB0T1DJm
	BOmLZW3LKUsR5wuUcshizsbLED2nlF49kLhTg9KF/uT8tp+MEJtfs1BzUKv7Kx+8ef5QW5HjYR0
	gOrBTSE6Ney2liw4OSoaHfYpKa5FJ1S5OdYuXiAaQZ7hejaJIBotOvPNH9XycANcNmkhbCNldVx
	NnF1v97Xp5Q==
X-Received: by 2002:a05:6000:250e:b0:4eb:d1b:e51e with SMTP id ffacd0b85a97d-4ec2001b027mr9152446f8f.34.1797587590176;
        Fri, 18 Dec 2026 01:53:10 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19816723f8f.19.2026.12.18.01.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:53:09 -0800 (PST)
Message-ID: <cb091a4c6d757cf60c581eeb318a76acf78754a6.camel@amutable.com>
Subject: Re: [PATCH] gfs2: hash the quota id instead of struct kqid
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 10:53:08 +0100
In-Reply-To: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
References: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Josef,

On Wed, 2026-12-16 at 15:17 -0500, Josef Bacik wrote:
> gfs2_qd_hash() hashes all the bytes of struct kqid.=C2=A0 That only works
> because it doesn't have any padding.=C2=A0 If somebody makes kuid_t
> bigger,
> there'd be padding, and the same id could end up in different
> buckets.
>=20
> Hash the id and the type instead.=C2=A0 No functional change.
>=20

If I understood it right, your point is that once we go with
k{u,g}id_t extension, padding can contain garbage after passing
struct kqid by value or returning it (or even copying), right?

> Signed-off-by: Josef Bacik <josef@bacik.io>

Anyways, this change makes code cleaner, because we should never
rely on how (struct kqid) is built. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> ---
> =C2=A0fs/gfs2/quota.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/gfs2/quota.c b/fs/gfs2/quota.c
> index b2984fb7b35c3..ade7e341be3fb 100644
> --- a/fs/gfs2/quota.c
> +++ b/fs/gfs2/quota.c
> @@ -88,7 +88,7 @@ static unsigned int gfs2_qd_hash(const struct
> gfs2_sbd *sdp,
> =C2=A0	unsigned int h;
> =C2=A0
> =C2=A0	h =3D jhash(&sdp, sizeof(struct gfs2_sbd *), 0);
> -	h =3D jhash(&qid, sizeof(struct kqid), h);
> +	h =3D jhash_2words(from_kqid(&init_user_ns, qid), qid.type,
> h);
> =C2=A0
> =C2=A0	return h & GFS2_QD_HASH_MASK;
> =C2=A0}
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-gfs2-quota-hash-1ce700f487af
