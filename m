Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215226;
	b=RF5J+3VkIw+hP+bjUaYdzrjEqVOWFBeSQPXA9sGeAWKlEwboczGb7TPX7EvvJTUizqnX
	 xITlykWNkVRWQFpd47deW1ZVdX7+kISNo5WADu0QuIGG2zzQEG57vS96OLsVSnl+zAew0
	 4ROkbz5viOqXlPk3BVk+V9ezhuNzLqY2O4+yrLfNel37v8wateDyUkXMwJOFtuM2M9U+4
	 0Xe/KtQTjtr2zUlrETv0BgbCejtFmsQkBhFvA6qCcDkTiiuFT0GlWyHY3/+G4+UEFRfut
	 PPw4T9duum/JchlrvcdMjWyh9ix1OyqlUuX7MJtG1ZcIBWddXgqY/zR/7/RbexHVvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pc6ZtGKI7xyxm5ctBjA5lzKp6WGxDPwFLzHmhTegaco=;
	b=lvIpjsIBvLLSNq7hodQobUGcTdtKQGtOzJjTg5fwy0ig5Qhq5qbkIw/QxHwO1g5mhyGk
	 gxzk2eZgjrwzbjEs39cHZ5OMDZGJTOp/aibRG464QldeW2727MBgWZ22T4JwOBf0QZeBe
	 TQEE3V8eAXr+DKFkIULst8JNfOn4lVem5FiouuDIfvGNI+yRrjS7Hj5ryejKeo4PVpsYG
	 Axi4k4H9byQVWznR4GVB85MAAs7Sy6E4CB2u0jPf2YTpoIxx58qH1IFI7kkg+xfOERFI8
	 7inaKG1WKe4XqpIOTF7vA2aFDa4tOLMNMEZ/vafjJnBnEwiR6vlJjguao526Y+7DSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cIlKl/nd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FD8606A31D
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 02:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIlKl/nd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E75D1F00936;
	Mon, 14 Dec 2026 02:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215226;
	bh=Pc6ZtGKI7xyxm5ctBjA5lzKp6WGxDPwFLzHmhTegaco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cIlKl/ndRAJ/0zxYghihaGfedge+RCrJS0WrFcCdPRx4M+SV+1ajiZIht58PEBEO5
	 H/Y1DogTomjGY/V71R4wpNJbTdIyh6xyShu77zbI9RdoIhd+p36/+t5YV+Cqh8W0v0
	 muXM2t8wlbi1vGqJ9/KBRErkGXupft7a2Efk0Y4W9BqoasTrHRQ71i9S4PKGPoum/j
	 yzKnZSy48rxDNQ/E5opJHSTe0bgP0+Pt3GDtoPhG/yebr3T8YxIoogAZd8Ld4FVxxL
	 UTo2zxFAW6dwDBLDiWN131j7VHlhbRuKgJQJSWyXCQj5bTVLwt6KOV4JrxiqDHSAAm
	 i+QZaY9ONtAYg==
Message-ID: <sashiko-outbox-267635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] dlm: add rcom length check at dlm_receive_rcom()
 entry
Reply-To: sashiko-reviews@lists.linux.dev
To: xuehaolin@uniontech.com, aahringo@redhat.com, teigland@redhat.com
Cc: gfs2@lists.linux.dev
In-Reply-To: <20261214020849.550590-3-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
 <20261214020849.550590-3-xuehaolin@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 02:27:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dlm: commit message misstates rc_type offset in struct dlm_rcom
- [Low] dlm: dlm_receive_rcom() length check misses dlm_receive_buffer()
  entry path
--

commit 0e23cb019da811dce728377bce288e28fcda77b0
Author: xuehaolin <xuehaolin@uniontech.com>

dlm: add rcom length check at dlm_receive_rcom() entry

This commit adds a sizeof(struct dlm_rcom) length check at the start of
dlm_receive_rcom() to reject truncated recovery messages before accessing
fields past dlm_header.

> The rejection log references only the h_length field from the validated
> 16-byte dlm_header, not rc_type (which sits at offset 20, beyond the
> 16 bytes that dlm_validate_incoming_buffer() guarantees).

[Severity: Low]
In struct dlm_rcom, rc_type sits at offset 16 immediately after the
16-byte struct dlm_header, not offset 20 (which is rc_result).  Avoiding
rc_type in the log is still right, since offset 16 is past dlm_header.

> diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
> index be1a71a6303af..fe23b92a3faf2 100644
> --- a/fs/dlm/rcom.c
> +++ b/fs/dlm/rcom.c
> @@ -586,6 +586,12 @@ void dlm_receive_rcom(struct dlm_ls *ls, const struc=
t dlm_rcom *rc, int nodeid)
>  	uint32_t status;
>  	uint64_t seq;
> =20
> +	if (le16_to_cpu(rc->rc_header.h_length) < sizeof(struct dlm_rcom)) {
> +		log_error(ls, "rcom message from %d is too short (%u bytes)",
> +			  nodeid, le16_to_cpu(rc->rc_header.h_length));
> +		return;
> +	}
> +
>  	switch (rc->rc_type) {
>  	case cpu_to_le32(DLM_RCOM_STATUS_REPLY):
>  		reply =3D 1;

[Severity: Low]
Does checking h_length at the entry of dlm_receive_rcom() actually cover
all rcom entry paths if midcomms validation is bypassed?

Its sole caller, dlm_receive_buffer(), reads p->rcom.rc_type before
calling dlm_receive_rcom().  When the lockspace is not found and the
message is DLM_RCOM_STATUS, dlm_receive_buffer() instead calls
dlm_send_ls_not_ready() and returns, which reads rc_in->rc_id and
rc_in->rc_seq past the 16-byte header and echoes them back to the peer.

Moving the length check to the entry of dlm_receive_buffer() before
reading p->rcom.rc_type would cover both dlm_send_ls_not_ready() and
dlm_receive_rcom().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214020849.5505=
90-1-xuehaolin@uniontech.com?part=3D2
