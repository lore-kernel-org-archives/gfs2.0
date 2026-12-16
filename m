Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408886;
	b=qU6H4irIo078Jw+sagpY8+1G2q403CeBSILEG2Db7U1S0hAcROrfDx4g235VedHiLEiW
	 jBMEzz+SVJZAKuchIe46NONMAY0QiucW5lNyDyKG+HwF2cYHeMGhbyjELGledRh6VNDX0
	 /D5HGC4WNtj5BPTmUZel0Tj2j4W0lgHt3SKB9d9PwxQGetku0D43ioIVxAongkuBYydlH
	 +xZKuU9cmtRJBAVgps9hE8yvZsLGvwRolpzNW3C4vKqF6rGrHupVlJlGUVgXdWzdm4I7V
	 Z/mWElgsd6pCcaxAzmojTNUrzNg64Iwgn8l/YdMo2sENI3fauPgirE6APfRCtaoaMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408886;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
	b=J8B7DQYcn30j5h7/DgqLkGYTNaEiF4DWWRsdQFoKI3UJYkaq5ncRKnMcLhTcsAB+Te/X
	 wzX0gW4H1MP4H/sxKu578Z3wmYWiX50Fi31LcHp6Dudforo3iHeE2Ng/QlZV5HIKborca
	 FZgXy8afXr+PrzMYAS4gnKHhoCLaZ1REmveN4IDri5U2DzhD/8CmTr3fSOe41qzb7J8wv
	 5imzCzsWwzn6HjWtMjBfiYS0ucWBD0VTT+N3O4G14sVllqdXngre8dzfc5tfQPj00jDQH
	 F+Tus38nfUgK8KCfG9GH+ajoSoKQSvJipKkTAwmFgiGfLjDi6lUn5LWwONdGRIEcmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=igEsqtAT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFB4606A320
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=igEsqtAT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
	b=igEsqtATtPQDOdZMPHu+QBczXkbENjvSn+EivI1nj64cF3XVDXxgmYUwIikr9eYbjy7via
	269Grkvc7hN9Sw7bUkPapEGcod/j5uM7e8IicMyuBHUAW9UdhNVO4MaZYpv1sDzWF3Ce3V
	bZ4UpYHITWjnUAzirQy7YMTY2cTUrK0=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-BinQbdXWOyy8EgRy-JhpXQ-1; Wed, 16 Dec 2026 08:14:42 +0000
X-MC-Unique: BinQbdXWOyy8EgRy-JhpXQ-1
X-Mimecast-MFC-AGG-ID: BinQbdXWOyy8EgRy-JhpXQ_1797408882
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6804f3f6628so2880530d50.2
        for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 00:14:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408882; x=1798013682;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wko1LQtr5R8muusAs2Qp2JrBbaeWkmBV8lg2bL3+t38=;
        b=h4MWSeIqtFfKFKnNHJbyxDzo6MUNu4fAsjiLosh1bhMZcgjDGfw8jC/tmyZIxJAH8W
         XBl6ZiDKHpVoA8/S6QX3jhOUQKMTDAxR5xAPRRoz9DoH3e/imFpmndnnHcFpCmpJf7ue
         D4xpYMd2T9NiWYdZH8sdwXHwjV/dhogDqGtNVtL6MAavphKI6k46VP5OhfnlJs2xYuZH
         oyXPhVrTcmJOoWZ1cFKFL816ch0xFacxxyrjug36DUgwlxnXYTUfYQkxR82AY/l9oFGZ
         nCTm0fyvcFkZILCdogDvqVlldN3DvIORN+Yu1NMz4SCHifQDG4SF7ufM+2RctdzIH61p
         cbEw==
X-Forwarded-Encrypted: i=1; AL+hErH2AsABQNG0kC+Kah/5PtZpX0JZAvb/rmfZX7y/AVdJbjzevHQYP8uTOwZYnjZwD4okr7Jw@lists.linux.dev
X-Gm-Message-State: AB4q+uGIE3o+DvGJk71O0rRm+KlchCidI71UnK+qtkTQAxlBsX16tybw
	BdMMOWIDos9D/mvfam1fPx1vix3s96gdDoVdUu8xZW6FqNaiEXMM5KFhlotnsm+WWsrSM7Lmz+f
	U5IxLuYeZqv+/tdbYqBdEz3Ly6mVQ5D79tCnxW+bfZ0KIqe48RSAbwxMNJ08w5cF1GK3pYiJW9p
	0QY7rZLlxeb4bNQlZlPfYSl9WLx4cM9H+IUkNRHQ==
X-Gm-Gg: AZFdTZdpOIdSKBtXvguueGeLu6+31UHzokLSOCsT33hUQn94veaBD8eyeqyZCAXVZ4V
	RmYRrgXIyvnw16LroYwFoNNAIgmn4vI8MD2mgHonSVbxwPbq0W282dXxALS8l/ieVQr90R8mPGc
	y6vZ2v/UY1ExC8emYmJ40cKT1FYno3erZZ65R53Pa3A3oySf0M/Ak3/3szyn/IGNVxLfBjMK1O4
	TQcXXDSxGJswI9OSdtPbNCb7neO3b9MEB54jzUAGtUS4aKx7BUKV1MwcGaXFOmeJjIUkDTJEbtX
	Bvsxa4I6NoAWVjVM
X-Received: by 2002:a05:690e:16a1:b0:67e:5ae:4d03 with SMTP id 956f58d0204a3-680a5a411eamr494367d50.41.1797408882133;
        Wed, 16 Dec 2026 00:14:42 -0800 (PST)
X-Received: by 2002:a05:690e:16a1:b0:67e:5ae:4d03 with SMTP id
 956f58d0204a3-680a5a411eamr494359d50.41.1797408881672; Wed, 16 Dec 2026
 00:14:41 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216043629.1484-1-cod2643377464@163.com>
In-Reply-To: <20261216043629.1484-1-cod2643377464@163.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 16 Dec 2026 09:14:00 +0100
X-Gm-Features: Aa3M54pcttuaNXVu-xh5c-U3h2yzKPcgwD6R7hQiUW0wNNh66sd1Ovn3jhAifkQ
Message-ID: <CAHc6FU5ssX8cK0O=ac8XK=hO_JWpJpa+=my=rcYocHLKqbJn7A@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire()
To: Yi Lu <cod2643377464@163.com>
Cc: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu <cnacwu@whu.edu.cn>, 
	Ruichao Liang <ruichao.liang@ntu.edu.sg>, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OnwkTj74KxvTsB8wzJb4aRtHnEmBSZLH7VV9GrAL9bM_1797408882
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 05:41, Yi Lu <cod2643377464@163.com> wrote:
> From: Yi Lu <amatri@whu.edu.cn>
>
> fast_to_acquire() is an unlocked first-pass heuristic in
> gfs2_inplace_reserve() that checks whether a resource group glock is
> cached and uncontended before acquiring it via gfs2_glock_nq_init().
>
> While list_empty(&gl->gl_holders) and test_bit() already use marked
> accesses, gl->gl_state is a 2-bit bitfield protected by
> gl->gl_lockref.lock and cannot be wrapped in READ_ONCE(). Reading it
> without gl_lockref.lock while another CPU updates the glock state word
> triggers a KCSAN data-race report.
>
> Wrap the unlocked gl->gl_state check in data_race(), as an occasional
> stale heuristic read only causes the first pass to skip or try the
> resource group before gfs2_glock_nq_init() serializes properly.
>
> Fixes: 0e27c18c30f6 ("GFS2: Set of distributed preferences for rgrps")
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---
>  fs/gfs2/rgrp.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> index 3ac751e..a9db0de 100644
> --- a/fs/gfs2/rgrp.c
> +++ b/fs/gfs2/rgrp.c
> @@ -2023,7 +2023,9 @@ static inline int fast_to_acquire(struct gfs2_rgrpd *rgd)
>  {
>         struct gfs2_glock *gl = rgd->rd_gl;
>
> -       if (gl->gl_state != LM_ST_UNLOCKED && list_empty(&gl->gl_holders) &&
> +       /* Lockless heuristic; gfs2_glock_nq_init() serializes acquisition. */
> +       if (data_race(gl->gl_state != LM_ST_UNLOCKED) &&
> +           list_empty(&gl->gl_holders) &&
>             !test_bit(GLF_DEMOTE_IN_PROGRESS, &gl->gl_flags) &&
>             !test_bit(GLF_DEMOTE, &gl->gl_flags))
>                 return 1;
> --
> 2.55.0.windows.2

Applied to for-next.

Thanks,
Andreas
