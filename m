Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323248;
	b=qF7o89b01syl1wnwL//wiqU3fDc3WZKR3XSa+E3dAKExv4BZ2D/PDGpmczY/Uf3E+1w0
	 QeqwhhopTP2Uf2FKExlmkFRd1s3r/6iP2uMLQuxcrxtZiC9e0hBlrxLBGtiZW28ATYFFi
	 +BjYDrVc5iyOecKjoXPwSdnG1zmYdrLXKkkNfNx5prdnNo6sECoULTq96PE/p1xq5vv3A
	 r9ziIGP4YUVdpn1w4vOc24CMPfltR4WukyClcJ/+ky2b8qeAkdK8cLi2A6K86Pp/m/zSk
	 yGPVPRPzymCMWXwfQAa689t5KK3aELDzwVsRZ2C5man3JICvjkMvS4wS9d8ikbPOJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6lZ70EAmXcjBapRmZzCZjjJ7avP3ZZ5Luz6Jv4lxXYM=;
	b=D0YfH8JEZmBg1KpPV0f9OMWkkt2K0+v48yQw2rynYBlWWwpvV1X+330IWLotjSmWF5Sr
	 6WPQ6HhWReDc6X++AFSRKNDFgsixwWN53crzZEi0aNmQbwOwdI/CJThyllsO1F+xJGY81
	 NqRISwtFB4AVrEkLYcfArmLyW6xD1YadM9UaS4l9nKD+fgiki+62wfaZli3fE/WpxhmHQ
	 ASDYwbhCHt3DP39oW5IEFV/wlFMtgb3Omh5lueD6WUhHaeiPm5CoHxEndy4STMpMW8sQ8
	 o93Nk+SeOUPsXrOarHgjlyKb6hJyds/Ede3hcu6rtFwkKXKJqXUjRLk6YUBK10mAHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1qVthjW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBF6606A31D
	for <gfs2@lists.linux.dev>; Tue, 15 Dec 2026 08:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1qVthjW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 457901F00936;
	Tue, 15 Dec 2026 08:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323248;
	bh=6lZ70EAmXcjBapRmZzCZjjJ7avP3ZZ5Luz6Jv4lxXYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1qVthjWwVVI0X5oRvBxmS9AOyStBwuwLmmB73ZTPk+k+CFf+VyWo8WDMGN89sOYd
	 whUhbsTRQyFopNrP5irc8ilm9j8AyZ+deew1b8GuR9hU4FYXAOhwz5/d4A9LbWmMPh
	 yIPd9z0p2SnySEOknUZKyo6bXY2WIa4Ayc6cb70vkBT05kQlBGVdHG7/YtkELfXwUa
	 6nPAiqRn/LR32U3+ZadVRSqB+/PmdnbOBAiAJ9FD93lNNYbGb5HrriUookik6WCCMC
	 fCcHrI+J8ww0HAlbczt/zHO2GUa2Q9vkkKVqcfaKuiz3Aywp9wh2tagw+N4rnlAh90
	 QrMhSoQOdjf1Q==
Message-ID: <sashiko-outbox-270206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: fix memory leak triggered by fsconfig()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Andreas Gruenbacher" <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, lvc-project@linuxtesting.org
In-Reply-To: <20261215081717.1779893-1-dmantipov@yandex.ru>
References: <20261215081717.1779893-1-dmantipov@yandex.ru>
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
Date: Tue, 15 Dec 2026 08:27:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gfs2: redundant SB_RDONLY mask check and inaccurate commit
  message
--

commit f4566fe64aa4aef591f019752ce4b0e1d18c512c
Author: Dmitry Antipov <dmantipov@yandex.ru>

gfs2: fix memory leak triggered by fsconfig()

This commit guards the read-only state transition in gfs2_reconfigure()
with a check on fc->sb_flags_mask & SB_RDONLY.

> diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
> index de6c03893eedd..5a943690e9edf 100644
> --- a/fs/gfs2/ops_fstype.c
> +++ b/fs/gfs2/ops_fstype.c
> @@ -1589,7 +1589,8 @@ static int gfs2_reconfigure(struct fs_context *fc)
>  	if (oldargs->ar_spectator)
>  		fc->sb_flags |=3D SB_RDONLY;
> =20
> -	if ((sb->s_flags ^ fc->sb_flags) & SB_RDONLY) {
> +	if ((fc->sb_flags_mask & SB_RDONLY) &&
> +	    ((sb->s_flags ^ fc->sb_flags) & SB_RDONLY)) {
>  		if (fc->sb_flags & SB_RDONLY) {
>  			gfs2_make_fs_ro(sdp);
>  		} else {

[Severity: Medium]
Is this fc->sb_flags_mask check redundant on mainline?

Commit ef2e49a8aee0 ("super: keep the read-only state if a
reconfiguration doesn't change it") already copies sb->s_flags & SB_RDONLY
into fc->sb_flags in reconfigure_super() whenever SB_RDONLY is not set in
fc->sb_flags_mask.

Spectator mounts also have SB_RDONLY set in sb->s_flags from
gfs2_fill_super(), so (sb->s_flags ^ fc->sb_flags) & SB_RDONLY is already
zero when SB_RDONLY is absent from fc->sb_flags_mask.

Because of that, the leak described in the commit message does not occur
on this tree; backporting that commit to 6.12.y would fix it there
instead.  The commit message also misnames fc->sb_flags_mask as
fc_flags_mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081717.1779=
893-1-dmantipov@yandex.ru?part=3D1
