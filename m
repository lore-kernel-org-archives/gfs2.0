Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887326;
	b=vUCeMiP6XxhGDzwFpoqaf7Ti4vSeh9Em9QSJbHvyEuGx4dI82OK/zlKbTUfD8MoFsYBe
	 GeCy3higoOmUmTcmWpK9sSuorgwlzGRnGeOg8Dp/MCFAqjxue3fuhjRHXzV7KzcpHsOs/
	 fUGdSum7rAkRpqevPftK4C6ALPr1f9fYcMUuOXsWzWWSf7IlKuFBkVQ1fUn5XqnjiocDd
	 yypHNRDYEzkcyp6PnifHt9sHI30Tm0w1XiNN+FgxfCl7/jAGiCF+1MId91eHz83ybKR5Q
	 04FgD8xz9kLm89hJKsU//FTVV2zLywGDnSFUN/wUa1LG7w5hgA/bRSY5Axm1gPSdJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887326;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
	b=JJ6JYbqZVuy0YycVuwJogfXcDKXlq51Y9eNAivQIq2E8pP6s2VjV0Ljr4mm8sYScAVQv
	 QB0QLv1S76Ux00nCU3am36bLk3Trv+mdSptO05syyWUCIqWE6XsAaTM8UADRQTTvBuKle
	 SaNkMeBlvCJ/uotn48BQP2vppDCtHa3WiBCi2PfnIvwegnB6VuReKfhsAnj+0ow2gJ5Q9
	 H8cInIbEJ3Wl6gM6nZ6DKs6+5mAxwVqVtsUpGuE7wX8HMPdPwlDhn2UaFOdHcD8g1P5eg
	 pvuz3S7PhEStYlREOmSVaM43G0yFJumpUubntFmnJ7mAfh+T5N1ZAT8oiuUymQ4znBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IJOGj32j;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5C7606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5C7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IJOGj32j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887324;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
	b=IJOGj32jZBts7FwX/4c6VYJqKxXIv9xwTe3u4pLh7iCacdz41K6IJwmV3La5yBr5YXtAw8
	o34BGG8+wUR+T6oqkJHgCYDIf1HdLb85F93FI+IbjYeAwA5SbOSZlxCLXdrhi/kS/C8SoP
	7ubjoK4bkEBruW+VBXc0TU5HXd9l5lU=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-lIm-Ro61NVmm13rJDu3H7w-1; Sat, 2 Jan 2027 10:55:23 +0000
X-MC-Unique: lIm-Ro61NVmm13rJDu3H7w-1
X-Mimecast-MFC-AGG-ID: lIm-Ro61NVmm13rJDu3H7w_1798887322
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3cf83b94ad0so2052531fa.1
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:55:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887322; x=1799492122;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C6VYflCbVNkZ+o+oHOuMtMv1iKH3VlekKJwE1eEvDqU=;
        b=mgGYc/E8VC6e+KSzQgM11AJHZjmM5Lxe8sNILmHXTRfgQImE+mANrLQpVoLldj0Uj1
         aRIzkLu9gd00JlND0lAKgBwLDJo0nlTm0enlpuiC5DTWjOHbZpEyriGRzncxMPiyYSKK
         u9aMoQyZdqUABX/Scy5uAX4XL943WQRATffZLTGtNO1IGoy0WyY/jk/eA2yaTGt1GMQR
         p/xsjdmwla8hEMPcmzbrqBI7LZESjxAyuQ2un3forMhiOHnoHF4EkgX2vXqHAYchLZ1N
         2TxaLoDL8jErHCuNvOZhbPR0XGg6FoaTia5fwmQdx6TTSUdTdAl4KYjqDRJgyShPiD9h
         K9CA==
X-Gm-Message-State: AB4q+uGHPclyZCVQsWAIYMDchk+21V5GZzeJMgFJDVNPZpXUL/OPgZuw
	4t9T61m2/E3sz+uesSYpzNuFEv6bWogQ2AYu5++U1IFAuCXvO0RtdJYpQuxVp1nBIYkQHOoWIrD
	rbqfYxIsyLiqJnAtohv/r9Jrp40urH2+3tDV+1Jdaz6MK2PwjXqCXWKHMAEqZXXj/11C3g9WOh8
	NsLxPAaaY28M6IdpBlDO7W2TwdIm1shw==
X-Gm-Gg: AZFdTZdGzEpZAK1WLjtxv1Ax4mWEVnqtPaO1YV16rXUGq7CA7MNWj8bhtY6TPrIfc1n
	MDxx1w4UMZwv7gV3bT1ejC2bJErOytEFvaiyZ51WMUNH4m1Vv+4RykdhPAbx53rOeMb1HDsMxj1
	tVnkS6rLXgLEkkf2N66BocQNLWCG09yeZEGVA9Axl/hG4FW0WwFRbtNjqCixcn43wmPOHzx/z3C
	ez5t17hd+myIYh1LnVaGezDgTcX+Mi4AxrMLo2omt0kkdhRqJfNIccosY0qB6ugG4/n9p9fbX5+
	n9U9WG1WD042jflA
X-Received: by 2002:a2e:bd8b:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3c24edf96abmr61203991fa.0.1798887321774;
        Sat, 02 Jan 2027 02:55:21 -0800 (PST)
X-Received: by 2002:a2e:bd8b:0:b0:3b0:318e:2c9b with SMTP id
 38308e7fff4ca-3c24edf96abmr61203941fa.0.1798887321371; Sat, 02 Jan 2027
 02:55:21 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn>
 <sashiko-outbox-281642@kernel.org> <179790806011.1290947.16853237642610163805@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.16853237642610163805@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:09 +0100
X-Gm-Features: Aa3M54oMVzU_hsXPaxJSR4AUTlZ8HgcQhuJ591ex1Y7snDi4pG6b_k40KVsfpVk
Message-ID: <CAHc6FU6SwZnJzceXd7yNAJsZnH2H2LO=OO6UCA0nevaRputPmw@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: pair clear_and_wake_up_bit() with test_bit_acquire()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CU-e-MJcZJGWjYZ2H9dPB_mTfo6T305XcWP9Q6uFPCE_1798887322
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:57, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
> gfs2_holder_wake() clears HIF_WAIT using clear_bit(),
> smp_mb__after_atomic(), and wake_up_bit(), while gfs2_glock_poll()
> checks HIF_WAIT with a plain relaxed test_bit(). Callers such as
> gfs2_upgrade_iopen_glock() poll gfs2_glock_poll() and then inspect
> HIF_HOLDER and gfs2_glock_holder_ready().
>
> On weakly ordered architectures, the relaxed test_bit() in
> gfs2_glock_poll() does not provide an acquire barrier to order
> subsequent reads after observing HIF_WAIT cleared.
>
> Use clear_and_wake_up_bit() in gfs2_holder_wake() and pair it with
> test_bit_acquire() in gfs2_glock_poll().
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 6802e3400ff4 ("[GFS2] Clean up the glock core")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Add Fixes tag and remove hard-coded source line numbers.
> - Use full author name Yang Wang.
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -326,9 +326,7 @@
>
>  static void gfs2_holder_wake(struct gfs2_holder *gh)
>  {
> -       clear_bit(HIF_WAIT, &gh->gh_iflags);
> -       smp_mb__after_atomic();
> -       wake_up_bit(&gh->gh_iflags, HIF_WAIT);
> +       clear_and_wake_up_bit(HIF_WAIT, &gh->gh_iflags);
>  }
>
>  /**
> @@ -1541,7 +1539,7 @@
>
>  int gfs2_glock_poll(struct gfs2_holder *gh)
>  {
> -       return test_bit(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
> +       return test_bit_acquire(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
>  }
>
>  static void __gfs2_glock_dq(struct gfs2_holder *gh)
>

Applied, thanks.


Andreas
