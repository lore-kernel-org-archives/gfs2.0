Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887549;
	b=sse4T1gsrmJiqXxAWQUK86+AaHCTUgvlI0Oj0Jj9cZBmnOg0hEcF/diW5YF2WtITAywg
	 FLAOj8nxxJxro3Tj/PhoZ3aB6lbjAnLx1ixQCfjtE4wrhBYyzffFkzstdsygKKpiHy/TV
	 Yk8uBJ3W4TKpiDGRTAH2fmaCWaubqI3BzQeqji3xLWeWnt7o/PMy9kt5PLI9puh+dNXor
	 RALTLIhl/2hnwNWY7vwWYHetbG98I46DjpC/+Br4gR3dDxljwpX46SNI8I1pwyVrfelER
	 2xczLnUIaoiWTd+U4mBs+L9aSiNAdpkTqQO2u82dSZCQfucqVx8s4TWikhQFLEjQPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887549;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=m0Nw7BZKq/wvL31/fJgjWvLUXvC/6Pf0qU5FTbbh2Nu+7l39yi2rKmuYIkJzk5T+5gRM
	 du4sAM6N/x4d/Boq3BSjKfQL3y4AgS+68UqCQzaX4KhZRg9wMNXk0lwFsDiUnkQVL+J/U
	 mZqZdGWvswPrumPephQoIPEQlgNjh2xMxOtZpBLWalwJe4XVQxNcNb4eZOX7Ewbkr56qY
	 uKe/LdCcCNbe49PKdBLK8da1JxeBnjDdewHgSWjLCX2fJgM3Qe3mumMDX+vlU/01odCEk
	 +hQv41BHsbjoY8gbFzaw7axTs/ycjKGpvDE+iUEbWV1rgRUQFR3fNqS9/wwUEoEWMEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0D2606A684
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0D2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887547;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=haV41ou2nBqGensgJuHyh6NAnO12W9BhX9ANkpLt9GSwoolYAn7uddcPJBSyyIgBIo7KUY
	iYExjwfG/F78/TQsT69yjLnWMs34tbUJEWQUpHSsWv91dwPavgGvtgMJFfbRDdiRiyigZ1
	M37wKaoiqCdGRF996Tw1Gioxww2nblU=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-529-vMocmNapPFihAMOy36MgWw-1; Sat, 2 Jan 2027 10:59:05 +0000
X-MC-Unique: vMocmNapPFihAMOy36MgWw-1
X-Mimecast-MFC-AGG-ID: vMocmNapPFihAMOy36MgWw_1798887544
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c5d68c7ee1so329515e87.0
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:59:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887544; x=1799492344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        b=OeX99Rby4uZXz6RnG6Dom50iKXx5J7hE9kbNmX2I5qX7cGiYjuR6Muqu44/svU1v3u
         qDMelp4FkD5azzU/NtKEfX4rDaKKPJTEKVSDDWTQQfNHx0A+Q88zvy42/Kk36Os9Cvsw
         LxhGkUFwAvKNnr6IBBsEHDftb7Dqd7AbcofCj4u2azPZAFp6zM5+SVAF2qQLNGlleb1E
         i2sNgf55XBxHiHpCB0wey540pQUMf43pmfP69d/INS0vKbIOj4d8uCMVDplN3oEiMFaw
         GEI6ZXR3/y0vcpZvFw7TquREGn3iGDWSapKlgy2l6V9ZMKCBSXt1ALaLOgpfTB8UB/Ln
         VTSA==
X-Gm-Message-State: AB4q+uG7cx6uRdsrr0vLRcKt4s88SNNnX2HT/Ozmg5hOtvpuQnbeR/3W
	YgimfW5lfwv3z9K4UjGojMcsIraY3NDharGpB6bOVrjjd+XVRCJXKEmZ95qqLd1unZMb9qaGndq
	p9GqnchepTaQ0bJEcbYt/5bcIpglN0sgQe961tKTZxFh/0EnobGPMjLu19IMEL9cgjR9/adkKm1
	0a/Nai3EmVmfv6Ra/K3OMBIttGPfugWw==
X-Gm-Gg: AZFdTZdovC2cIy7yyZju8d+XtdpzpvPe+zDzPrnHiM5ZHhdkxFHjDlWRB/y+a0g0aoH
	BMDS8EYQF3Ge+0m2JdCJ3BtnKojzBFoqIUgtPxQP2XEvkEz15Y+JnQWQ352eB1ZqsQPRSVMeMVr
	qIcJpUfKhDtlviFsPg1Ww0WnN9bfWhHGzXtJYoi1n1QiwZzR7Xkt9+ZZInnp6Gg99D4Vy3ZDnUa
	GQBncL466Om7qor8FVgWamE99MG8eY/IOd0AEpEZ/D/x0QiG16c4aoS/IdupVcUFXJBr9wGLrPi
	c34C8lsY4VQZAk2u
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id 2adb3069b0e04-5c5a3ae5d0emr7851846e87.6.1798887544130;
        Sat, 02 Jan 2027 02:59:04 -0800 (PST)
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id
 2adb3069b0e04-5c5a3ae5d0emr7851843e87.6.1798887543743; Sat, 02 Jan 2027
 02:59:03 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230075606.274038-1-xyangxi5@gmail.com>
In-Reply-To: <20261230075606.274038-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:58:52 +0100
X-Gm-Features: Aa3M54ptVsS3ypZ64RlZo6bwfW-shS9VaE3UrO-dpouqCpTDV3pGH-E2x_pqhRA
Message-ID: <CAHc6FU7Cij8mbzC2aUbT7Ub9-oSXSf+sVFXL-p42JvcS8HZ-tQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix double put in the glockfd iterator
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: B803Q6ERCerEz_-ncCozrnx_vvosOQpm-UpQL2IyfdA_1798887544
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 08:56, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> seq_read_iter() can stop filling its buffer with the glockfd iterator
> already pointing at the next file. gfs2_glockfd_seq_stop() drops the
> file and task references but leaves both pointers in the iterator.
>
> On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
> nonzero position. seq_read_iter() still calls ->stop(), dropping
> the same references a second time. This can lead to a use-after-free.
>
> Clear i->file and i->task after dropping their references.
>
> Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index 21b71fe286b7..44bd37c5be8c 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  {
>         struct gfs2_glockfd_iter *i = seq->private;
>
> -       if (i->file)
> +       if (i->file) {
>                 fput(i->file);
> -       if (i->task)
> +               i->file = NULL;
> +       }
> +       if (i->task) {
>                 put_task_struct(i->task);
> +               i->task = NULL;
> +       }
>  }
>
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
> --
> 2.34.1
>

Applied, thanks.

Andreas
