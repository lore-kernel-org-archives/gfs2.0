Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797582385;
	b=jIReXRXY1eU0x40uO7STX56KqhI45W7YQ9KrUJZS9fe0p2IoKTUXWubZFcrKR7hLArlh
	 xa/xq/DI/J7JSYspeog2XC3/qhZA/5GgN3tahxvNlXpurds2VdKefoentb1On1ZH8YOco
	 DtzugQrMopuJEbuSJrbGizmh+X1H8ej64gCpGVowC2ukUXX9Z18Yy5MJeymnbq7F7UqTm
	 2LWO6NaZEi1ZVmyKfAK+fI96AUefDuaZn47PnxvaBbREF8uwag4eXr5JhCyPxlQmKnQhr
	 Pn7hq/mHQuVb0KzUeJFtN81yjZCtNaErqzY19IP0s8ngECsAPSxJNGGYwARPuxIJYhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
	b=KS5pM06Yo9lKccTIxunxMELesvaZmk23nY34Ohll0bCSSatDYfyxtWHcFvcL1sOjxDbn
	 neI/IOAH1QQ887xdEK9E7jREWaEXZU9W7pVVxTB++rC+QrNMdb6IWYcyRqLI+5RerscT7
	 guLs44as8nm7baXWtr1TKLE4kJt8HXVY2HM+5izGwxDrfO0E1Z6mDAXVaaxcTE8zGAXI4
	 JLxPBj2Eq0571Jk4PT035BE1PCoYc7u6X1oZI0KMUGgJMrvEcIsW/+HlRAbT46usA5wJj
	 8kkgMhD3GR6qu5gb4b82gjfKdLC+xdTRy9p1xTX+qo7hBnn8aqBlTPBfz6kUwZ+7NfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBF9Gwlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76B6606A32F
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBF9Gwlj
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c58be7b3f61so24448166b.2
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 00:26:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797582383; cv=none;
        d=google.com; s=arc-20260327;
        b=Ax9CmmrU24jpKZMdKICMO9jwEIk9umkYbqY0c/nV+x6AkD79yA9LVUo8CGzugmUUhT
         lH7GCzsDWaihA0mS3C4gGpw9giRr4a8GFquk09Q+s+px4a9xAzApugOsEgjUC2p7s3bW
         x567K6XWfJl36rToKZ/CrW7zrdnzsT33TWaL1oSUfKcXtGMG+8zSNV6a6QjGEdbyLYMh
         k3DaZh1TecuBmJ2iH41qiDhf//J6FcboJ6E2ILo6Ki+SSCJyqMXGP/sqaDO2MIzDPW7C
         XKSU+KyvU2bAft44LVU8zOcJb2CRtJ3fZ2PkL29ZWfOpYdi+/gtdcuOYTJLCC+vJT57V
         IuSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        fh=uV87GjMtpwnT/rWvboyhQtHit875LI3rg3gi+1LXHY4=;
        b=Fc+yJbOLfjgRTQxC00W9VdccDJIBxM7ZAEib4VqYAe9w6x8nCvmENqcR8TWr8NVuBX
         gJsgJUuhZQyLP7Omjmcev9r8zFn2Pg4IeHikgpqZBZygYrhfeTn/dMS33aFHOZv/y5d4
         2elrEABJb7RR56zSai2wwqL2NYxvzkt67lmDssQjPTVM0J7pJ9fOqFdWHmFp52GqwHUe
         jg3zDiD71AvRre0uv7dTihTfQQdUixPPSUqxEwYQ1TeRYLi9u6Li8OtWzI9xJVmV4JXV
         OKrv02qVskfk42u1oasNlDAzAmZNOhVWOF0RFkuaUWRUeg3egdSRNV492+zwFK4Sdf1O
         sPbg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582383; x=1798187183; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        b=uBF9GwljDg7w7HePSApHqsVc1OG5n2oj/CkaYNR5Ygwk0ih76qcVP/U2mtnM+4YeJO
         FC5frTGi6AfiIEYoRF+Az7OQxWHrHbYUsKLhcNCPUQB2+KpKLHmxsRE6KiQ8Qh3uG/9h
         ZmwB+5QuH8yHqosCH4lEaBZGV3Av4sgv6OSeS1tGBVF7FYVQR7K4bMqC/MqKJ4snIMH9
         zmBirqmRlOUMk1Rv16RJwBS+JOs3cKtSOwQ9ha+/u0vdQBj9EMB/u926wdkNcV/X4BGR
         yaZVLR9EY018xbWymJJxZs7yCMVkz1oBo2YANLeLG0gj1pwMLYDxiOP3ds76uidxQX1w
         9gtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582383; x=1798187183;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zt+lfvMOhJ4dvU+uOtk0oqADQB0fjP7/fdxSVX6Y9o=;
        b=M5WcFGFkAt60jbKqz4kSno2l1uJcJyIO/0wXhJKdU3Orq2+BWGsdUqh198MyD3B00U
         Y2PbvZYp9SvZuQQWpU+8tUbcWY8UqZX7Um3UIpgvBgT+LaR7IAL690iAgRoLD6IFv3IA
         YUxlBTdC8klQwSE/g9D8x8hfv71+H+UYBXV1Mxj2nEoprsA3DUq13Sk/phK6YUWuVp14
         C4NIEzWpQyJ1wQMwWTgF5WmjeRM7q1vmnFSbHKfGBhicsztMqGe/zNsXb4fRjx5KPuoC
         6PBiIkKZy2jYRTNbmUkywwIZ6p67KSUoZWdJJlcZXHfVPSuuhZBmVoLsX7geH0Krxw0f
         vYHQ==
X-Forwarded-Encrypted: i=1; AL+hErGo93F+g3XfU1CNG6gPDBhpik1vJaIt5372wxHJ+jF+rmGI3rRzhR17FniUKuTxjNd9moqo@lists.linux.dev
X-Gm-Message-State: AB4q+uHOQKYE0Pc43DhvN5megX++MAQjfGvrDIWvjt1myaCY3Wit9b6o
	/eqFWLDZ8nwV1nEtdX5c1bT2OZebQeUHTHUloXz9eBZV7kiJMMXQVqoda208iON+1MPCDlOUxsc
	F4BJcK5bO06oim4umZrovWwjylLfHvcs=
X-Gm-Gg: AZFdTZdxTcvNpb3TdK9kQX4INUDOCo9CiXId8iPqNPdqWKTzT0j7pXlcfEOFTXlh5O/
	mWJadMQF9ZxRgNOa9SQ6L5lyR47qAqn/ypuwfQb2MxT4eWBRkmaEiy7mqVCqcGnndvsTM+5fA7J
	NJfDY8oHwaj5G1z8mVscLBFRzxfHRymXVPdIP+wLyC76uH+qYMu1o7xdU/6qzicyoXgHESgEopQ
	6uh9akNj2andKwzfx6E2wHj4YQBTcwcZtyWx1n9Koi+i73WwnNRDnPIU8eDTc3VjBhWBJ28ZWy+
	HNYC0y7zqsQW2hah8RbO7gZgjr+1gLwCX/f6lpcj3pIl1jLN+p1uHb+LQkGGxkirXXEzTvumoDN
	GfbjWVd21GcpjVcKecXYGL+aN2XDgyJ6hpS+5Um7H192zsuaOE11H4eoUnw==
X-Received: by 2002:a17:907:9447:b0:c55:8953:a755 with SMTP id
 a640c23a62f3a-c56a376939dmr342135366b.44.1797582382635; Fri, 18 Dec 2026
 00:26:22 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218054520.84792-1-r772577952@gmail.com> <20261218054520.84792-3-r772577952@gmail.com>
 <sashiko-outbox-276798@kernel.org>
In-Reply-To: <sashiko-outbox-276798@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 16:25:45 +0800
X-Gm-Features: Aa3M54r13nA3efQGprMA_RAkSBhYogtPlz-dKWwyualnbE1tJ3ZFzkoXI1Ed900
Message-ID: <CANypQFbuC0Q3RekEhMef0hHrh9z=i-YRcPUOsVQST=91yTp7YA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 13:59=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] gfs2: gfs2_inode_lookup() check leaves alloc_dinode() race
>   window open
> --
>
> commit 86b330557cdbeead56237f22c8ad33e618e11185
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
>
> This commit checks for a no_formal_ino mismatch inside the DT_UNKNOWN
> instantiation path of gfs2_inode_lookup() before calling unlock_new_inode=
().
> On mismatch, it clears the glock object and unwinds through iget_failed()=
 so
> the inode is unhashed.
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
> [Severity: High]
> Does checking no_formal_ino after gfs2_instantiate() close the race with
> alloc_dinode() when a stale lookup carries the same generation as the
> on-disk dinode?
>
> In gfs2_create_inode(), alloc_dinode() marks the newly allocated block as
> GFS2_BLKST_DINODE and drops rgd->rd_gl before insert_inode_locked4() and
> init_dinode().  When the glock LVB is cold, gfs2_inode_already_deleted()
> returns false and a stale NFS handle for the old inode F_old can race in:
>
> CPU0                              CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>     gfs2_inplace_release()
>                                   gfs2_get_dentry()
>                                     ...
>                                       gfs2_inode_lookup(..., F_old, ...)
>                                         gfs2_check_blk_type(...)
>                                         gfs2_instantiate(&i_gh)
>                                         unlock_new_inode(inode)
>   insert_inode_locked4()  <-- -EBUSY loop forever
>
> Because the on-disk dinode still holds F_old with di_nlink !=3D 0, the ne=
w
> no_formal_ino !=3D ip->i_no_formal_ino check is bypassed.  The resurrecte=
d
> stale inode stays cached and traps gfs2_create_inode() in the same infini=
te
> -EBUSY retry loop while holding the parent directory's i_rwsem and glock.
>
> If alloc_dinode() allocates a block without a valid GFS2_METATYPE_DI head=
er,
> gfs2_instantiate() calls gfs2_metatype_check() and withdraws the filesyst=
em
> via gfs2_withdraw() before the new check runs.
>
> Even on a generation mismatch, gfs2_instantiate() runs inode_go_held()
> under the exclusive glock, which can call gfs2_truncatei_resume() on stal=
e
> metadata pointers if GFS2_DIF_TRUNC_IN_PROG is set.
>
> Closing this race requires synchronizing the window in gfs2_create_inode(=
)
> and alloc_dinode() rather than relying on a post-instantiate check in
> gfs2_inode_lookup().
>

Checking no_formal_ino before unlock_new_inode() only avoids caching
and retaining a newly instantiated I_NEW inode when its generation
does not match. It does not close the broader preexisting window
between alloc_dinode() dropping rgd->rd_gl and init_dinode()
initializing the block. However, I think the latter is out of the
scope for this patch.
