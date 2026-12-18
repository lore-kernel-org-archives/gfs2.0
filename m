Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614796;
	b=4J7Ev2ONihSIQ6BJgMPySm+yGTDpulbPYYBAoAWFRX0yqIiWRIuBf4uLDYeor+NRwe+7
	 DXwgvmdSbziFsmNo1XPDm+hFdBl6Z21lbCMytetpdWNcKhTLjJ9aeT5fOhxo8rS6JsIef
	 PmZXD5o3C5xd75Apa6aZLtcEndSPRUsEV7e1IgxO2JG5Qujtk6G4W35mNr7xW28UGncbm
	 08f7qqUswS2Cvah6tzK8DaDaSWELJCF4qyO9+G2n6HVkevfRQIC+tpIGMEbPSoftRuGHq
	 YMYVGix7z6vlaLKeThW2ugOf5gH3Ovch3xyUsGSQX/YQ/uG3zj1nyvlWxWQNmpVRNHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
	b=TERT0aqWDdQ8hgjQD+CL1KoMMpKGev+m7t2QrA5YqaP7i1tBAPug4ukLhFY7/RYBLs04
	 Ib6XU0jNWrIzP3cyJs0nuPwlwqIwqHpcO6uqkXXTKrd7ZaEGcjvR7VJZ41WbS5Pe0Zuz3
	 IoRGad5LOd1stprIUJl3uXJkNnz9hNsv59fcT2LDT8iJU0MqUT3gv/iRsckB5AR+nWvGM
	 kAzTrdFlMGib9GKNI1eMzW+qn3OKIDRdH3cTh5se9VbTtz0gfo9MbuM3/TaNUsF2kKELM
	 lc9SFZBsXDqgf7W9/iOi9JRE3CcAk1DssyFOIFNpj8HQUBlnOuHFCsT3NGmJdKB1oMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3eXNGa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAF7606A32E
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 17:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAF7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3eXNGa1
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so361608866b.3
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 09:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614794; cv=none;
        d=google.com; s=arc-20260327;
        b=pblYntWUTc+fx3Mz7dfmh1Pkzr4vLGsX+JsS4qdmS2//M7Lf1A7rUVVTOn7t42Gw22
         2Goa9gcOi+V9ufZm5fE1BbaIQyHtMI3mpYx668rwXZge0GTurdPx+1BOZ34cOJTjUQhH
         zSH7u/BFaYWOVj7zTHuoot7hMzWnqPu/HS5Imt8wi6JlzNmmf6/akIEPuZxclmGOqOX+
         eFDQyrJF7BKTIyPYvydVqXCKf2G3ZPvWR9Yqq1NpT1pgyWarKM5SmWt+thjHdV8eFOxr
         tQA0+3FDc9Qp66fXdYcoiqnVNbG8fK4wsKuXLCRbtX+dwLLCcDU0Qi5TOVgXq01VCw5L
         AxYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        fh=qxQxgQdAUS6rHXV2yBFp38sMczdyiD6lLdrV9Aylisk=;
        b=hr8H905/CnxQUlbPSFHLyo5dHY+L4WWa1n7fDOsffCxT+O2MQG3wMGK9v3/woBwC42
         S2XFfivAhBn7PO1udwxgCFoWZT1T9XGz/RAIJBJiZzGp4YU7L69U3Qij5UXRL0A8A7uE
         3AD410ZwUomHUWf8fMT9nS0NhABOMwDsfB85fOdMadGET+GzvrtH77Ndjz3rQtUzSky1
         Ko6URzSdqZumMGmVcITRzraiXwMGby+IHiVNr4FKcgklshJKOvN/nT0OjyKdyUVQ2BHe
         HEHWDIyRLp0+YEQPnTZVxvDeIZUzkEVKLd0KtIwwmPJt6LCdSoCLeWk9ZUDDyg9cwJdU
         Shdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614794; x=1798219594; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        b=s3eXNGa19aoFNTM5hnA3CLIfxcN3jwevIrBJCa/hRxZ1JxqBteJSR/JFc2dpzV7Cec
         25GDCAIi2MOgsiwIzWeYYIG622x3lg9848Cf6P9QwqOmgeRz/XHPadfnbsUf0lRrq1As
         JnO6uTwjGGxENyq3PJxrKmNobdCNqj1jFEy+WsisudyOS6ww6Z0Ej05OzbvWtD78QGWp
         WiILAoE5g6NjT0/nvWvCVV4ZQM6MakYLKMu3De7MvUNE0GiOs0ZcDFLJv0gIuiQBDajx
         cVJ+8tdMEAKnVvevSMmdSuF5VsWk15vYp/BBws6ggz7/tjA4EyKRrq0VKlyBI9FGEgOj
         CPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614794; x=1798219594;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9emMk3KjsE9OzU8MJm+f6WAbJQqcIk7tWV4lTE5eYQ=;
        b=YhUaFbdeIjQEiBe+IFXMS+EdtZDNeyXwId92W4kuIx59tOSgIr7z+R/uo6L83hH4lu
         ZkjeXtRispIDNxxN1BO/WuZMuerKOK/U5z7KQFERvhXBOHO19T3H6kztDAXz+GZ3Vmyc
         7e9RmiwR4vgpPjMJuCJ308AnK372I3SKAS8Yw2uS411YU0/R1B0i1mxjQetG1sR/dRyp
         /OtZxI/Sk+ADl+xzppA+rxiryGOmkbugLsHAldJb0no7Nw7kKxdCw9EwZTg7YRdjm5Qu
         wfsO3HjwojYKmPEcc7BZlEr2GrJMsuSWJ3IQn4rq5BHpw6EWOJ8ESrxqwHMKYqFKqXQi
         ytkQ==
X-Forwarded-Encrypted: i=1; AL+hErF8uAAIJuHNuPA41YHBt86+4+QHl2TzOKj+784Wzrboipm3+lw+9KRo/sZlixNQ6K1mt4SQ@lists.linux.dev
X-Gm-Message-State: AB4q+uFLMmsg5pdpBWEHEdENrHnyzKBMhqG0NUaLGL3yai+VjyITw8Hh
	CG9eC9leHAnZ2lQ0TB+2VHuUys3CuKN4Dpm5V2wUkDCrH+tQOLB2hD6DMjJ5l98jI9MQa4AV8di
	juQThXJ3Vb6iAsaB8J1K0khspQtdGwnU2lRJ2gd3LQirJ
X-Gm-Gg: AZFdTZdo+JfThav2sEYSKP9MVZTc1IZNapazqFTDOYr1bqOlawkgXG5snZZ9St7ysWT
	t5PKZcXUCswQptoYgQjlgc8si1qyDJb88iDBj2bfPwObpKSQIUiQ+OEaGdxx1dQ3aZYyRo1v+SE
	0SKa2/Nc8Pxu+B7ADTR8Hm5dh3IGgk1NMIFrX361DFzPwoOALa5Yb0XssQrPni1x2lcOHsItIDe
	kfS9evLf/FxXR4AU78x4lS8l14luSjaxCtnFiwAgjON1+o8Oxe1CKNz/LnJiTcasdlkAFX/MP8c
	8xWk0nu2r7vU1aHHombmvjDWGKUiEwt4nEItJ7zGf7BfuvBA+iobU/1B5VSQ2X6zvHtycKfENP5
	Sjs2Fp1hfmbFpZsYT1FYoWvlTSE9K+vXX72GvcOmJcPalCmtzZFWJYjhyEQU0
X-Received: by 2002:a17:906:c14c:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c56a32708admr441992766b.7.1797614793611; Fri, 18 Dec 2026
 09:26:33 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218142648.396382-1-r772577952@gmail.com> <sashiko-outbox-277950@kernel.org>
In-Reply-To: <sashiko-outbox-277950@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 19 Dec 2026 01:25:57 +0800
X-Gm-Features: Aa3M54qYJIxDTptTGiUwVO5PXCjHumxEwqzxpxzO31ue56u9XNwZT8L6UbLA66Y
Message-ID: <CANypQFYDqM-4++0Z8m66u_ux6vaqzQVANYErsGn_GLNKmkv0ZA@mail.gmail.com>
Subject: Re: [PATCH v5] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
To: sashiko-reviews@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8818=E6=97=A5=E5=91=
=A8=E4=BA=94 22:40=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
>   livelock
> - [Low] gfs2: data race on i_no_addr in gfs2_inode_in_cache_test()
> --
>
> commit f0d7c52e3d88a1cf4c0e776e0ee06e2e85b5cb0b
> Author: Jiaming Zhang <r772577952@gmail.com>
>
> gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
>
> This commit adds a lockless inode cache check in gfs2_alloc_blocks() befo=
re
> allocating a dinode block, failing via rgrp_error on a live collision.  I=
t
> also defers gfs2_cancel_delete_work() and gl_no_formal_ino setup until af=
ter
> insert_inode_locked4() succeeds, and adds cond_resched() on -EBUSY retrie=
s.
>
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
>
> [Severity: Low]
> Can the unlocked read of GFS2_I(inode)->i_no_addr race with
> gfs2_create_inode() clearing ip->i_no_addr on error?
>
> find_inode_rcu() walks the hash bucket under rcu_read_lock() without taki=
ng
> inode->i_lock.  On error after insert_inode_locked4(), gfs2_create_inode(=
)
> frees the dinode block and clears ip->i_no_addr without inode->i_lock bef=
ore
> iget_failed() unhashes the inode:
>
> CPU0                           CPU1
> gfs2_create_inode()
>   insert_inode_locked4()
>   ... -> fail_dealloc_inode:
>   gfs2_dinode_dealloc(ip)
>                                gfs2_alloc_blocks()
>                                  find_inode_rcu()
>   ip->i_no_addr =3D 0;               gfs2_inode_in_cache_test()
>                                      GFS2_I(inode)->i_no_addr  <-- data r=
ace
>   iget_failed(inode)
>
> This triggers a KCSAN data race (and a possible torn 64-bit load on 32-bi=
t),
> violating find_inode_rcu()'s requirement to take inode->i_lock and check
> i_state first.  Moving the i_no_addr check after the i_state check under
> inode->i_lock avoids the race, as i_no_addr is immutable once live.
>

Checking i_no_addr before locking matches the existing logic of
iget_test(). I think the current approach is appropriate.

> [ ... ]
>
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
>
> [Severity: High]
> Does this pre-allocation check still leave gfs2_create_inode() vulnerable=
 to
> an infinite -EBUSY livelock?
>
> After gfs2_alloc_extent() marks the block GFS2_BLKST_DINODE, alloc_dinode=
()
> drops the resource group glock before gfs2_create_inode() inserts the ino=
de
> or initializes the dinode.  Even on a healthy NFS-exported filesystem, a
> concurrent filehandle lookup can unlock a live inode in that window:
>
> CPU0                              CPU1
> gfs2_create_inode()
>   alloc_dinode()
>     gfs2_alloc_blocks()
>       gfs2_inode_in_cache() -> 0
>       gfs2_alloc_extent()
>     gfs2_inplace_release()
>                                   gfs2_get_dentry()
>                                     gfs2_lookup_by_inum()
>                                       gfs2_inode_lookup()
>                                         unlock_new_inode()
>   insert_inode_locked4()
>     -> -EBUSY  <-- spins forever
>
> Once the block is marked GFS2_BLKST_DINODE and the LVB has been cleared b=
y
> glock eviction or remount, gfs2_get_dentry() passes gfs2_check_blk_type()=
,
> reads the unzeroed old dinode, and calls unlock_new_inode() before checki=
ng
> no_formal_ino, leaving the inode live on the LRU even on -ESTALE.
>
> On a corrupt bitmap, gfs2_inode_in_cache_test() also skips I_NEW and
> I_CREATING inodes, so an already-hashed concurrent gfs2_inode_lookup() fr=
om
> gfs2_dir_search() passes the check and unlocks a live inode before
> insert_inode_locked4() runs.
>
> gfs2_create_inode() then loops forever on -EBUSY while holding
> inode_lock(dir) and the exclusive directory glock, hanging the parent
> directory and blocking unmount.  cond_resched() hides soft-lockup warning=
s,
> and repeated iput() keeps I_REFERENCED set so the LRU cannot reclaim it.
>
> Since inode_insert5() already waits on I_NEW and retries after
> iget_failed(), gfs2_create_inode() needs to handle a persistent live -EBU=
SY
> collision directly rather than retrying indefinitely.
>

As noted on v3/v4, eliminating the window between alloc_dinode() and
insert_inode_locked4() is out of scope here.
