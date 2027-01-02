Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887337;
	b=n3FCfUaKeUunetqJBNNRYfx8J6f5zTgwt1r4nNqomGaM4CssJ02F2oN/As1e/3Sn/bGH
	 gzPQde3xIgdSdqATfOFPZOrvd3qiCvauuhjDcSz3pU2KCIlJOjhW3abnJSdKTq77GIrUo
	 4DdZJacilcb639xZbml4qTRycF2mYBT/JiR5jmYhqDSRcwl8D4fv4tFM2KNAKEujG/1qf
	 rCYQ8s/a65xpDKRksvWbErFe3HDsSDUC2/eEwQR/90Se2bk0ga0j4JouJWO7AbvC5/tEI
	 mQS/I2bfv0vB/vgLYx07hcZIM2DXguKyEZpq67at8MqmqIF/DdgraF71ibvybBbtHoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887337;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
	b=IKG0B2lgyL78ur4aaQ03AI7EpfgzZstjZKdxmnucQgYucWtVn7xFmSqS1dsiCKkkFo2V
	 rBEpp6tY0Q3qZjGigvMT/QLkskkDdwrQkbWOdTzZZSzKn2wvD/XBNqU6ZWomK7OOKgDHn
	 o8whDW7MNi4dixbonRInFdiK3RuyVBSS/CBPKsyXDcjgT0srXxbywTDQgw+96ZmBW5GNw
	 gGWDUtaC7wsv9qi4DrtUahqoT2AToiK7XDAuRkpk5c0+B+0xv3jmaoHavhKBVmquz8nsl
	 CS+zdSr7IhGx/DiHm4t7YlARYYDr8ZoTyH7n+KMcPy4PFobPyFsE5/eCkFwhc45dhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cto8NxYU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8D2606A689
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8D2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cto8NxYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
	b=cto8NxYU36HimmBj2f1/dTssTRuE6uCaHKhg6U1AF7bkQ46imsmfuhq4pYh2Ua73bObzLK
	hGeNFE/qejghTzZptYRnY7dWvl/umUJDojCow8cnVoPIpPajfvhz9RtnHNP6xvssMDsmbk
	oplnzmCbfAWEA1XPm7Gc8MkVWCpSKbc=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-116-0liB-Y_xPHmLvnB1gdWg6w-1; Sat, 2 Jan 2027 10:55:34 +0000
X-MC-Unique: 0liB-Y_xPHmLvnB1gdWg6w-1
X-Mimecast-MFC-AGG-ID: 0liB-Y_xPHmLvnB1gdWg6w_1798887333
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c157b6cb9fso3229488e87.0
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:55:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887333; x=1799492133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
        b=ycvLjOUP/qw2WaugGXpC9KHAu2yWKsJb0ef3EeEogEhCQWjwP+wo47GX7IyoanWUov
         IKn1m83BE6jhDwKdcvP1QvKaCv9QtC6BucKzCTqjohzvZ+i1kI34BoM6k0zA8DuDXVj+
         6oavLnk3Ac1zVSGAD1bBBF5AdzbujwGottg3q2+tRSsQ/Bks8BnEJCWQ/+TAahc2rf2o
         tgvjScFLIzw2nMDzVC8F/asc3fRpo/pD0Xt0mvTeo8d1qLzixQ56gVWAQ56AgAvf9rI2
         hDBXspQeA81dVquRN0MnjdZhR26xY4U1UK1jiHIy7JiDoVfxeX71VgjHUza1rVQ86LND
         YuBA==
X-Gm-Message-State: AB4q+uHdv8tky2EFZR33IGESnCSqKdoT5DH5Zv0s4ELIFkT6/vf54Dpx
	0kEuGqFr2jcD9YhmZVPIFhkO1QPiIZ+uMJ/ePlc5QV1G+5X9yFVRNRL89Km7ePQwyAlWpL6rjfP
	uvQd72jUHaBQYUsh3ZKgm8itF+usRvzAAteRtUqmO92qTtd6CMHG6iC1FSLwb3wNeHjPL4Cc3mF
	rbGD9TKRra8lFGPDushZgzHv9Je8Pfspkua8wvPw==
X-Gm-Gg: AZFdTZdQNnGQi755aPU4D2gaA/Kra8Ad8XteqNR654zhfkJdtPjv3I8lkhT0DuNDBI7
	SNoCd4H4fKPnovjk74LjldOS5359A0Zj+dZCoHdT32JUqSfpXGx4rHRHxh4rqpNUrQShmicuDZR
	s6DcBdDg4tlamqwWesYd+iZC4l/9EgMRBj2b8/kBe5Hc5LW7gTiP82qEkjREkgjhrqMDllhrL7z
	PLeNe41ENbLzRXHp6P8AlBPe6fo86aPCnvPuOIsdZfPO5o5rXaoqG+U7qfOk6tNV8SQ/xfHqHRr
	HHFTSbKkNYnQQE3O
X-Received: by 2002:a05:6512:1103:b0:5c5:823a:eced with SMTP id 2adb3069b0e04-5c5a3cff79amr7207269e87.33.1798887332807;
        Sat, 02 Jan 2027 02:55:32 -0800 (PST)
X-Received: by 2002:a05:6512:1103:b0:5c5:823a:eced with SMTP id
 2adb3069b0e04-5c5a3cff79amr7207262e87.33.1798887332408; Sat, 02 Jan 2027
 02:55:32 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn> <179790806012.1290947.7595839390089923469@otcaix.iscas.ac.cn>
In-Reply-To: <179790806012.1290947.7595839390089923469@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:19 +0100
X-Gm-Features: Aa3M54qG000CaN_LUdP-zn1jpB94XfpyGeOnmWrehIBW_vtHNDy9Jbhzb19gOko
Message-ID: <CAHc6FU7HotR+PXBKWBbQTt6LqEauqYHvz91PNFjzOcT8F8Qyyw@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: add smp_mb__after_atomic() in gfs2_log_release()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: HQK0gjCOrj1SK7YuNTzW26uatfqwngRqpHcfuCIY84E_1798887333
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:58, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
>
> gfs2_log_release() increments sdp->sd_log_blks_free via atomic_add() and
> then inspects sd_log_blks_needed. Because atomic_add() does not return a
> value, it carries no full memory barrier on weakly ordered
> architectures, allowing the subsequent check to reorder before the
> increment.
>
> Add smp_mb__after_atomic() immediately after atomic_add() in
> gfs2_log_release().
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 5ae8fff8d031 ("gfs2: Clean up gfs2_log_reserve")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Add Fixes tag and rewrite changelog in 72-column plain text.
> - Use full author name Yang Wang.
>
> diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
> index b55daf1e6..25f033498 100644
> --- a/fs/gfs2/log.c
> +++ b/fs/gfs2/log.c
> @@ -466,6 +466,8 @@ void gfs2_log_release_revokes(struct gfs2_sbd *sdp, unsigned int revokes)
>  void gfs2_log_release(struct gfs2_sbd *sdp, unsigned int blks)
>  {
>         atomic_add(blks, &sdp->sd_log_blks_free);
> +       /* Publish free space before checking sd_log_blks_needed. */
> +       smp_mb__after_atomic();
>         trace_gfs2_log_blocks(sdp, blks);
>         gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
>                         atomic_read(&sdp->sd_log_blks_free) <=
>

Applied, thanks.


Andreas
