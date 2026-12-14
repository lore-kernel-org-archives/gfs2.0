Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215199;
	b=LfyhaQIAWr+WbD33W/71fkwpdJWYWY5zR7fI7KuK8NzgE66NtbwfOyr3b5otcqVrb98S
	 FQwZr0yqbnjlAt5woxGHAKtJcI1in7pPnNEaYWRfaQpoihg/k/AREgv3grHCmueNxJkc7
	 JJqoa/ioJQtwzIdzQJq0SRZPwH1nkjVYKHa7eP5gncVfu7PRU8PQru3t1g9Dldi8CdG2k
	 rmi0VAydMIi/EXJ0K/yqMj2L0Dozt9rptjnzBQJVN8mADfEzFn4DAJpAB0KrC33dsZIbf
	 O4M83NIAoXuPZglY2FS738zHzneWudQzWebgtPI2t8XSMk0wxc3W3zqVBS9yqJiviUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bRd3BcAmSEnTcnbxRFHmFvblLzuIxFDVtmKdT1OeQH0=;
	b=T4fBtoMRCJLXrP8gIpPqopWKcvtGbHahVkRM0cm3aAxGT1APkCJzhXAI6y5Md87qhmJv
	 wye4yqs8qoNr4XH8FgX1oIfDuCg4Gcc23sBlYWwfWfQhZ1b0GO6lXG3JKCyADy/w9u8mO
	 ehIv17tCn//32I7Zx8vdob1shCjhBNwPFZZtch4jShyQpz1dr4BDgOhAFGfYiGu1HOXIh
	 SGz56843hD6mH8flMUe2C9LjCQGxooozUHCo5X0G8NRothtwSX9wmHD0hB0sfWy/YW9g3
	 9yzUSJmp37hT14qWDFOcyhQnHWoB1n0kTYvpgcx63lY31+5F56vIetewz2AO0iWi0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiaQnXrT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D418A606A32F
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 02:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiaQnXrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 558B01F00936;
	Mon, 14 Dec 2026 02:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215199;
	bh=bRd3BcAmSEnTcnbxRFHmFvblLzuIxFDVtmKdT1OeQH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MiaQnXrTV+vCoGcJWqUQBUCLsXFiPeMQSAFVJQqA0uhlQMo3j8ozGV/l0NjOKbEtG
	 CvENCLAS8UxOMx0StwLjxV4R+/H9hkh32UzGhWPeusTJz47VgZhSmqBAOCflOV37BL
	 4f6gUZa5BxOgB4+GGMEApWGrg9POSik5Qe9gahk8MNLvAJcmmvmcSMzFFNdt0/wl/0
	 350Rv7HLmaBlUaDINEIemh1biP7IiosrXB3V9qbloMGDSmqOheXZpfi0kKcfG/8YsM
	 49QaUJMwzXJZGPzLglyuoxxn5T43iEo/Idxv2kGoC9ztPYovoBf3q8PfwWbG0JR3B7
	 oV9XkR6AvMC4g==
Message-ID: <sashiko-outbox-267632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] dlm: restore rcom length check in midcomms
 receive path
Reply-To: sashiko-reviews@lists.linux.dev
To: xuehaolin@uniontech.com, aahringo@redhat.com, teigland@redhat.com
Cc: gfs2@lists.linux.dev
In-Reply-To: <20261214020849.550590-2-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
 <20261214020849.550590-2-xuehaolin@uniontech.com>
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
Date: Mon, 14 Dec 2026 02:26:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dlm: unratelimited log_print() on short DLM_RCOM frames
--

commit 81f8c1cc1c2b79073b1aeeb389a97f9005b8c782
Author: xuehaolin <xuehaolin@uniontech.com>

dlm: restore rcom length check in midcomms receive path

This commit adds minimum length checks against sizeof(struct dlm_rcom) for
DLM_RCOM messages in dlm_midcomms_receive_buffer_3_2() and
dlm_midcomms_receive_buffer_3_1().

> diff --git a/fs/dlm/midcomms.c b/fs/dlm/midcomms.c
> index 488a58f2c00b4..32e49cc65aebc 100644
> --- a/fs/dlm/midcomms.c
> +++ b/fs/dlm/midcomms.c
> @@ -708,9 +708,13 @@ static void dlm_midcomms_receive_buffer_3_2(const un=
ion dlm_packet *p, int nodei
>  		/* these rcom message we use to determine version.
>  		 * they have their own retransmission handling and
>  		 * are the first messages of dlm.
> -		 *
> -		 * length already checked.
>  		 */
> +		if (msglen < sizeof(struct dlm_rcom)) {
> +			log_print("rcom msg too small: %u, will skip this message from node %=
d",
> +				  msglen, nodeid);
> +			goto out;
> +		}

[ ... ]

> @@ -823,7 +827,12 @@ static void dlm_midcomms_receive_buffer_3_1(const un=
ion dlm_packet *p, int nodei
> =20
>  	switch (p->header.h_cmd) {
>  	case DLM_RCOM:
> -		/* length already checked */
> +		if (msglen < sizeof(struct dlm_rcom)) {
> +			log_print("rcom msg too small: %u, will skip this message from node %=
d",
> +				  msglen, nodeid);
> +			return;
> +		}

[Severity: Medium]
Should both of these length checks use log_print_ratelimited() instead of
log_print()?

A cluster peer can send a stream of 16 to 47 byte DLM_RCOM frames that pass
dlm_validate_incoming_buffer() without closing the connection.  Since
log_print() calls printk(KERN_ERR ...) without ratelimiting, this allows a
remote peer to flood the kernel log and stall the console, whereas the
version-mismatch paths in these same functions use log_print_ratelimited().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214020849.5505=
90-1-xuehaolin@uniontech.com?part=3D1
