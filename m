Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586248;
	b=FMxNX8hp6kymui0agLKUGCKTsr4Tu21i4ocmGBbZIfI3jyStQYaeJkPew4vc8Tk7m3aw
	 eukCgBbUE6ov5FjlAXiQWzC+sJtZjTE+fEiPIFWb7HkyuAv09CmPCELd1FEX1WpmeZ8Ya
	 yv28LiVYusHvlaOx/sxCaVPnHYeOiBLbB5d4rJfUM4XARWB2Y9DyqNh77OeImKd8icbU8
	 DPxvw14RybVFS0OvS8CxcRo53RULcI3qiqguRwYjVJY7qqL/ZaZMRHLQo/z83AgCF3UJ0
	 lWl7v8B+lDGY3y46mlzfBMdN+rUJFM0vhDykJbfutUCRnZIXV0Ijc6qKpo646owhtPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
	b=u/rSvHjJR+mRZWBPTBhwho2ppZg0ROw5KD5WAEHwNcnEIYR/bg7aUvUSpRQgpwbd6dp8
	 v8Egek/5TQzKx7qpnUWSL7/MKJlfCP06HpfV2/cr/IZRtkAskjUAlDowU1dKutT4lxZdt
	 AInzcYis3ntAFiWyUc2uwRfrUlMF6+/JTss7myWyjr9OnWe44yAwo5gSHAYYLcFrNB5zo
	 Ij2SPYNl3PdRBmte5UWfUagg93/CE043VJhhzvypdeKNqSCVZ0GhDc5yqpZfB+SvWJGd0
	 0tnv8/+re4BPgxKElUyArj8Uahcou5cTqpz42TjEBgyLvki2TbrfOqRSvqbdbMdggLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkrMy8c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CB4606A331
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 09:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CB4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbkrMy8c
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5678b92ac1so254912066b.0
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 01:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586246; cv=none;
        d=google.com; s=arc-20260327;
        b=Zj1LOaBmF2NH6RWzSumtUB31rZ1aT/ZO7ZMpBwEv8yyVlN3Cs9L5UJpHfmGsOarROF
         e1dgchzqONDDsEnpuONRmgINkNQjtNC+FqAP7kmtF1WVuUcc8kRCdgpg995D1i/+dgqo
         xhPC2U+hgt/EqCzCZkNBpBmeunOUoWqk7Tuo4OoPYFQ4OlzJYbnbGJtamRBz9tPG6gxZ
         KVBl/+YjA9JdK5ECcua/I7CaeNrW9yKL3vJ5xCLtOkAEdWMCTqmeCwhvSbLglu9egd4h
         LA3iIvD+2FVi+b17hyuEC6FCBmezU2bz9v00RF2+HEQaNML4RG4fvf3z/wFfYWGCXejN
         xz2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        fh=LGpcNBvmzAr3DTw4rkcjYLNZ69UMKf5nTtHMAo778yw=;
        b=iRCsjXtoAvSzxU9mypBZtrKUt9ZpyWDvt2iuFSvti82ivR4TyR9CeYqWkQD6IVjp1k
         SIUac9FUS0XTIIcsE0GBL7N+sLV4kPCCxF1NRNBEQ6vBdHVeNJzo0hglwhXrdN+buVHT
         JUQrYYPviJf8RodyB2HnbQ9BRbiUG78ai050SvD8KzXApJ+tUesp9mvojOkZRv55yBRP
         ooSBxtBljyZPLptKBZWpsNsCcceaPJdU5idkX1V+/unhvjSJjay51kwYqYoANF9InHss
         0fjVA54gy8STlXs0PPS4PQ2tBs7BOwTfi5GQghvRipLFqJXDV5HwTlY8irF3PnBRh6E1
         UdnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586246; x=1798191046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        b=rbkrMy8cGw3MhSJBDNjwmgJK0wt048y9HG2W1B7D5fVzKO+9dNvdyBHDJA9l0dWN4P
         UiPcTQJbh/27ovu/Op93+QeLdCRM2GNFBMOchkox2TbNkPo/ArqbjK7Nj+moy1m58nhN
         s75Q8yQ6palEZcm82SqOxwwpnL2ckwrh5ZQNiYXUjYmyK86nPF9go76WSkDX1OBBTZSd
         iWz5OOatX+RqDO2OmBUoW4yv9A0d2vCSwCOyGK5ZYke5V9DUsiQ46QGV8bdCcApVcqAL
         I2c3bbJCcsu0oQTx7yte0dDEI+dsO9z4Hkh99r0UfWu5zILONHv4kGeds3piqiuB3141
         DUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586246; x=1798191046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzBn576z8VlNKtj8ybl8LnyndXMpe5U/muoXXAq5464=;
        b=nrmb1zdlYxGQiOzF24Z7sE13RhzhOB5tQAtvRHc8BBCU94rKeLakTXMykI+KMODdnv
         k+DJyNHspG/iGA1L/OMqInE8SxTfjPskAoFE8FL+lFELY2Yn9MjQrTL9/vs1EiJSmo/S
         5lh8Fcbqci1DzhIxuIG8yVLCuKiExo9L78Y428P5nHbejaYkPvrwUIaWZd4SsQj8MEbT
         qnUb9IQ/zaOJSY3xRz+11KXCe37NbqjRPD2uftoI8MA8EZue4ElNR+deDgjk454eyraB
         miVst1UHmHLFfzjxauA7Fe1ZAuWCMenDhpSk1VcERwGbJ2x1WQLTXRKCmohiIpkUscsD
         w46Q==
X-Forwarded-Encrypted: i=1; AL+hErFSos1x6e1paChf7FR625mude0epXYC8PkzVvmAocX9qAvAzMP1WS9Znl8DA34z2XfMDhha@lists.linux.dev
X-Gm-Message-State: AB4q+uF2XE4O+8Vb8OMMg6fAYFNCSwPgKbdBb38daUJ67AqSetePiMOs
	VSkTaXqdw0ooocdHrvQV9mVyTJ5MV8y3eDhRRt2eKLJy92kRoB1ChCdRq69X3hH2LWZqMZK9fy7
	RT6Pxix/HT2OFR69i3l/5MuMJqm3QpJzkU3fmKbQRqA==
X-Gm-Gg: AZFdTZcWsKgXBCioLHjN0yYut48ZNfTdNICoO+o/CNPQurWKHjy31Kr/TvX8iCY/Zr/
	KMniWCE/PNoJs7c+AB9CLwzH2Hm9TKEfy7tFqLfcJHaJyXQBapJpeN7lELYwdp/q3Mnpx/2PAL2
	fwDP1qK/MkWazSzx03xmqBbfIcn6IcV2QJDGA8UmZENfpBTL4+7fH4t5DcHx1HFrYewuIT8dCu5
	ui1y4BHEaFzBEyiqoUBew7QPusNmM7cNxvSZobo4UCqnlCX6+wkyD6rvFGEcyZvsgrKSqBp4a33
	dDz8C7UZADL7pfQt7XGBKmasjA2F58p5QG1KmPHlCxywJ9CYVvcAHorgkeYnWXPVxkNkUK4Df0/
	628WXIYalsnTgnVle6T4HAGqgnu3rxuCODFybCYvubV4FkcJvIkJf3XFOzA==
X-Received: by 2002:a17:907:7b8f:b0:c55:9f2c:c351 with SMTP id
 a640c23a62f3a-c56a378114bmr340471966b.34.1797586246112; Fri, 18 Dec 2026
 01:30:46 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218083232.251194-1-r772577952@gmail.com> <20261218083232.251194-3-r772577952@gmail.com>
 <sashiko-outbox-277031@kernel.org>
In-Reply-To: <sashiko-outbox-277031@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 17:30:09 +0800
X-Gm-Features: Aa3M54q8c6GMlwLBqRi23FFw1mDytM6FSjbLjn1lVSsek-ZeJ5yqPobSWc1uEP0
Message-ID: <CANypQFaNE1_L3GMe_GQPPWR2zjiSOwxeCZddJ3OMTUUNXvn1sw@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 16:46=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] gfs2: discarding mismatched I_NEW inode breaks stale NFS
>   lookup caching
> --
>
> commit 362d4cc4e7b5e0a9ece836d663de7d8f81e43ac9
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
>
> This commit checks for a no_formal_ino mismatch during DT_UNKNOWN
> instantiation in gfs2_inode_lookup() and discards the newly allocated
> inode via iget_failed() before unlock_new_inode().
>
> > diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> > index b8a06007e62e4..bfa30b1fa06a1 100644
> > --- a/fs/gfs2/inode.c
> > +++ b/fs/gfs2/inode.c
> > @@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block=
 *sb, unsigned int type,
> >                               glock_clear_object(gl, ip);
> >                               goto fail;
> >                       }
> > +                     if (no_formal_ino && ip->i_no_formal_ino &&
> > +                         no_formal_ino !=3D ip->i_no_formal_ino) {
> > +                             error =3D -ESTALE;
> > +                             glock_clear_object(gl, ip);
> > +                             goto fail;
> > +                     }
> >               } else {
> >                       ip->i_no_formal_ino =3D no_formal_ino;
> >                       inode->i_mode =3D DT2IF(type);
>
> [Severity: Medium]
> Does discarding the newly instantiated inode here cause repeated stale NF=
S
> lookups to thrash cluster glocks and remote page caches?
>
> When a stale file handle hits a block reused by a live inode (di_nlink > =
0)
> with a cold glock LVB, retaining the live inode on the VFS LRU lets
> subsequent lookups via gfs2_get_dentry() -> gfs2_lookup_by_inum() find it
> cached in iget5_locked() and return -ESTALE in memory with no glocks take=
n.
>
> Jumping to fail calls iget_failed() and drops the inode, while the LVB
> stays cold because gfs2_inode_remember_delete() only runs on unlinked
> eviction.  Each repeated stale RPC then re-runs the I_NEW path, taking th=
e
> inode glock in LM_ST_EXCLUSIVE, checking the rgrp, and reading the dinode=
.
>
> If another cluster node is actively using that live file, each repeated
> LM_ST_EXCLUSIVE acquisition forces it to demote its glock and run
> inode_go_inval(), truncating its page and metadata caches.
>

Hmm, looks like this patch cannot fix this issue definitively and may
also introduce new issue, maybe it should be dropped in v5.
