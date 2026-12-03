Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267806;
	b=gy1O9iA1EauSL56hIUtNSHWcrMkmcM7x5Wi/SaCAkLFxITSVG1vRDn5M+crCHvXHx5RU
	 VKv8jffaCnfGyb1Qz9cnLq37rngeOurvqiLht9dQ8XDXboBs4+wBng5ZeBvWT0wfm2dxa
	 lPfbEZnUcqpX8QlbofZaK6PwD+HsgNGzO1nBm8H8w1Ov7JM/+WCh582gNKgsr+L/PQ3VE
	 ZvIrbOjNj3/0pvW+2OOVRsHMwRgxJG/o9AUFR/DSYOmSC3MaqNva1Iwado3sRXXgt2Wiv
	 KFSqbkUdYnHPfgtH9YvSRj3ITNkAiw6w7ihI1H+Bp4pVezj2B70QQD5HBN9NCrcoU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NCjqvJJlvYfFtixzfTXspbmhaZzN/OzKdcI36c6YL0c=;
	b=sLYnJvEsWM/7LFUdNh4p6jZvH1DHriZuN6/EWG56vJt441IXKnGbr5qHsJ5v04GxThMU
	 RVVblCErxw4uOrJZmFma0fhH6wenGUucG73yw61CBt2IHhehLkiYwC/nWVo90pw4KPTts
	 l9dNCdEMaUhhR6hlrsZSj9iNBnXxcyWsMRGOp9JbbHWKRplot21h1fKAHGVUonHnXQOqN
	 R68vAOxfmlZNctGzQ6j81O13r82hv4tk4pSHQBGzU2o8MMUQ6mhhMtMSNb6a0+fRxd9pV
	 M8ZiFN3uZZ5pFrY3zGD3clUn6aVzrogI4wQ2jWoFRhzUz379AMWtm2ijlGn71XbriBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmQgnyZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3C8606A33B
	for <gfs2@lists.linux.dev>; Thu,  3 Dec 2026 03:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmQgnyZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787641F00898;
	Thu,  3 Dec 2026 03:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267806;
	bh=NCjqvJJlvYfFtixzfTXspbmhaZzN/OzKdcI36c6YL0c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XmQgnyZ5bi4b1JnYykeFAN4h365ankP/pLzLn98OzutQrM30D5tDFLbpwXStxSX+p
	 EofQGs3wvPTOS3QqHwJ+tYCgpQYtZ1IQlrZVDbX6uVi+NOyqlMBAjruJnOXdKqSaZE
	 2NVF2HIqQ8tjDnfOpw/bbMGQT1jd4TrEg9DylIoBD2rdzf6FryO4lJy1YhGTpeOJve
	 cxTZdPv6dxXWaXAw/LOHyqDJNMs71LJz8mnPT2CXh2DrP9QxBXdNjzfA9n4A1rvqK0
	 fWjJUNo+JuUndxCoiRxTHUUGDqSXhSj0ZrXoHSxHX/ewwN6FaWI59mUQyxL8Vg82vc
	 sP1nZlZxol10w==
Message-ID: <sashiko-outbox-247060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 13/22] dlm: Use PAGE_SIZE_MIN in the lowcomms
 buffer size build check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Eric Curtin" <eric.curtin@docker.com>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261202031533.1665444-14-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
 <20261202031533.1665444-14-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:16:46 +0000
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dlm: undeclared PAGE_SIZE_MIN in dlm_lowcomms_new_msg() breaks
  build
--

commit 1ca2ae409ec528bfd8e633f3c7f74b52c140b99e
Author: Eric Curtin <eric.curtin@docker.com>

dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check

This commit replaces PAGE_SIZE with PAGE_SIZE_MIN in the BUILD_BUG_ON()
check in dlm_lowcomms_new_msg().

> diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
> index 3929b164dc0d4..d991a47d8392f 100644
> --- a/fs/dlm/lowcomms.c
> +++ b/fs/dlm/lowcomms.c
> @@ -1266,7 +1266,7 @@ struct dlm_msg *dlm_lowcomms_new_msg(int nodeid, in=
t len, char **ppc,
> =20
>  	if (len > DLM_MAX_SOCKET_BUFSIZE ||
>  	    len < sizeof(struct dlm_header)) {
> -		BUILD_BUG_ON(PAGE_SIZE < DLM_MAX_SOCKET_BUFSIZE);
> +		BUILD_BUG_ON(PAGE_SIZE_MIN < DLM_MAX_SOCKET_BUFSIZE);

[Severity: High]
Does this break the build when CONFIG_DLM is enabled?  PAGE_SIZE_MIN is not
defined in include/vdso/page.h or anywhere else in the tree, causing a
compile failure with an undeclared identifier error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031533.1665=
444-1-ericcurtin17@gmail.com?part=3D13
