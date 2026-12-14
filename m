Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215298;
	b=3xcCZbYK8wdcwGZ38vJx0gQbqhO36UeyAl1HpQe8gK2LDCrU2lUJPionuZLuIkaJFnf1
	 TQV7afrHaOF7ZdcMsI7mgptCSQul5G3JhshodhUkpb2i882MbY8Zztn4PbQ27u6mDvIIe
	 aaW5TVdXjCWV/wcAasyiiMrps9qSc9U4oRJFcuBIBJR3B75jW+lV4Sl3Jtqw/NIybpbPQ
	 l1P/7V3sKo1u/k+yhLCLUkO1uTydlR0jUk6Wsy2P4Ld8/e5KmTX4C56E+o50GyiU3FyII
	 OSswv/fSYwJyUYaFY3RYv9FMzi3xL18orMeDYybHL2c2TjvDCYUWGaUnXVA55xAIJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uwDSkBvbdv8KrnK8HaNnZH0pZBv5TUcLYeHu+ekYo4E=;
	b=fB1PmczllTkaRkxC9ACbWB0JyCt3bPLSEJOACc46F7XeAf1pqCBdU7+pwmS/2qw5D+Re
	 XPkgptzY3/JV2L9cPh4s+B+kKaJOuoGttoQ8hgz4yfHp/otbYuoQyx6SPZhTOgqmRQyAp
	 G4ZcfJQVvX+1vFbEdT6Vl/12qfpqftGCG1I3F6ZsMrjyYHjiUTdIr3fKklyPDByX9pv1B
	 KnBT+Ss7Y0qypvSwhWp6gRUt0KYstNPrLjT61C5WuQWyk5Rgou5RKJV6N5BWvVdMxCRJ8
	 o0jDScVwfiCbREs/x4Fr5M6QhkS/7S8cpywWpTE8gbwQskI2CSzPHRsbpSyvyBSEXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEFxg63z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AB1606A31D
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 02:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEFxg63z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 278EC1F00936;
	Mon, 14 Dec 2026 02:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797215298;
	bh=uwDSkBvbdv8KrnK8HaNnZH0pZBv5TUcLYeHu+ekYo4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cEFxg63zfS6tA7EiKC4RQrzwF9DLIylHrKhXI31v3gxzAiR7JMIms+mOYfR3/T5Z0
	 0advQvvPGs0k2oC5agBeUaQ/vCbfZ44mAeGVQTA5+7z/9xM6R4gnOXG648jjOfua2g
	 SLia8GY9Lh6RpvkiI8opynU69g3uo7vvoBiHShgVYFEJEU3LZRQg5oGE1c6WvhQwSN
	 grlLgLTHIk5mLAw953sS6oD0KbiG0Z7Rkn2Ce+9Ucxv1Yk2VCITCXfSQFqN9wDflOW
	 MjKxAksaUaPT7rx+blXx2u2YvjCuJfpOrnb7+3lUlZa5dz6KoIFeQ7Jmdni/HnX7DA
	 gHkd4Jg20FLbA==
Message-ID: <sashiko-outbox-267639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] dlm: change _dlm_master_lookup() len to unsigned
 int
Reply-To: sashiko-reviews@lists.linux.dev
To: xuehaolin@uniontech.com, aahringo@redhat.com, teigland@redhat.com
Cc: gfs2@lists.linux.dev
In-Reply-To: <20261214020849.550590-4-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
 <20261214020849.550590-4-xuehaolin@uniontech.com>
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
Date: Mon, 14 Dec 2026 02:28:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dlm: incorrect Fixes trailer citing e7fd41792fc0 instead of
  c04fecb4d9f7
--

commit a4d33f074bdd8decd7248f2ecebf2a15810b58ae
Author: xuehaolin <xuehaolin@uniontech.com>

> dlm: change _dlm_master_lookup() len to unsigned int
>
> The len parameter of _dlm_master_lookup() is derived from
> le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom)
> in receive_rcom_lookup().  If a short rcom message bypasses the
> midcomms length check, this subtraction produces a negative value
> (int), which passes the existing "len > DLM_RESNAME_MAXLEN" signed
> comparison and reaches jhash() as an approximately 4 GB unsigned
> length, triggering an out-of-bounds read.
>
> Change the len parameter of _dlm_master_lookup() and the public
> dlm_master_lookup() wrapper to unsigned int, and update the
> declaration in lock.h accordingly.  A negative value cast to
> unsigned int becomes a large positive number, which is caught by
> the existing "len > DLM_RESNAME_MAXLEN" check without needing an
> explicit "len < 0" guard.
>
> Suggested-by: Alexander Aring <aahringo@redhat.com>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
> Cc: stable@vger.kernel.org
> Signed-off-by: xuehaolin <xuehaolin@uniontech.com>

[Severity: Low]
Should the Fixes tag cite c04fecb4d9f7 ("dlm: use rsbtbl as resource
directory") instead of e7fd41792fc0 ("[DLM] The core of the DLM for
GFS2/CLVM")?

dlm_master_lookup() and its signed len > DLM_RESNAME_MAXLEN check before
jhash() did not exist in the initial DLM commit; they were introduced
later, so this should use:

  Fixes: c04fecb4d9f7 ("dlm: use rsbtbl as resource directory")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214020849.5505=
90-1-xuehaolin@uniontech.com?part=3D3
