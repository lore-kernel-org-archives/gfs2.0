Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212793;
	b=aFTDyhPECg2nyny7dzX4sOEqvQM7tw3k7KvsQg4ey6PFRP0qOT4caV1K7GS0LYXyYYYq
	 6Jn21zsLw7HkI+rHhiDtM+j+q5460mPLOR8TPzCXlvoOd37uVAVm7CIpZYvUhCPgMPdmj
	 GacwXIVm+H4f1/IeYakuX/FXmUTSpqfj/ep6R8SAvweWnGfuU17M6W+1nftNAmUPFNGNi
	 Ba11JcWctZvnnV8gymR44qDr+E0nN7770K4XpykoMrBg4h+bq6ZOw9BP5hP8J3AYWchhm
	 5dlWNh9VqDRQMg66JXpxLePl3mV8SSCIXZfw4lM4r+otz35QJVJaQc3Cg+nmWSmjGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212793;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
	b=3yTJheCAmmffdCxaZPwoKKiKID12EpHCyy+EbSc0487JWYInoS/xpg6bMFSqy2OyrQvN
	 3tKzpC1DvqxC2DofTs11LFQ+2sdQ3+Mf+1gsX8N+yjTnvoIWBRP5KF2ZoLNBSIS8fxVy1
	 d2GPz5FhcO9GAHdOuhrSJSVnrgRkSDxGvLP4qzSciuJyEjmfSSXI6cwAxUaQoZQDakLue
	 USYI7aeWcaYnLnxFxoK9/T//QffusJoQiQwvSA4h/jXFamS8pG2mybNhNmYQM1wM1E61+
	 9cKckTsQoYZgZcg/WWA/4VSZ4hk87vA8qSZoVXN0bHwN22nY60JlEikBZdDBRip56Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCQFpndL;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915F0606A31A
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCQFpndL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796212791;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
	b=GCQFpndLpQI8A0SOyfZbxyNQFvPYEyNoDCJD8MpAYKOp/R7c5H7lW/ojoBDAis0AnQE+3Z
	miUghopA1Uikwqk8x+ciTfTePLVFw7Vh5t0z2wFxHV1MizTsrjbkXbUDlD9AoHwfevtLQq
	3cHIuZ8nXHEW526T634P8S+jLLVXNVU=
X-MC-Rep: binary re single
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-674-XF4PlkzxNPmnXCZDv0tbzQ-1; Wed, 2 Dec 2026 11:59:49 +0000
X-MC-Unique: XF4PlkzxNPmnXCZDv0tbzQ-1
X-Mimecast-MFC-AGG-ID: XF4PlkzxNPmnXCZDv0tbzQ_1796212789
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4d1e90b9eso115460667b3.3
        for <gfs2@lists.linux.dev>; Wed, 02 Dec 2026 03:59:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212789; x=1796817589;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iTxsSMqh/U/cT9k5Rbl/juHjvSlp7xEziLUeh617afU=;
        b=DBNu9vs8DycD3JAfURI657QvPeMpqadYi0idm5Wc64tfenJ3JcebX0C2/XAWNlzZqS
         b5RIG7KY79SpfrYi6RQMtaUFWBH1qGt3OwetbLR58daTFUKos5ytoS4tqwXR/jdKVrAa
         p4wFJNagop2a0McZHubr+HVNvZGasGZZ+yqnGSSayignhwoPScn43wv8IjphKzo+6IZy
         AKFaq2e4ZalmDYHyhBX9oXfUemdelpgwnY3gbRTbRajDK3qruTQgGogVMQw9P3eJdHo6
         Hd7kNWgFHA33WMDW0lp+rhRr3Pdvw3CcD+WGWtXIuutlaBbcjExXcL+PbaA0pLbJhRny
         sYAQ==
X-Forwarded-Encrypted: i=1; AL+hErFPd+DNPv9YFYsR8NxFDewbAo6hP0+Xi+VLiPhH80XNBsMT0GQHC5cxTwNlSlm0nqJVvD3h@lists.linux.dev
X-Gm-Message-State: APuU4Z+xW+lWLa9ABqC4zVF7MbS/sn3MtewCOCtLk3S7cxkB0FPjq39g
	/Ox7gYqMFewOFd2eWM41M1ydzblXkdWxpUOLI/LoMW+tRF8fw+cz5ftGiukB4dQgQDH+wy6AtsE
	/UGlfS7BQKpcnY2AmRGkqhPdyaQnDl2pC6DadnMKYcrx+Xc8ucSQ2WQvsW3f5HGncpYYcFAmgEX
	VquI+2KjA8mKQpv6Vz2a+6HFY3Q3z9eA==
X-Gm-Gg: AZFdTZc1NtsMzKXm5XecWlB8hJLmlS+BwLlXcDVk2cREasUgZfEwrgKYEqDWRgwdqQK
	EfzI8ONLW/20C1RcPZLF0EuiA/G9KBe7JxC3P8WVv740KRDcDVepaaa/aLj+f3jGhdRn1gj0dn5
	N9xsXrceFWrRgci482CF2R5YpxpqSSXAiRH6C0q0OrRvvsET/GZwcZHyZ6CCFTRAaVZKGhjXyEp
	KlLFy/gtMGpVmRRL2+XjGPU3bM8VSdJJARongLo+wa9WA==
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr192666807b3.13.1796212789023;
        Wed, 02 Dec 2026 03:59:49 -0800 (PST)
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id
 00721157ae682-8b52044088dmr192666747b3.13.1796212788661; Wed, 02 Dec 2026
 03:59:48 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202003917.75965-1-evanfengff@gmail.com>
In-Reply-To: <20261202003917.75965-1-evanfengff@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 2 Dec 2026 12:59:37 +0100
X-Gm-Features: Aa3M54pYCPyC35xYGfkmUTvWVE9xM9VEwiIT8DolDjjN-Ei30MM6KHdDvZMCJ50
Message-ID: <CAHc6FU5_t4RuBkZkBgtSyVhk1iE+QNP0bxYZNM3hbZdy4T1e3A@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix the inverted barrier mount option
To: Yifan Feng <evanfengff@gmail.com>
Cc: Andrew Price <anprice@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JrkUICohzxK6Rg8FlP3SlvICVNEF5106aYLeu2KhdTk_1796212789
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hello,

On Wed, 2 Dec 2026 at 01:39, Yifan Feng <evanfengff@gmail.com> wrote:
> For an option that can be negated, result.boolean is true when the
> option is given without "no".  So since the conversion to fs_context
> "barrier" sets ar_nobarrier and "nobarrier" clears it.  A mount with
> -o barrier sends no cache flushes to the disk, and -o nobarrier has no
> effect:
>
>   # mount -o barrier /dev/vda /mnt
>   # grep /mnt /proc/mounts
>   /dev/vda /mnt gfs2 rw,relatime,localflocks,nobarrier,rgrplvb 0 0

thanks for the bug report; I agree with your assessment.

> Use result.negated.
>
> Fixes: 1f52aa08d12f ("gfs2: Convert gfs2 to fs_context")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> Tested in QEMU: with -o barrier the disk gets 0 flush requests for 20 fsync() calls before the patch and 80 with it; -o nobarrier and the two remounts are the reverse.
> Found and written with the help of an AI coding assistant.
>
>  fs/gfs2/ops_fstype.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
> index 6ec47376aecf..95ac305e99ab 100644
> --- a/fs/gfs2/ops_fstype.c
> +++ b/fs/gfs2/ops_fstype.c
> @@ -1526,7 +1526,7 @@ static int gfs2_parse_param(struct fs_context *fc, struct fs_parameter *param)
>                 args->ar_errors = result.uint_32;
>                 break;
>         case Opt_barrier:
> -               args->ar_nobarrier = result.boolean;
> +               args->ar_nobarrier = result.negated;

I would rather get rid of result.negated in gfs2_parse_param()
altogether and use !result.boolean here.

>                 break;
>         case Opt_rgrplvb:
>                 args->ar_rgrplvb = result.boolean;
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.39.3 (Apple Git-146)
>

Thanks,
Andreas
