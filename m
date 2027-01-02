Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889589;
	b=TBwLcG6b42jP7K59VwpH0VBIqoOeh1rQ4Kk9i6QETkgmd+1lwnO0YksKCP9CzNoZF43M
	 P0t+ZjzRsznJhgDYbKxtLGtvwbssKOrcmhvqhCmXqv4aIl35YgnVqDhbUfCLT5SYYcC03
	 vjxQwBNC5Zx6EqOohwTH5O4KzwdqrJQHsNIY4tYzwMWSktcKz0IOwbEZggBL3tiSkJL50
	 axtdN73nWxDhWh5H36DLTZzEUFEmvnR7XOpLxEDmtsJHM3qf/283AXSR1sQfnJwZwTAKm
	 qMVb5fn13PczlL1F3UddomB7HKNKcM9XQBfCI6yd8QPlcVYIIIWdid+m/ficP2olRHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889589;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=qBOJ42qJBcOIdLMeDcfBXEBXl88LhZld9myo9WBPqkplr3IYmLBpKGERVY0nxUrqGPT/
	 7znKk8oo0+jThkz/YWsch2okqHLNQAHQ2MILGIkUKjJiMemkyjq1WjPeQYhCoTDouDegi
	 NL+Q997WReuGtKxcmvW96MEZ9Mohd+xM77x5+oL5IXswDwYpDJRFnzQqTjfRqlJ2kg7B2
	 BTjtL+ZlY+peLg9HqVBLl1iOs+cvjsJM/u6f5Vaxgioabx4RoIQSiBtKCy5pqCtGyQp8r
	 MVK8SXORINana0Euq9INREJMjUhixXszSyKqOcGfgx9HzJ3VEsnSmKoy2WBJY5CSZog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=StcVEMRN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D18606A31F
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 11:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=StcVEMRN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798889587;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=StcVEMRN22xBLjcaeyPLUYWFdPslm7vkz0yPpLEBJe6xjVWCGiMu530XZJHBohgv5uOuwd
	0+tykBB2iSlwv6UkEpowWJoIgsul3hSr9i1GId9/hKN8fLIj2MJ0W98q7YSCiTMPFy89rF
	ve+lmx3kXRKX839NSn9DE2/KGUaCCqw=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-127-JtUTmdmXNvmp5TRyp_djVQ-1; Sat, 2 Jan 2027 11:33:06 +0000
X-MC-Unique: JtUTmdmXNvmp5TRyp_djVQ-1
X-Mimecast-MFC-AGG-ID: JtUTmdmXNvmp5TRyp_djVQ_1798889585
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c585381dc4so2817108e87.3
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 03:33:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889584; x=1799494384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        b=cB5ENaUiAMiEUUSX4E1ohnGTAofStVjIHJOlNmXKzRF/DqqwlSXmk/s8TcGZPLikb+
         Xvsts2VsDfnYWXOSWblp627JCMjrIrpe1Zdd9XEn2Igbly3O4TtTL/uEzyyRR+dVvlxU
         0/P9bKomUydJzLSV2EXZoKQIY1GMQy6GICF5lPnePov39n6AtuLiQaaMl/RicoN3rkl+
         JQOuv1hVQF2FgdN2voMqS3IZVXV255Qt47M3cL/Nz3mTVRnaFhDXCIPS2w5Bm7QQfy7Z
         7Mj2X7nlfO83QZ9IfDS1jVpW/lHBdSHGidWvBacCZbtt/KjbPCrdziqvd0V3bURdkr/W
         pzeg==
X-Gm-Message-State: AB4q+uE7HcUo5YgMbZYJMinoB8aN+NvwE9SGa1IjlF6uvqhRij5ZtQDC
	JfQSXkgZYUbJ7SLYdGvssospO1v7PBVBmT5vZx7HOgRAHtNQcumvg0RKZt9sudQtK1IaP6xlndE
	xXs5ZBInLrbkDY3uRRrPnCc2rhuhnmsmTfvSQy187UDf/qIg6S+uQoGiUk8j/sQEAT1YLZhg545
	LVhofMoIhaH7TrbmqKQ4z6nOiovyXu82D9I5MRGA==
X-Gm-Gg: AZFdTZeabn81p5DLWcSnPRjYT7J4u40YskxlPBPw0ytltcjR9m4qXXjaf64coLvxGsn
	bWy5G4aaAt3Y+0vsfuwKg+Gs3SXiz3wrC2vIlGYMSHHBT0k96T4uBG8xqMwWADe3BznjFXLwgCV
	2SgBt09TlkC3/8SQTXD/YbF/fViSZ8YN9ZjlRT6Hhz8Hc90QQWvTsNUywfgZfcxs6f9IYocVVWV
	TRZUHeTdsxc0mS2rT9TRKlCPyPZxSDQl+AZAmcRxzTN4dZPfTEvBHbnhY3d2kPM/8JPxn3OY4TF
	jp/fMiJZGPqZV/z1
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id 2adb3069b0e04-5c7801d90dfmr883057e87.1.1798889584387;
        Sat, 02 Jan 2027 03:33:04 -0800 (PST)
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id
 2adb3069b0e04-5c7801d90dfmr883050e87.1.1798889583990; Sat, 02 Jan 2027
 03:33:03 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230142205.647388-1-xyangxi5@gmail.com>
In-Reply-To: <20261230142205.647388-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 12:32:52 +0100
X-Gm-Features: Aa3M54r2jC01vKR2EjV2pDF7IgkJVIeO74RjPK3lkRSrh65o4pf2nNU9M3q9V5o
Message-ID: <CAHc6FU7s81NLpQLjGdPX-evkyjkithQxzHo4Sc9FG4gvKccxjg@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix invalid private_data access in glockfd
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rvAJnKykDIHaibH-m9zTmOtUZbE5ePs8cV7Bnx0yaks_1798889585
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 15:22, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
> including O_PATH files, FIFOs, and device nodes. For those files,
> file->private_data is NULL or does not point to a struct gfs2_file,
> which can cause an oops in gfs2_glockfd_seq_show_flock():
>
>   BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>   Read of size 8 at addr 0000000000000098 by task repro/73
>   Call Trace:
>    <TASK>
>    dump_stack_lvl+0x66/0xa0
>    kasan_report+0xe4/0x120
>    gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>    seq_read_iter+0x29d/0x790
>    seq_read+0x20a/0x280
>    full_proxy_read+0x9e/0xd0
>    vfs_read+0x141/0x570
>    ksys_read+0xd2/0x170
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>
> Check file->f_op before accessing file->private_data in
> gfs2_glockfd_seq_show_flock().
>
> Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index d22a088..eb44110 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
>                                         struct gfs2_glockfd_iter *i)
>  {
> -       struct gfs2_file *fp = i->file->private_data;
> -       struct gfs2_holder *fl_gh = &fp->f_fl_gh;
> +       struct gfs2_file *fp;
> +       struct gfs2_holder *fl_gh;
>         struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
>
> +       if (i->file->f_op != &gfs2_file_fops &&
> +           i->file->f_op != &gfs2_dir_fops)
> +               return;
> +
> +       fp = i->file->private_data;
> +       fl_gh = &fp->f_fl_gh;
> +
>         if (!READ_ONCE(fl_gh->gh_gl))
>                 return;
>
> --
> 2.34.1
>

Applied, thanks.

Andreas
