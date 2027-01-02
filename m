Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887334;
	b=HYiQij+Aj7HnyzKwghHrzakq3TjYAZUDHcX6ZhuRCknNMrKn0zGVvkUqed+88cwwTf4a
	 oOadmSHx0PgEDlVXRNh0Uo2cJUu5YT5Eq3xbiJ1Kb7M2hIAVUcgc4tFOGmQD7VHEJCOP6
	 VCY9MVwi6aQnXMrNMpeWq0Ld2zgFlCP8pYNUB/MfQ2U3jcmQDXDuNtx78vMp8t2PkqLV9
	 cumUAuGGkS8uB3MhpT63TtWZeIAAMaFngTylR6dkwErEIAaWGmbT97p56wqlnA7Wt0xPn
	 kwv5oMEfNo3MAuDPWQDOcUHriMENzRGjY0jqwY9GKzBi7Hci3QjzLMUXGzPlEzGZYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887334;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
	b=X0+84kdDtigj1sdoDZ0WMYCvyN1ih05cor5V+coeIetK2m+rEk5a5XuBBZpGFeg8a1cS
	 rjUq0oSaR6dvo3xMft6CbU3YjaBuf9fhFmaRbnszwQQKm/Ec90EASzG1HUOq3E3stjHRx
	 bL8aHHqEIJlVvCoq9PYDcJUbQ15OnzBqL7llRv3/lJkokqyJIrgU0v/JmgSEhG+fEv1rX
	 M15l9a3uMdBYc4DR+3ERuaILcFItoXiwaV9JNWEJBsPMZLxF90SGEoSVaBQ9px3vEXxgu
	 DIK+Iu2/aWC9LHwE9rIfqNbUPIpuM17cx+wgvohzVtOncWnl6RlC1/4vnBMINyvXncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALYUUx69;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40F7606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C40F7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ALYUUx69
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
	b=ALYUUx69Xjx7OAa+nzQVltAUMTXDhReW1ErUbyuvzYnVCMXgARsV1tU3N6SU7Stm9j1vbt
	ZhGvjUMfYpdgbNPz+W0TOT8u2FOaKoT6BDha2l0Bhvn8AErT7E1/7xBx1lYwXTYNwtLJRz
	hUIs4J7VIDAMc/uVapb4rlQOhO04Kzo=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-iBFQhmgGPAahTR8GOHTD-A-1; Sat, 2 Jan 2027 10:55:27 +0000
X-MC-Unique: iBFQhmgGPAahTR8GOHTD-A-1
X-Mimecast-MFC-AGG-ID: iBFQhmgGPAahTR8GOHTD-A_1798887326
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c3a3eeb9daso3219838e87.0
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:55:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887325; x=1799492125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2AiIFcCjNQQJdWz8XaPUTA8mg6ra7m1sKPr2DekEGg=;
        b=FwiKkn81bdgHbPX/n1HyQ5spxt9Fj/Gns0X1n+dgRgDoZElKwkHTwoOwiE84s3ewHJ
         QLYU5A9laNaheMvN4rxmBIATiXOUFZJO3m9jkKSVIOLUPRu+/ErTKb7lzkFhz9r2CW1n
         StR28rQ6oMM1IKN58+fKLVuldrqB0FVlGynrTQgTq/rF9biTGGsJPeAihc+An3uenrRa
         l8AIWUXVish3g3EhGs/6Lw/yxOMHejTEBCUA/eXUfhfvLerT2iiO8UeHW/db/Q8SDgMI
         xyejTqt7F3GfiyBIEN9ZtSfJ6YSeXV0pwSR12qmVzoeEGLlYytumlWVT5LrTP6NskJ8l
         u/Jw==
X-Gm-Message-State: AB4q+uF1IgARzB1vGM+BLBIrq8HQ+djIywgt8O4VwD9nj0GBrrhszHvJ
	ZYvxEQjJYqpfV42rfNR/jy55sn6z3wRo07jznrQX0FTOJHvoUV+/gY0LSgMcujGUfL+AEf6jFUc
	ZPXgKFvZZk5WlNB0hfWsliCjnYdSFq03V6x+N2jmMPRBDE5FQlj/4pSdBnAoA22syXY5ZJbSuKO
	4RoJGoyZ7TVS+OBFlyN+pvAu8P8PDl0MjMXZ3q7w==
X-Gm-Gg: AZFdTZfcLoFzEhqp3l5lf9DSJKbdxWGU1Yn8sp5dCuyTFtoSiPdVJs0YlICu0eS3U6+
	c5aKvImauoCYJ23UE7wu8x3jGxhv29GNAIYh4YTXB7DoM9NAX4uZxtvTD71WhTdXgSVte5c3/zv
	uI5UXjKtzLx638XmP1WQMDdzlhJMwV8wMrBco5gbTb7GjPFH0hA9EZWlLbpViKhRJVfAAPbazJG
	7Jjii+bc5rWzOwFAB1R/9ZUBiDRE18MJB0pLqQ5rI0wUDn1sSpEOzW/ZtH+oclmEtLPLRjw5uaC
	EaMrF+sJPgKlWvXP
X-Received: by 2002:a05:6512:110a:b0:5bf:d063:61a with SMTP id 2adb3069b0e04-5c5a4013650mr9408322e87.59.1798887325668;
        Sat, 02 Jan 2027 02:55:25 -0800 (PST)
X-Received: by 2002:a05:6512:110a:b0:5bf:d063:61a with SMTP id
 2adb3069b0e04-5c5a4013650mr9408318e87.59.1798887325264; Sat, 02 Jan 2027
 02:55:25 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn>
 <sashiko-outbox-280949@kernel.org> <179790806011.1290947.11915082894303818708@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.11915082894303818708@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:13 +0100
X-Gm-Features: Aa3M54q6PxtsohGQsb7bl323-wH8NwNE0tdisPj53iNuW4lrVq_42ScguMSdyEQ
Message-ID: <CAHc6FU5ac+_S3j4WzKg=tvA9J6FqYYbPq=x18EbA=4a-xYKaMQ@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: use clear_and_wake_up_bit() in gfs2_clear_glop_pending()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UqwVXkRqvSguTmyk9df6MvAZoT-pvCU0P5BuHVFFwbs_1798887326
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:57, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
> gfs2_clear_glop_pending() calls clear_bit_unlock() followed immediately
> by wake_up_bit() without a full memory barrier between clearing
> GIF_GLOP_PENDING and checking the waitqueue. On weakly ordered
> architectures, the waitqueue_active() load inside wake_up_bit() can
> reorder before the bit clear and cause a missed wakeup.
>
> Use clear_and_wake_up_bit() instead of open-coding the barrier and
> wake_up_bit() sequence.
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 4fd1a5795214 ("gfs2: Get rid of flush_delayed_work in gfs2_evict_inode")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Use clear_and_wake_up_bit() instead of smp_mb__after_atomic().
> - Add Fixes tag and use full author name Yang Wang.
>
> diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
> index 2597e1cf2..d2f680eb1 100644
> --- a/fs/gfs2/glops.c
> +++ b/fs/gfs2/glops.c
> @@ -273,8 +273,7 @@ static void gfs2_clear_glop_pending(struct gfs2_inode *ip)
>         if (!ip)
>                 return;
>
> -       clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
> -       wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
> +       clear_and_wake_up_bit(GIF_GLOP_PENDING, &ip->i_flags);
>  }
>
>  /**
>

Applied, thanks.


Andreas
