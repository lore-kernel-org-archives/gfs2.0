Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017295;
	b=CIdOwYZf2RqvssGBF2DZOKOce1P2ULvxrWlVcF1dGcbnz0dpZEXFbE5KEXnIi8LdQgF/
	 tCo/Y/78q/9fnPfW7NDIv4ZDsdh/gLyO1ICDXWULdHk93NtrMkWjWKOdJrE5CM97rgk+3
	 Val1ErTOFoB2oDdGsQMARAKOML+FZ72OebcH30ied/Rir1zbA4KxahIaC7RwzEhysiL65
	 vKHCvwN6LBZg2BJi2nHgiFbzaEQ8h8A85wWfvdBEpOIT2gWarLgV2IsfWl9DzOoULGqyP
	 X8ayz397yg4xjB+HA0gAGSnOkcmG2FDG2e5jWm9rbwuvtMXMPeLfozPAp7IngppY4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017295;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=xyMQXel2jjIDAcRXN1KSC5KB4w200G4C87EGMLUM0s5XHJyRv5Xa++ww08canRhPuovp
	 7JEqt+u44SLdKAjtx2wJdyYoQi94Nt3iUhcYzAGRxkIdqbPqhoTV26fqfZj1mXzsQqfUk
	 kwfgkSDvj6aatIQcUGl0bGlYQLf7EtiaV96iXiy3I+lG27XCk2dq3wvrIuT73xZI/8UYH
	 jfkd28rMKB8etY4bikoeMjOlxtkJPBmj5qQOntcmSnvQYb/rPk8sS/I8qlJu6BeMp5ryJ
	 AyMB+RkhpkBp/TbDjoBn5IOpMtVOIJEHVVCB0CtLzbIt4wF+knkSRiDDAtQk4p8/pjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhgnUbAY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F36606A31A
	for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 19:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DhgnUbAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797017293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=DhgnUbAYg4dkpTXbGGJpCbjm4i3lSioeYkZL7pnKSBhWWoPU0YLHchW5ej/8aO44/12bHf
	fRp5i6vYgMY0/6KbgDqDtHGXsbPZWtTQZTi1YYL+MIXuaroUrCdC0evTKt1M/SKuBPmNx+
	jwzyowPNofclCgm48+YZtBP7EkHEQGw=
X-MC-Rep: binary re single
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-533-2719JRfQOnefVCG0r-Jvhg-1; Fri, 11 Dec 2026 19:28:12 +0000
X-MC-Unique: 2719JRfQOnefVCG0r-Jvhg-1
X-Mimecast-MFC-AGG-ID: 2719JRfQOnefVCG0r-Jvhg_1797017291
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-6790b1d3bc9so1690105d50.0
        for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 11:28:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017291; x=1797622091;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        b=etGZ2jtRxnl0yYysB85Nby5tL7JWtyGmGbaOn3WzolB0lhznBAL/taH802xJIOzs05
         nfnqRvsMvRl5fFjAtvQnG5rfjYA3+QRWuLR+fgB2AgoTVV2w4CvsxKHW+FRJcSNIvzJp
         fKJEgS3OHyr6pm/XId5Vps3sfER0svtFPp7mb+j1/HaPfiIrTNAMehMT89k951xtmxl2
         yj6CV6q4SPS0FfVT4KhC/v42+WrP75F4gSNan6H766ezs2J+K71Pz5iyQtVTKjscIO5a
         V9hDK7bYFFp4ZJ7KNhX8qAupRl0vNsSzOAs5RUb9RWQUZPb5RG56+1zr7mxB7bo/1H2e
         GMKA==
X-Forwarded-Encrypted: i=1; AL+hErG1RD1ExqKBO1pGeCwyRhKe/9+Rr9KxeVW2Vu4sCpSS6Yc7UunB8N73PZ3CLuWy/C/TAlMm@lists.linux.dev
X-Gm-Message-State: AB4q+uHKg5Slm3ZFGVOncrRcdTqU6zXLLkd6ExMOB/8hlYdvp1uAh7Kl
	oVP5rNcU30X4KS6J74NizHK3A/JmGy96qmBsMvbgRA9z7y8rINBqZr/JNig3u3c0QzLluPWqw/b
	tYA2U+KHNsH4weMx1L1cd5FXhbbU2UEpF0l+G3wrifynfMcH2im2WUy0vN4Wc709SgYHCCknCup
	MqDPHYI/AmrHugTudeD1qkE2Lm2SXNBQ==
X-Gm-Gg: AZFdTZeRijTGihQIuLBvXNgyH5Iafbc/lVn9aMcN+62DHbG4smowhPRvXrIBgq59Gof
	GVQdHl7AsREEK3Fgc7We98bmFFUdZMjl6RdLZ/7Fn6JUQPDzX2uFV73QcJiAzCA7d+w8pwa++gG
	X+I8zPSrRA+a7JiqPSXs/JIsIz33hlwthaQc1AFNQf4X7x239uK5hG7qBv
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id 956f58d0204a3-6805018d261mr1646406d50.77.1797017291248;
        Fri, 11 Dec 2026 11:28:11 -0800 (PST)
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id
 956f58d0204a3-6805018d261mr1646391d50.77.1797017290799; Fri, 11 Dec 2026
 11:28:10 -0800 (PST)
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
Date: Fri, 11 Dec 2026 14:27:55 -0500
X-Gm-Features: Aa3M54ogTdtJMP-1KY2htykXGzQ-ezwIcMjUkxxQcMFNhg5_AZUjzifsgMAFacM
Message-ID: <CAK-6q+j5_sHc=YYJ1rHWZXZHp4kt=dKXwf1ZhbCb3Po0buHP=Q@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hehJoyR5zx8rE-6GvZf8dHU9jYeIv_r4MaXhZTHYQl4_1797017291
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
> Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
> ---
> Resent to gfs2@lists.linux.dev (previous submissions were not delivered
> due to not being subscribed).
>
>  fs/dlm/lock.c     |  2 +-
>  fs/dlm/midcomms.c | 15 ++++++++++++---
>  fs/dlm/rcom.c     |  6 ++++++
>  3 files changed, 19 insertions(+), 4 deletions(-)
>
> Changes in v3:
>  - also restore the sizeof(struct dlm_rcom) check in the DLM_RCOM case
>    of dlm_midcomms_receive_buffer_3_2(): 63e711b08160 dropped the check
>    for both protocol versions, and a short 3.2 rcom message reaches the
>    same stale-commented rc_type read; it can also reach the lockspace
>    not-ready path in dlm_send_ls_not_ready(), which reads rc_id/rc_seq
>    past the packet and echoes them back to the peer
>  - drop the stale "length already checked" comment it replaced
>
> Changes in v2:
>  - restore the sizeof(struct dlm_rcom) length check in
>    dlm_midcomms_receive_buffer_3_1(); the DLM_MSG case kept its check
>    when the midcomms receive path was restructured, the DLM_RCOM case
>    lost it, leaving a stale "length already checked" comment
>  - stop dereferencing rc->rc_type in the short-message rejection path
>    of dlm_receive_rcom(); the guard now logs the validated h_length
>    only, since rc_type sits beyond the 16 bytes that
>    dlm_validate_incoming_buffer() guarantees
>  - point Fixes at 63e711b08160, the commit that dropped the midcomms
>    length check, instead of the original DLM import
>
> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index c715e171bab7..56ec68e28f93 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -1270,7 +1270,7 @@ static int _dlm_master_lookup(struct dlm_ls *ls, in=
t from_nodeid, const char *na
>         int our_nodeid =3D dlm_our_nodeid();
>         int dir_nodeid, error;
>
> -       if (len > DLM_RESNAME_MAXLEN)
> +       if (len < 0 || len > DLM_RESNAME_MAXLEN)
>                 return -EINVAL;
>

make the len to unsigned int instead.

- Alex
