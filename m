Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560201;
	b=tfCQY6lMtgWfSpXVk6uqfFTTHohyeugogZ6ek0s1M86G/hwh1QVWpT7WuWBGemHRIWJF
	 R8uWbHOg7YiJ0CJ2d7yaPAVGEXth9SKvOH1aMpHKT12kifcKxszKm0Gi1HwwTAfTzY6AD
	 yOaZ+duGzpTga/ZHPr+65suOE0Q6G05vDKyRsJz9EN4zlPr0ZrsKHN5qhwgrdHBYw60B9
	 5GZw7MK60krEU0LHWS+jJCp8wTDtRzssNH9rcTlAh069byb+2jhY43H8KrjLglxD3JnGa
	 wQZfDHzeLSeVUAkJ976MTNvFWVoFIimQMLg8bZm3zSisS0rTYjVAWrk/gPgmR32dEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4lMOiOmJp6rcTF3SVYYBocYuANmiSoU6PKpK5RSMrts=;
	b=23PrhauSqZ3r4ZDpSlLcRnZziBJe+irlnGiSjGdfJFoDLAKeOLOKgkQOojoR/k6wN3so
	 tley5XPx+9orgYZv1boy9300heOZiouWI/ICg7BbrwOqtFCw3f94sobZMc+GcwQeaJ+LS
	 MQugSicQ1yRlCKmm56LPVleKLo1oi1UVm2EYulpr5rx6LmZkQRXaTtdZSic2PUCeQ97A5
	 ylxsQ9rZBV1G/36eSwTpPbgcSsyVqbnpCgnX2UyX00gKajGhnc3t1C3bDDQFSRS+BN7gC
	 DXV0jT2Cxmpd6V4HrGQTam7TuryHJC0u3SOC/jQ4WpwbfRc1hdC/3EzAUif3GA7MJgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOxTkto3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A013606A31F
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOxTkto3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631BE1F0092B;
	Sun,  6 Dec 2026 12:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560200;
	bh=4lMOiOmJp6rcTF3SVYYBocYuANmiSoU6PKpK5RSMrts=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lOxTkto3Sv5ZzcxoDZjX4vEyrgEDHY7enanw9xGj67IbdF1VIT2M0P063oB0FPI6M
	 +A/78uGLeLSTvFl/qhMI9+lpAwqIZmKYLCyfWw8puq4k74AuuqFx4ACdNLaVPHP/Ur
	 +amM74LZkxxBOq0rgD7v9KXJUdh0F/jFQu9MRfKQQNDADR19mEFOGy02EgOtLZNhqQ
	 PDMh0FEdnlJ77e9+bzMxKc3EBNXbwpUGy5s/xicmi/cKahPtWJaddRZ4saa9d7vrSn
	 cIkC7e6feYy1Zhk3OyQ1cr8PdJAs+E3Ylxi0GvY36/wxodfND/maep8xnQolDD47OG
	 rU9923P7p58uQ==
Message-ID: <sashiko-outbox-252412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: validate quota inode mode and jdata flag at mount
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261206121333.492868-1-r772577952@gmail.com>
References: <20261206121333.492868-1-r772577952@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:29:59 +0000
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
- [Medium] gfs2: mount self-deadlock in init_inodes() when quota aliases
  sd_sc_inode
--

commit b600d928f284140275701992c4e8f818f7fa2b36
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: validate quota inode mode and jdata flag at mount time

This commit locks sdp->sd_quota_inode in init_inodes() during mount to
instantiate it and verify that it is a regular inode with GFS2_DIF_JDATA
set, rejecting corrupt images with -EINVAL.

> diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
> index 6ec47376aecf2..62375d367cce5 100644
> --- a/fs/gfs2/ops_fstype.c
> +++ b/fs/gfs2/ops_fstype.c

[ ... ]

> @@ -862,6 +863,20 @@ static int init_inodes(struct gfs2_sbd *sdp, int und=
o)
>  		fs_err(sdp, "can't get quota file inode: %d\n", error);
>  		goto fail_rindex;
>  	}
> +	error =3D gfs2_glock_nq_init(gfs2_inode_glock(sdp->sd_quota_inode),
> +				   LM_ST_SHARED, 0, &q_gh);
> +	if (error) {
> +		fs_err(sdp, "can't lock quota file inode: %d\n", error);
> +		goto fail_qinode;
> +	}

[Severity: Medium]
Can this deadlock mount if sdp->sd_quota_inode aliases sdp->sd_sc_inode?

Earlier in init_inodes(), init_journal() -> init_statfs() takes an exclusive
GL_NOPID holder (sdp->sd_sc_gh) on sdp->sd_sc_inode on non-spectator mounts
and keeps it held until unmount.  If a crafted image aliases master/quota to
per_node/statfs_change<jid>, gfs2_lookup_meta() returns sdp->sd_sc_inode.

Because sdp->sd_sc_gh has GL_NOPID and HIF_HOLDER set, pid_is_meaningful()
returns false and add_to_queue() enqueues q_gh instead of catching the
recursive lock.  may_grant() refuses LM_ST_SHARED under an exclusive holder,
so gfs2_glock_wait() hangs forever in TASK_UNINTERRUPTIBLE holding s_umount.

Rejecting sdp->sd_quota_inode =3D=3D sdp->sd_sc_inode with -EINVAL before
acquiring q_gh would avoid this self-deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206121333.4928=
68-1-r772577952@gmail.com?part=3D1
