Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798804904;
	b=OeXShh8n2wH2oyeyMxfn157CYT1tSTBkbiIo0RcNTSVknlWFPUVIT7xPLMPA2gxIrbkB
	 Z2EQGVM0zWlN4vsJoM3+u3UxsW4utR108m7GgNOGwuFsHKfiN3a3456L7DyNpEM8T7pUF
	 KPt6FY1H+G9NvIn2mkJeNeZiBXxlsgGsnzr6kYd3aqd18dpZc3AIv8pDufGt3AFPZqv3K
	 3BJ6oj2hC0hnlBGTVldPRi6T6njwIAPy/0uq860mhypTAsoXqHdBKlXn9LNO3l0E39jzu
	 kNeIgW6Q47QdGsg0gi4OGuqSDGxEOyTMUSv8ur+hpxrWBOpuKHVsg6swL3a/IAPar6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798804904;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=CG95qRo0LcIr4k7H8QtEm0cFORfOAJAINrD3meHlvd4=;
	b=woebxHGqDso9Oq2gM1H+z4cnE+KpeaPT9aofYuYhHBh/KsZqVDhbTX2GgE9pYep9MjeB
	 iKQdMIS3UILuAPJKznrU3ktDILgkkx27eww7UnNSMFqYYucMfh12yEaXo7UjKEOUlXFpL
	 5oOBB8fr+C82CN9cICtGBRhCemkDz9XymB0qwkg52pVnGpIyLjvycxyESX4l+nHMnHsMo
	 JxxekThPw7uVKe1Af3JPUZgYIoNaFXYFHzUpkxht9BRdZpKvStQ2mYjxzmXzD1PmFAVjE
	 PLa/hq1j/fezJwrytLlDZdzo3i02zud2z/vEalrFQutSNbvygt//q1PXfc598paabCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NNUMD4Wh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE186606A31F
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 12:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE186606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NNUMD4Wh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798804902;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=CG95qRo0LcIr4k7H8QtEm0cFORfOAJAINrD3meHlvd4=;
	b=NNUMD4WhdzPRDF24p13k6jOvXitzLG5aCBsbBUPUCxsmM8IyYdyzY9r3xcgnK8Hc++E+D7
	iOdbydu1m31Svkf2lBy8xGQP4cIX/5sMxbDu094czUTypN1S1mo59+0FUC0vodC/Q3P7dg
	yXaRqFYHyvzorgA2KGaBlv8t15JG5ps=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-602-Q-ThG6T1O1q3f68Faawghg-1; Fri, 1 Jan 2027 12:01:40 +0000
X-MC-Unique: Q-ThG6T1O1q3f68Faawghg-1
X-Mimecast-MFC-AGG-ID: Q-ThG6T1O1q3f68Faawghg_1798804899
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c5eb6c3165so2263888e87.1
        for <gfs2@lists.linux.dev>; Fri, 01 Jan 2027 04:01:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798804899; x=1799409699;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CG95qRo0LcIr4k7H8QtEm0cFORfOAJAINrD3meHlvd4=;
        b=jKPKJQKsXHffm1pARKNYsYNQ5UUyezhrWHEI+6wOv/Q03OcQq+uXInTL8wXZZMYO8w
         kcDOWlblqdLWa1wdto98Pd2iqaClI4VOLqgyXJORFozTzsFhwRszEH6gvFP52EIdLQMI
         DmWpzeRwSWHMgxmbSVMMkGK07O7YPul6xLghbXkkMG1PB4KzaOHK1OdEADc4OQnRt34K
         m+Q9WzteFRkPr8IPm3br1GQSb4IvETDyorb8hyTHAVk0l0WslfCoUUeeNsQdOm9AUHJ8
         ceP6SPhhB2IT/muFQ0g68nfRaiZOBBMuOWQ2VrPSQCCl2kXwQ9zTOIM+TVu3X+fYt69j
         YQEw==
X-Gm-Message-State: AB4q+uElYUyWWrAv6BMEmMKXuUDx9zbn/R1WKC3C6JrmznmYDW5cyTid
	8X8/WIrwRBlO+SHMznFIIwVLr5KCdVhnrDbncrC6GXd7KcgmsdGHlA2E7ISuiolspOGtCr4Ib+K
	XV1EsNvzzdTnHYvfdM+TQowymNk+mMnVumexoechyNW19gPFQzQEcFJh993zB6eXa1SBiLfAArS
	8VFV5tvNwc9r1Gw2dj2h5uX9o7tYeTqA==
X-Gm-Gg: AZFdTZdUodknuhmER90+bS+jcKERlrXTn4vB5Hp+Z5SHNIRNWyl38bce1JvtOEFE4RP
	RL0QHI71Tm1hv1sCkpLZHQlNaNypwSPiQE6q2WIMluNfLVFJwmcfzPy4WrDlbvhe//y0b8jgRup
	s1sA1Nwgqw+u5tJOdWJzg51pjYbF2JgwGTCBmnT4SN/cjzf5lO4OmtGuemXt731d93enOhx1X+9
	UPuLi3hVx1Z0AeevvmsKPkfdqacbjBR3wq7V7a6rRPVxKIaYldazAU2ICzrXpOyAtUq7+oX4OLO
	wAbJhgGESGap1jOF
X-Received: by 2002:a05:6512:3d22:b0:5c3:9cdc:ede1 with SMTP id 2adb3069b0e04-5c5a3d0067amr7837234e87.25.1798804899168;
        Fri, 01 Jan 2027 04:01:39 -0800 (PST)
X-Received: by 2002:a05:6512:3d22:b0:5c3:9cdc:ede1 with SMTP id
 2adb3069b0e04-5c5a3d0067amr7837227e87.25.1798804898738; Fri, 01 Jan 2027
 04:01:38 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216155353.896476-1-sashal@kernel.org>
In-Reply-To: <20261216155353.896476-1-sashal@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 1 Jan 2027 13:00:00 +0100
X-Gm-Features: Aa3M54o2zz2HMUc9nnFoKjDJsCwftkrLxL4zk9MRM_vdc07dOUg37mnUX621xoU
Message-ID: <CAHc6FU5sHwVj9gEBcK3TtSv7pt_-vZbe+qyszvPxFZMnJJK_WQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Don't dump rgrp glocks while holding rd_rsspin
To: Sasha Levin <sashal@kernel.org>
Cc: gfs2@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: A7yQmu4IpC3xGLzaHy3s3Uu6Ahwz37xkUy2BxzDp9CU_1798804899
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 16:54, Sasha Levin <sashal@kernel.org> wrote:
> When one of the resource group accounting checks in
> gfs2_inplace_release() or gfs2_alloc_blocks() fails, the CPU spins
> forever on a spinlock before it can print the resource group part of
> the glock dump and reach BUG(). These checks only fire after some other
> gfs2 bug has already broken the reservation counters, so the resource
> group counters and reservations are missing from the log exactly when
> they are needed to find that bug.
>
> The checks run under rgd->rd_rsspin. GLOCK_BUG_ON() first calls
> gfs2_dump_glock(), which for a resource group glock calls
> gfs2_rgrp_go_dump() and then gfs2_rgrp_dump(). That function takes
> rgd->rd_rsspin of the same resource group, which this task already
> holds, so it spins forever.
>
> Evaluate each condition under the lock, and only run GLOCK_BUG_ON()
> once the lock is dropped. The counters are not decremented when a check
> fails. The rd_reserved and rd_free assertions in gfs2_alloc_blocks()
> are removed: the check just above already bails out on the same
> conditions, so they can never fire.
>
> Found with slockdep.
>
> Fixes: c98c2ca5eae9 ("gfs2: Switch some BUG_ON to GLOCK_BUG_ON for debug")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/gfs2/rgrp.c | 21 +++++++++++++--------
>  1 file changed, 13 insertions(+), 8 deletions(-)
>
> diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> index 3ac751eea0550..313d661398f0b 100644
> --- a/fs/gfs2/rgrp.c
> +++ b/fs/gfs2/rgrp.c
> @@ -2211,11 +2211,14 @@ void gfs2_inplace_release(struct gfs2_inode *ip)
>
>         if (rs->rs_reserved) {
>                 struct gfs2_rgrpd *rgd = rs->rs_rgd;
> +               bool underflow;
>
>                 spin_lock(&rgd->rd_rsspin);
> -               GLOCK_BUG_ON(rgd->rd_gl, rgd->rd_reserved < rs->rs_reserved);
> -               rgd->rd_reserved -= rs->rs_reserved;
> +               underflow = rgd->rd_reserved < rs->rs_reserved;
> +               if (!underflow)
> +                       rgd->rd_reserved -= rs->rs_reserved;
>                 spin_unlock(&rgd->rd_rsspin);
> +               GLOCK_BUG_ON(rgd->rd_gl, underflow);
>                 rs->rs_reserved = 0;
>         }
>         if (gfs2_holder_initialized(&ip->i_rgd_gh))
> @@ -2429,6 +2432,7 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
>         u64 block; /* block, within the file system scope */
>         u32 minext = 1;
>         int error = -ENOSPC;
> +       bool underflow;
>
>         BUG_ON(ip->i_res.rs_reserved < *nblocks);
>
> @@ -2473,13 +2477,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
>                 spin_unlock(&rbm.rgd->rd_rsspin);
>                 goto rgrp_error;
>         }
> -       GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_reserved < *nblocks);
> -       GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_free_clone < *nblocks);
> -       GLOCK_BUG_ON(rbm.rgd->rd_gl, rbm.rgd->rd_free < *nblocks);
> -       rbm.rgd->rd_reserved -= *nblocks;
> -       rbm.rgd->rd_free_clone -= *nblocks;
> -       rbm.rgd->rd_free -= *nblocks;
> +       underflow = rbm.rgd->rd_free_clone < *nblocks;
> +       if (!underflow) {
> +               rbm.rgd->rd_reserved -= *nblocks;
> +               rbm.rgd->rd_free_clone -= *nblocks;
> +               rbm.rgd->rd_free -= *nblocks;
> +       }
>         spin_unlock(&rbm.rgd->rd_rsspin);
> +       GLOCK_BUG_ON(rbm.rgd->rd_gl, underflow);
>         if (dinode) {
>                 u64 generation;
>
> --
> 2.53.0

Applied, thanks.
