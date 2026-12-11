Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016986;
	b=fNK8IbyNc3NV9dODFgTKF6kZ7Jw9L9Gz+2yZ7cK4Eml5tYgvzGzGdtREkO4sDgc0v3Of
	 1RIw8AJObd5me2tLlzgc1QZiLlDatjpDvmAJYsqHDIbp9TGZaCatSbbqIKEE5rTvz4zFM
	 wEZCB9UYd68Wn/YDwIqXWFseSwd2Yqv54iVeTMFQ8SpyQfeWe4JuqVwEYZrkf7j0SarQp
	 ZM3K3zQX7xv/IrR8NU2NuMFt82ySub/pbRUw6xdiNYkQpQCPbfTmkeZ+pHhLUKnO/3F9r
	 CIgVIkH0z9Djm/ft2KEC30Oi8jXcfIklICh9g2bxNyTuGvfKwLyFXKZfmzZWx+d5fPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016986;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=F6gwrCUQrTqre2G4RXST/dFj+rONmkL0oBE6/e/K+giHEE9VOrQ+eT7hQFmAkmFzOWoy
	 WH4+or8+32hvR90ZIWWSoYtuRik5TcBWtXkRB3oJjenRQnAcGJgXpKoHLTGLy447q4BZ3
	 aszvoKSJFmO85gTaP8SQ4Cx/7CUqztRgnjub8cgFhiUuCovKyg9RZnEngoC+b3M6H5sYD
	 5vsvWZgMDdPLQhi3xBwAZXxbcK00ZmlNB2neVHX62cXY1bHGO2uzUHXbNyzXav3wqUUlf
	 74aXDk6fIRCRbDnUDfRSeUUXDvqUhCOB/HM8zDI2SupJsDmm4SFT2tx1ItPaagPrWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YrF7nxCq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A82606A687
	for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 19:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A82606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YrF7nxCq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797016984;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=YrF7nxCqUa6DVTwn4dbmKoQaAxlGL06SMbtIOO4GOXSzlF+2AJzLbuvI4nAiVOvcVPbDhi
	Z1TeuUbVExs4ESwmOBjviVmqi+RugsCcGhoFo/nu6p/5F4FMWNlV0tTjvRsypTaTP7e9xr
	bONfLfWKnPTb2jU3+Kh7t0SNsA6H/hU=
X-MC-Rep: binary re single
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-158-2L8-yNBjOPKV2Ygnf25bOQ-1; Fri, 11 Dec 2026 19:23:00 +0000
X-MC-Unique: 2L8-yNBjOPKV2Ygnf25bOQ-1
X-Mimecast-MFC-AGG-ID: 2L8-yNBjOPKV2Ygnf25bOQ_1797016980
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b74d3a1521so21556757b3.2
        for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 11:23:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016980; x=1797621780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        b=CGk6UM2q8Jdlgnmpp+H9glYii3FzmNn7MNaHtsTQ4IpqVKfNsWsQYJ5BXKRD2wbPk4
         iMmRAEviFd+UJvC1OKNR2TWkIUtnEWZISzzWzOlGE4+anNdkUIqIfxNKgPT9LEpyn2PE
         QXoe2MqGOeEVHCn9bCg41XvJp/LYjt7GFVRzX60ahJbmQkJOyi8jtEhH9CZ/C6lETXUW
         5Bc9B+Pa4nU+Uj+GFNURdF7Byf6hN9neqMIbXryfGRTGBa28LtDlWBxVwQlsQEaAKARA
         w3tKZZoCfcH6z1v6GbPPPT6QT8XXGcmMBWJMpsLkbd8aHDvP2xungyBjt5PsNDYhhlt7
         3PwQ==
X-Forwarded-Encrypted: i=1; AL+hErHFPA2pqu29NDyivF1UMce3RcODjdAcI0srgQNxD2ldNk+11+4JL3/WKeXwQSqOMUae1Fer@lists.linux.dev
X-Gm-Message-State: AB4q+uEYwPVPjIaliMhPnQXWLNsV6n8Uh41cxGhcpPTOf8WmDjbEzR0b
	vLRgg/gIwuiBq3czu2FINqOrZkA9cSZX2rPHBathdvGOgdI1w9KtyEOCUyU5X7h5rF3UU53/sa6
	ed/d5SFWIggGLA653ATmAqxpiK6ENXXI/9OyXK9vSUmLTUAEayCNKwbAp1mzXqY8Ce9lHDHKZ4r
	Dkbl6uhdUnUK8FzovmZMU8qVGMa19GaQ==
X-Gm-Gg: AZFdTZc6MRM7hLfArJMObqFVfLUVvZctQBRIyUmWvptHb2j0Hca2iqpiq+Y/Q5qv5Rg
	LtrcXSLqb5jJRow0odcFq/9ycAx3J65YKpHlaTrJA0fqhsrrl4J7re5vp2STuHadhucfc9bBb3J
	LGuPlDUARhHcJOQJWdPn2Uib1QTSL4MMMQ/XFaG+1V85+DrcRh3NRNWmcq
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id 00721157ae682-8b75eb0c0a3mr17664107b3.61.1797016979656;
        Fri, 11 Dec 2026 11:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id
 00721157ae682-8b75eb0c0a3mr17663957b3.61.1797016979076; Fri, 11 Dec 2026
 11:22:59 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 14:22:47 -0500
X-Gm-Features: Aa3M54pnxZltnq2skuKVC78_Mczl4IZ6f0PiObC2Ukaeo6hrSd6EGguGS6CxxEY
Message-ID: <CAK-6q+izxu+=tWmJryk-N7rT3tSRdSqMRc37x+JXS9vHvZUiog@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JZH_7PhYHeCKrb7njRTXOsbmruIJnuGCwef8L79zTTw_1797016980
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 6, 2026 at 9:10=E2=80=AFPM <xuehaolin@uniontech.com> wrote:
>
> From: xuehaolin <xuehaolin@uniontech.com>
>
> The dlm_validate_incoming_buffer() in midcomms.c only checks that
> received messages are at least sizeof(struct dlm_header) (16 bytes).
> It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
> (48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKU=
P
> or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
> length calculation in receive_rcom_lookup() / receive_rcom_names():
>
>   len =3D le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom=
);
>
> to produce a negative value (16 - 48 =3D -32).  In the LOOKUP path, the
> negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
> where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
> evaluates to false, allowing the negative length to reach
> jhash(name, len, 0); promoted to unsigned for jhash it becomes
> approximately 4 GB, triggering an out-of-bounds read and kernel
> oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
> inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
> check misroutes it =E2=80=94 a logic bug rather than an out-of-bounds acc=
ess.
>
> Fix this by restoring the sizeof(struct dlm_rcom) length check in
> dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
> dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
> DLM_MSG case validates its message size, but the DLM_RCOM cases lost
> this check when the midcomms receive path was restructured, leaving
> only a stale "length already checked" comment.  Without it, short rcom
> messages reach dlm_receive_buffer() and the recovery layer, where
> fields beyond the validated header are read and, in the lockspace
> not-ready path, echoed back to the peer.  Additionally, guard the
> entry of dlm_receive_rcom() with the same check as defense-in-depth
> covering all rcom entry paths, using a rejection log that references
> only the validated header fields, and harden _dlm_master_lookup() in
> lock.c by adding a "len < 0" guard to the existing bounds check, in
> case other call paths bypass the rcom dispatch validation.
>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")

this fixes tag is right and the necessary checks got dropped there,
however this only applies to midcomms.c. Can you split your patches so
that the fixes tags are separated for each fix mentioned here?

Thanks.

- Alex
