Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019686;
	b=279dWfIRkKXa1TfErt1ksYIbwVG0ylRt+YI7gwWpO3b91duqWPO1GeHAmu4lHs7LyUVj
	 77ggIeTJgcCB5RdppSD5+FEp+PcOqyVlgppDvZfWTdcmmjpMw/fO91m0vxDx1jL1qqfuI
	 dOqUQDK7WPggJdzcJCqesrYwXxwcnSBxUeFyqZYRnFfHNCVA87Po+a9Cv6Ib1/nWGr1Xe
	 CC/Tnjgm8zFjz931JQDXymiXlRA79OYM/XiQqIoCnIZ+KWeAQ0k21TdijbcY8J2ViRm79
	 SLurNQ6ovKFL02eXZd8dpgAXAEov4pmBW1ZXvM44YTj412GGSxE2fuL+DpWCuIuBwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019686;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
	b=zEhpryUDteRUkKnfkLHEKUC58/wA8sK6/goWuHpjZo7APg14Y0u/ReAsXXXocErRSlGg
	 ME/7jQUo7rWlpCXjJbpPr6PyBLrdrBAzD9shA3VqjUtr5eyvMpQZk+L4hbkwYZo8AogmF
	 4GQDVz7LzJ+AbqEqiDLedZYMe/J/jRHSDobaF2YDN3s+aUdw0tnBfZ13j+DvKMPo0xc1M
	 oRIADN2JXYfVRU8Pail56ZDZ/zgWhavIuLM+aairgnijyD2t2AgVhuzhFNJ9nS5WTgo1R
	 lodggmNjI4BQMbPua9KoST7eKN2yHUaKYvrJgtAKkCi529W/zmIAVIAIVG1MnXGDkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEooLqVQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80276606A31D
	for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80276606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEooLqVQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797019684;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
	b=UEooLqVQu6W0R8AUbsZ9JHTyZvWvv64mA2L1VLQxYfnS/Y9cNKK7+xL46baJAQPnlCgXVg
	8/nFjz+UZ5EFwXxvHiMiVBbqAX07IwBdKgGPkwj244kjlw1dPCiR+6NrtJ/dOXv/yJAlw1
	im5bLN367eoY+CNKFoy6yUMLMR1x7ts=
X-MC-Rep: binary re single
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-327-nTCY4qjzNMSB8ndcQxnFAA-1; Fri, 11 Dec 2026 20:08:02 +0000
X-MC-Unique: nTCY4qjzNMSB8ndcQxnFAA-1
X-Mimecast-MFC-AGG-ID: nTCY4qjzNMSB8ndcQxnFAA_1797019681
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1528915eec.0
        for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 12:08:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019681; x=1797624481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=el3ZhSYM0zTy3FlBTefjGYjaXdh5fwbOwpLCjWKj7jo=;
        b=z77qCEzotjL5VF1BkCadRoJt4X07FZHj0+a4eCRpMedjVtTxjgBPo17o75qwG9UrIx
         izLd0R189qJkuTrek4whWgZ6731VJHDQrH+jj1bCrZ2Yb5G3UTehh6tUlhAsxMgAl7aL
         KQaGyeo4+XIP4LFTyhC4dQerwaAEftEZVh02DeZxEFN/AeGsT1NaxdGsOuGTBkbp0jZe
         DI2Lcd5TIM9l95B76cGYmUS39+LRvvG7sRTfBslsXDxvfPjbwk0pKSIzz69G8hak4BHa
         F1eqc/UB1NJ+PyLGiNy60gW7yM2BlFwsB2xaS/mbTzXXIe3beDH0MsXexWGWO9QQ0XgF
         yZKQ==
X-Forwarded-Encrypted: i=1; AL+hErERcF9LSWlNMKxtHUCQpsxbK0MpYtnwVpwvsd7wc4GR9LOjYFfT+Ldi+l1yQi13mflUUAh7@lists.linux.dev
X-Gm-Message-State: AB4q+uGN49TU/2FjJVgHBoYJNtMQz47T2mKuehLna5igl4+JI+QRGNfk
	p4ogrJ/0QfwFcoeMF6w9Y88QVCOL0JViGVBKC/tsbYSRVOX87gu0wh8U2jmEbUkUdUC3ZUY23lu
	nRjQOmShpHCTQU9ojWu1b/7rx0Qn2oYGlCt5KI7HTP8WiftuvMoPZcYMrs5awdB2LJIxopqjZIq
	dKvQa+Sgb7o3XzFK07zGXnJIOaixlHmA==
X-Gm-Gg: AZFdTZemZ7ub2z+TuekrhOJCI+B7zNY6nWZ2T5o8yxNGcjcWtGFQTHG7mQKOR+mLhVS
	ncxEEhQe4NLX8SypDMAtNrgeVWXA4J8Tob529Z12lK+u62Fy5+6ye35RnXoPo2l3pc+7B8QmcYT
	pi1NZ+Ci9mBDSFSQuCNuKOf/PNdFY3W2OzCouFUC6PinqGB0U5fpCySUvl
X-Received: by 2002:a05:7300:6da2:b0:387:7179:2219 with SMTP id 5a478bee46e88-389e36b2973mr3908586eec.33.1797019681384;
        Fri, 11 Dec 2026 12:08:01 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:7179:2219 with SMTP id
 5a478bee46e88-389e36b2973mr3908561eec.33.1797019680812; Fri, 11 Dec 2026
 12:08:00 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com> <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
In-Reply-To: <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 15:07:49 -0500
X-Gm-Features: Aa3M54rFFZ7XAtQnylMvzFMQJeWzEQk8xKZcATtrdfCe2ADlJqw35TmWPP44VRw
Message-ID: <CAK-6q+g9KnNRyUFNtGkB_WaWEfAP1LVPqz4WnjfxXF8ky6i+FQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] dlm: check the length of a status request before
 reading its flags
To: Mar Dominguez <mar@talkjune.com>
Cc: David Teigland <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Jnxlpde2uHpm5BPO4yOxmdn96ZQZy7QVVT8yzGtFb8A_1797019681
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 6:51=E2=80=AFAM Mar Dominguez <mar@talkjune.com> wro=
te:
>
> receive_rcom_status() reads rs_flags from the struct rcom_status that
> follows the struct dlm_rcom of a DLM_RCOM_STATUS request from a node
> with slot support, without checking that the request carries it.  The
> midcomms receive path only checks that a message holds a struct
> dlm_header, so a 48-byte request makes it read four bytes past the
> message.  They come from whatever follows the message in the receive
> buffer, or from past the buffer when the message ends it, and decide
> whether the reply carries slots.
>
> dlm_rcom_status() always sends a struct rcom_status, so drop shorter
> requests from nodes with slot support.  Requests from nodes without it
> carry none and are answered as before.
>
> Found and written with an LLM coding assistant.  Tested with KUnit
> tests on UML with KASAN that pass crafted status requests to
> dlm_receive_rcom(): on the unpatched tree a 48-byte request from a node
> with slot support, in a buffer of exactly 48 bytes, triggers a
> slab-out-of-bounds read of size 4 in dlm_receive_rcom() (where
> receive_rcom_status() is inlined), 0 bytes to the right of the 48-byte
> region; with this patch it is dropped, while a full request and a
> 48-byte request from a node without slot support still go on to build a
> reply.  Not tested on a running cluster.
>
> Fixes: 757a42719635 ("dlm: add node slots and generation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>

Acked-by: Alexander Aring <aahringo@redhat.com>

Thanks!

- Alex
