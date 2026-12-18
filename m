Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797586238;
	b=YBYRsRkquA2mOnoy7Y2bX8d0a4pzLjpZYdB2e4htpIFDJ7uvUWKArXIDO8PdHgcn6S2z
	 m7q2g8HuRmGB7VfWhur5T2MXg7kjABY8ZsgBQSj0vJcKhMYMH+W04S8qGP9wLa6vuS/qv
	 ZkPGM3Ju2HR6DSXDZe1/4VwUDtn8lRpXzIBh2zReSJNMBrzTKlfqp407YlqKjj3tyVwJ/
	 os+tAxxU4FYAi+vRspMVL9Ie2TrbXZ90G8qFVgntRltKREid9qXtxgYDsZJmXm/Zhxyc9
	 QbAhTaizHuAk531HmS2Om7LJG80hKSIrGhK/8vC72TfDtVr+CxhAyoH/7CVsbMpycuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
	b=yCIoqoqOQD2RbysAz2umj+ZLz0k3vg0CVG/8JNQhSyvYz9LajfL5jZ9ijiIM3eYz+0IB
	 XnYK5VQ1odzBAFv24ljtHJfoUPithQ8tzq2BDMrK0m2X/9DKVAT2dzs79q56x/KHWC6zZ
	 DDNi6Le7j4Ui7aNOxG0HOZX5q6fyiBWaA8PWS2RpBvOqwmIhxr0gLtOLvLrtEFk98qa6T
	 1t9lgaPZoe4ji7tZsHjHViM+6bjHUkoKzZsAIUUTyYzUKYZHVpG7EFgUmSKn7wKcwRKfr
	 y2DCrLffJdHsL+KhrGqrlN9BcPkI4+begVHfZSmpiatlNfBfVeThkyGvSrLJSGzp77g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK+EoLKN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D51606A699
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 09:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D51606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LK+EoLKN
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c567956a12fso314085466b.2
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 01:30:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797586237; cv=none;
        d=google.com; s=arc-20260327;
        b=BLIp60I2MyOh4vYTg2Zr1i9uZ+Sl3Toz4D5Ouo9md8Cq9+ixAlTLGYJUCbtB/xGtBj
         SMn+KMRAKhUOP6Q4NMI3DkBBNk7QtB3aC7oAZidQnNXFerES0d8HVkQRQn/SbGwqw+ir
         1Wt6PAuyMBTGtQWDzvKScdz3khofvRMzZk8nAg2iHTSKJ8sxveJZVwOssU1RjSD1okNB
         NsF4NTbQiB800ZK7JSS1okuMW5ZhrdBrhSCfCdT41T0iu1PlmpcTtQIolqs3RI52j17r
         JKTLx4fheZ/kxl+rvWvnD2Xxcb9u9IedG8bN/fKDGVriMZ5s74nkgSL/3EZIi/Icy2Av
         jQKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        fh=TWUiILA4fpsVK2Gy9wS/Gbt7HTx4qUT8I7RsOEq6RLw=;
        b=lZ9whOli6PXW0ml5wNW74Ptbq/VjknP3K0Y9GlHqPoRVn9AyxPLJw8eZukBA9qkFFw
         aDKQ2LWbdND1Cmqp9le4QaCvWfVxbhLQNYsmL8+D9mCG8P401UEwS3LlL67rUt3HyAyq
         XC9/2ia/HdaB4z2EdSrBwBZZCyZcGa4pc3TlbK50BCtFvacSKusJKX0N1pV3n6kBTZZv
         ciwUncFkITK4zq7HlhOPjdgP8ZeX6yyrYJK/adsHvw+OBYMDTeJT6tefweuf/VLp4xXt
         7jXmf8ISlSyTdBuaCCYqov2jVWPLzMUw6fu4GmHxRAtzPo4yRT1b5uW1/YUSAMA6LO86
         i0+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797586237; x=1798191037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        b=LK+EoLKNJlXJAHZUlBRrE+VUolNw9HEVslg4ezAWYFI/YeU35WNaha2KkW03JIl+NM
         ZG53cN/Ryzkm/hm15EKX1KZ90G2rwZMzzpp3ZH2u5ZceDZ2MqI+Sc3Vmth6reqGceWsy
         bbVGOjcbNlwQKdweECCwMGIlCLRteQc0668sd21vVS9gqISQzwAQioMzJdLgKY3uIFUM
         86BZwCb2WIWsdmx3AyGFWC3DLZ6q0vhXNkMyjb9SLCFO20UGNk9f5mBC8xJDIHHlL/Gz
         l5cLqDyLPxaY2N54VxYSm1+xo0Mw37NUY0Ia74lowLNejCbLgI0SBcRo3CEpXRpbw885
         eiKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586237; x=1798191037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3urz6BvLKhs9Es2AWqscEVDDvnek9XyaxJ+VLyqXsJQ=;
        b=FN7x9q1KtnvPRPKXiX1fjY2L0q7Ookl2kO05BLNCSID64GeiTbZFX6CYBT5QRIIlwu
         zAVjUd5E/EFyir5pr5zTgXLrW1zU+wvv7K8PwE3vjWhC33mObHQlqYPCdZ65fseCENDK
         QtZTYK5HPBtysUM2a7QjiGqGgb+oOGDP+XfUUs0NPMJvbrO3P5+DSohNzUAeT2Y30ier
         VmZAAXTGe+MIjofc4YCK0Vdtr0SlNyj4gRWyAvrdG8QDZfO1KPAHN+n5sLiI+mdL41cL
         Cq2gxsuiAh88DGIvaBgmg5FE9kqTm/E0OXVpZMcSleFGbaL7RNsgqcS2dZLcg1UKcTq4
         9I5A==
X-Forwarded-Encrypted: i=1; AL+hErH0jjW/NuHvmjEI5/SxLQQdsqvs4Y8S03yH5o+HC9xdHbkDeOHc9Dy4mLe3Pm0XKQ562WwJ@lists.linux.dev
X-Gm-Message-State: AB4q+uFREoWHdu3vbqVxBJsSLodSBPtCHLPE4wNnDwz6/ZYFrx0UT+J1
	3ZyuZzhCSXFkrF6Lrrk98spblZQy7Hb01SKmeGXmB69jhAnv50L/lts8hjOXD89QRmiLLm559OF
	3+Lbj8vT93hOWQjkWmmRGPwr1hGxy5mFSTEUIYoLeGA==
X-Gm-Gg: AZFdTZcE4zhFd/jmu5gFzkuvKaXMP/4WhecfIESN5VTC3g6ZPGiSF/0OplhBEyW7KgI
	VwwG/qw4Lg09XXV0LNHxocxMCnIh7InVrEObayD7FAzbl9mqiz1xEgpLKcCt0XPOPULq+vYX8VM
	f60RCL4p/a9q4TBY0kRb9RCr2JWdUdgnSbEHoJT+cHamI5CW0yZCpaGnTmJbUT5pXnoeT7Ht72p
	WjRVN1aglm8G2kFe15N5N5pCJ88PjzaDb2WJC1oowlyoeZ9+c99q0/e/ist6/Q9xk4JC0YY0oU3
	8l0bGFucYKrR7YlIW/zJxLFumYPw0rO2Jovl28KEeoHlHh4ChO7sYuYJoTLhFJ61hiNu+dpIS9f
	lffdr6yNneHffeqahRHUjAc9GyN8WDs2jr6PP4/Rb6cp4wtaAe5sTVWYhmw==
X-Received: by 2002:a17:907:3e0b:b0:c55:7123:77e3 with SMTP id
 a640c23a62f3a-c56a35bcea6mr339281266b.22.1797586236452; Fri, 18 Dec 2026
 01:30:36 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218083232.251194-1-r772577952@gmail.com> <20261218083232.251194-2-r772577952@gmail.com>
 <sashiko-outbox-277025@kernel.org>
In-Reply-To: <sashiko-outbox-277025@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Fri, 18 Dec 2026 17:29:58 +0800
X-Gm-Features: Aa3M54qnnkfcOcKfWkeQHGxUhanJE4kdwUndd7vLL3IJB-7I8Rnefh2E6yD69Jo
Message-ID: <CANypQFYd+-NwXwVDGTVYhLJYTn=xxc7QhC5JR5+Efoyjs+XMKQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash collision
 in gfs2_create_inode
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 16:45=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
>   livelock
> --
>
> commit 1cf564744ec675f64e3808b30ba0dea662fc016c
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
>
> This commit checks the inode cache with find_inode_rcu() in
> gfs2_alloc_blocks() before allocating a dinode block, yields with
> cond_resched() on -EBUSY retries in gfs2_create_inode(), and defers
> canceling delete work and setting gl_no_formal_ino until
> insert_inode_locked4() succeeds.
>
> > diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> > index 75fb1a0c91425..b8a06007e62e4 100644
> > --- a/fs/gfs2/inode.c
> > +++ b/fs/gfs2/inode.c
>
> [ ... ]
>
> > @@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, s=
truct dentry *dentry,
> >       error =3D gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, C=
REATE, &io_gl);
> >       if (error)
> >               goto fail_dealloc_inode;
> > -     gfs2_cancel_delete_work(io_gl);
> > -     io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> >
> >  retry:
> >       error =3D insert_inode_locked4(inode, ip->i_no_addr, iget_test, &=
ip->i_no_addr);
> > -     if (error =3D=3D -EBUSY)
> > +     if (error =3D=3D -EBUSY) {
> > +             cond_resched();
> >               goto retry;
> > +     }
> >       if (error)
> >               goto fail_gunlock2;
> >
> > +     gfs2_cancel_delete_work(io_gl);
> > +     io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> > +
> >       error =3D gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_N=
OPID,
> >                                  &ip->i_iopen_gh);
> >       if (error)
> > diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> > index 3ac751eea0550..0aed7f614d0ba 100644
> > --- a/fs/gfs2/rgrp.c
> > +++ b/fs/gfs2/rgrp.c
>
> [ ... ]
>
> > @@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm=
 *rbm,
> >       }
> >  }
> >
> > +static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
> > +{
> > +     u64 no_addr =3D *(u64 *)data;
> > +     bool live;
> > +
> > +     if (GFS2_I(inode)->i_no_addr !=3D no_addr)
> > +             return 0;
> > +
> > +     spin_lock(&inode->i_lock);
> > +     live =3D !inode_unhashed(inode) &&
> > +            !(inode_state_read(inode) &
> > +              (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
> > +     spin_unlock(&inode->i_lock);
> > +     return live;
> > +}
> > +
> > +static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
> > +{
> > +     bool found;
> > +
> > +     rcu_read_lock();
> > +     found =3D find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
> > +                            &no_addr) !=3D NULL;
> > +     rcu_read_unlock();
> > +     return found;
> > +}
> > +
> >  /**
> >   * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a di=
node
> >   * @ip: the inode to allocate the block for
> > @@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64=
 *bn, unsigned int *nblocks,
> >               goto rgrp_error;
> >       }
> >
> > -     gfs2_alloc_extent(&rbm, dinode, nblocks);
> >       block =3D gfs2_rbm_to_block(&rbm);
> > +     if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
> > +             fs_warn(sdp, "dinode block %llu already in inode cache\n"=
,
> > +                     (unsigned long long)block);
> > +             goto rgrp_error;
> > +     }
> > +
> > +     gfs2_alloc_extent(&rbm, dinode, nblocks);
> >       rbm.rgd->rd_last_alloc =3D block - rbm.rgd->rd_data0;
> >       if (!dinode) {
> >               ip->i_goal =3D block + *nblocks - 1;
>
> [Severity: High]
> Can gfs2_create_inode() still livelock on -EBUSY despite the pre-allocati=
on
> gfs2_inode_in_cache() check?
>
> alloc_dinode() marks the block GFS2_BLKST_DINODE and drops the resource
> group glock in gfs2_inplace_release() before gfs2_create_inode() calls
> insert_inode_locked4().  On a corrupt image where an uncached dinode bloc=
k
> is marked free, a concurrent lookup can hash a live inode in that window:
>
> CPU0                                 CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>       gfs2_inode_in_cache() -> false
>       gfs2_alloc_extent()
>     gfs2_inplace_release()
>                                      gfs2_dir_search()
>                                        gfs2_inode_lookup()
>                                          unlock_new_inode()
>   insert_inode_locked4() -> -EBUSY
>   cond_resched(); goto retry;        <-- spins forever
>
> gfs2_inode_in_cache_test() also skips inodes with I_NEW set, so a lookup
> already in progress passes the check and then unlocks a live inode before
> insert_inode_locked4() runs.
>
> Even on a healthy NFS-exported filesystem, a stale filehandle lookup via
> gfs2_get_dentry() -> gfs2_lookup_by_inum() can race after alloc_dinode()
> sets GFS2_BLKST_DINODE and before init_dinode() overwrites the old dinode=
.
>
> Because the retry loop in gfs2_create_inode() remains unbounded, any live
> collision spins forever while holding inode_lock(dir) and the exclusive
> directory glock, hanging all operations on the parent directory; each ret=
ry
> also refreshes I_REFERENCED and cond_resched() hides soft-lockup warnings=
.
>
> Since inode_insert5() already waits on I_NEW and retries internally when =
a
> failing lookup unhashes the inode (and find_inode() waits on I_FREEING |
> I_WILL_FREE), handling a persistent -EBUSY directly in gfs2_create_inode(=
)
> without deallocating the colliding block would avoid the livelock.
>

As noted on v3, v2 tried inspecting and bounding -EBUSY retries inside
gfs2_create_inode() after alloc_dinode(), which may lead to
false-positive withdraws. I think keeping the current approach is
appropriate.
