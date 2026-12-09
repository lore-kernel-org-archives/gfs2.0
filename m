Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800911;
	b=rxh+b6S7CPV21nqFopKRzn6fdgNXDr4FawDiddLvC0UpS6UwV6Hjw5xc25MxaUvwxt4d
	 SWpZ5Loqk14C5cdXsWvdZXgfTntNUnDIcoG95t7D1qiOP8FBxnqTOFmMTXsxdUkO/b0Th
	 FnGp+mlrhUK1NUApDz/fI/X01B+HOnyuUtrwYpC1HNLvCx3fY9y3JE4E5uS0wgI5yJ6Iv
	 kX/AGKxWHB1a7d+hg9ghldUaXlToeyZd5FmR25qpIxK+3R1+G2H+q4nQI8eCvmBu19jO2
	 0jMH62nQC95iQJJm+Bb2xqVaXEh2kCKctbZ0GjvzTMkFx9JEMi49F4SocOvoGXKWAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=go1FSPzxKZtY3JD9eYZVZEf42th4fU/sb9Wcle9vK3U=;
	b=rOo5e/fm/5aeoRrXXQMX1hPpk0TCdttN9mZ/j1w/656a/8iuHApEWXrVH+HgD1xYYd7e
	 VvwpsHdShHed7UZgDOfoKA5ZSQsw2jiwyHiUxICWhAUhOQB5a59OrWn50WnXZwVGe4R6s
	 +VUuwI3IRQVEodm+tajcCBXmzCeNHCxN7l/90jW9D87Wh805OpZrLYe+O4pYral1U3vTu
	 ruETN+DwUw2lwcqdH4iUJRo1DwbYnFQgqQt1Ox0QE6vVawub+0ICdgFGWSUxReLEerl/m
	 IIinvzx6QY7nCy4MW42ToBmn81UTFM2sZKOTlPTfhyJzik6Asdl6yF+59OZuUYPcwjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNnQjVhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEAF606A680
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 07:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNnQjVhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451221F0092B;
	Wed,  9 Dec 2026 07:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800910;
	bh=go1FSPzxKZtY3JD9eYZVZEf42th4fU/sb9Wcle9vK3U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WNnQjVhm2gzZCBRgOzkkycVmQOBRwobeh1fMrFsZdL53s1ueGAYxVTptVk9NYosC1
	 vZ7dEKXtXUVpG5vSVmKTUcjP3D+gFJHPniTgFw1bbbTWUF3aujr2uSIJngfo9ZC2Ar
	 Ec2fJRHvAgRytvcCVlkuTvgWpXpmOyul9PpVWg3abNlBT4BGkrICuvCD4UGJO3+YW+
	 +1o26kNgxD9RzOsBQY5rajMCMU7ynC6binsXyqaiOMGxn/v5/rG4/xXlDzkty7HsW8
	 zIMi7cOdx726UH2Y+5RjRqc138go5rvaAQzpc3Fu025BU6mtAUlY5Gf9SifQXY3lrO
	 rxrikrNR8XB8Q==
Message-ID: <sashiko-outbox-258214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dlm: check the slot count of a status reply against
 its length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <8Wou33pbXLpsi12pXeaaT4Qu4pJC63XbLcIW@talkjune.com>
References: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
 <8Wou33pbXLpsi12pXeaaT4Qu4pJC63XbLcIW@talkjune.com>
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
Date: Wed, 09 Dec 2026 07:21:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dlm: dlm_slots_copy_in() mutates ls_generation before
  h_length check
--

commit 519a24afca0cfacbc8fa6654bd7d2ac452385404
Author: Mar Dominguez <mar@talkjune.com>

dlm: check the slot count of a status reply against its length

This patch adds a length check in dlm_slots_copy_in() to verify that
rf_num_slots fits within the status reply's h_length before iterating
over the slot entries.

> diff --git a/fs/dlm/member.c b/fs/dlm/member.c
> index 3a1c558ce9f6d..e1f6990bc02a4 100644
> --- a/fs/dlm/member.c
> +++ b/fs/dlm/member.c
[ ... ]
> @@ -118,6 +119,18 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
>  	if (!num_slots)
>  		return -1;
> =20
> +	/*
> +	 * ls_recover_buf holds the reply as received, h_length bytes of it.
> +	 * Every slot the reply claims must be inside the message.
> +	 */
> +	len =3D le16_to_cpu(rc->rc_header.h_length);
> +	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config) +
> +		  num_slots * sizeof(struct rcom_slot)) {
> +		log_error(ls, "%s num_slots %d too large for length %u",
> +			  __func__, num_slots, len);
> +		return -1;
> +	}

[Severity: Medium]
Can this leave ls->ls_generation overwritten when a malformed reply is
rejected?

Earlier in dlm_slots_copy_in(), ls->ls_generation is assigned from
rf->rf_generation before num_slots or h_length are validated.  Because
dlm_recover_members_wait() ignores the -1 return value, the corrupted
generation persists through recovery into dlm_lsop_recover_done().

If ls->ls_generation is zeroed, dlm_receive_message() also hits
WARN_ON_ONCE(!ls->ls_generation) and drops blocked lock messages.

Also, neither dlm_receive_rcom() nor check_rcom_config() checks that
h_length covers struct rcom_config.  A truncated reply reads zeroed
rf->rf_generation and rf->rf_num_slots from the tail of ls_recover_buf,
zeroes ls->ls_generation, and returns at !num_slots before this check.

Checking h_length against struct dlm_rcom plus struct rcom_config before
reading rf fields, and validating num_slots and the full slot-array
length before updating ls->ls_generation, would avoid mutating lockspace
state on rejected or truncated replies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/Alq1u0x0JkKRdSo2A6g=
zNMd0RPQozVJCBL3X@talkjune.com?part=3D1
