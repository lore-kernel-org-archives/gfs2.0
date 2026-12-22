Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921673;
	b=c616+DTYAYHKtSfSttuWtYXaT8/xqgxfxxETljLHdTk8rUsmz+5leiQ65aKZ08eAcULJ
	 odMFCoP7z4zO4kOnN+c0HfMtj1uWVGhgB6Vx8kndysJelZ89Wz2q9s9mr1wrdTc/hHIZ9
	 aJR+iVX9wkIkxr1fzNlYHXX6Tl0FSKg2it0sp2/MgB+lbfvrWgW4WQcRXQm72vpEoojsR
	 Up+vFhrOsI078ahca1XElohfvTMYE2Vjbjkmky0xCIIeOBZu6hxb4xR2CdxNEJnynPQSB
	 Yk6hFuqxJQXLl1JhOnx6HpgkMdvZ+l05GbUM/G5m2cORgn6xm7HWOfs6nya2Mzn1vOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g1hkMR61zuXycwtbyS0NA6bd4vIDswBE33xdEbWjp90=;
	b=klY9c++r4Qr+yf77rY4Cun7DVPy3WrAjKnWgSvqJKTxcO0DvIE+vp+8yJVgkwIcRArPy
	 P29N1MArYtBkJSyJx7pW1wa/1lkYauzA77WC8yhKdK+vn/0lbIw4G6cgMDwmzhcGcwywe
	 KjRnBwm4wSmy0j+r6bVJTeWiNqdy50G6LAWgy2ZcKKRN5j/A0fZj50I9u5lyN2wH8I3xx
	 8q6TQs7as0pvYbKMIgYmN5vLpyIwKjcQUq+Fn/6IaP3pCdz1/U7114f1DfwqKwAb6/vcq
	 jY6y1wP7i07AGKIZApz51M4l9iFujE8ujizw+GO5yWk2O501m2R8YUErzj4l1UNrBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j9BYv/mf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1E4606A31A
	for <gfs2@lists.linux.dev>; Tue, 22 Dec 2026 06:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9BYv/mf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 638FA1F000D9;
	Tue, 22 Dec 2026 06:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921673;
	bh=g1hkMR61zuXycwtbyS0NA6bd4vIDswBE33xdEbWjp90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j9BYv/mf1AMfhFHeQZSSApyR9OJDu9/WwpEo3u8v/ltmQLts3nlC2qf5NMfX60ErR
	 7yDG0Vkd2APhU3B/yvPA6kTqRvrk26/1pf7yBVUbegbOQhdMM/gD77yyy4QW2Yqag6
	 ly9EsvTVlkiGs7SKbz7xTg0ucuvY1SZE34XQlu3RwLCdtGkqrozRvRhmZcygpNojU7
	 JhMtuWAIaQzuyAQUc72cOd6Fxyt2t+LanolS4yHp7WLphxXBCPD5TDgrG9isfKCfnE
	 ESsar5McLd0GvPUwLchuGyzNTsnz7UomXedL/DV4qGw1RF/HCR8UEaQPA3WuyMrHx2
	 ++7XCpwOFBVxQ==
Message-ID: <sashiko-outbox-283868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: detect cycles in directory leaf chains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, gfs2@lists.linux.dev
Cc: agruenba@redhat.com
In-Reply-To: <20261222063043.1681705-1-shawnq1@163.com>
References: <20261222063043.1681705-1-shawnq1@163.com>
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
Date: Tue, 22 Dec 2026 06:41:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gfs2: use-after-free of released buffer_head in
  leaf_dealloc() on leaf cycles
--

commit 40fbe81bc00dc3b6f74ccc25212af4e63c1d04ef
Author: Shawn Shao <shawnq1@163.com>

gfs2: detect cycles in directory leaf chains

This commit adds Brent's cycle detection algorithm to GFS2 directory leaf
chain traversals so malformed leaf cycles return -EIO instead of looping
indefinitely.

> diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
> index 89a52b07a0460..21dac3abec9e5 100644
> --- a/fs/gfs2/dir.c
> +++ b/fs/gfs2/dir.c

[ ... ]

> @@ -2023,6 +2075,7 @@ static int leaf_dealloc(struct gfs2_inode *dip, u32=
 index, u32 len,
> =20
>  	/*  Count the number of leaves  */
>  	bh =3D leaf_bh;
> +	gfs2_leaf_chain_init(&chain, leaf_no);
> =20
>  	for (blk =3D leaf_no; blk; blk =3D nblk) {
>  		if (blk !=3D leaf_no) {
> @@ -2037,6 +2090,9 @@ static int leaf_dealloc(struct gfs2_inode *dip, u32=
 index, u32 len,
> =20
>  		gfs2_rlist_add(dip, &rlist, blk);
>  		l_blocks++;
> +		error =3D gfs2_leaf_chain_check(dip, &chain, nblk);
> +		if (error)
> +			goto out_rlist;
>  	}
> =20
>  	gfs2_rlist_alloc(&rlist, LM_ST_EXCLUSIVE, LM_FLAG_NODE_SCOPE);

[Severity: Medium]
Can this dereference a released buffer_head when a leaf cycle returns to
leaf_no?

Because chain->power starts at 1, gfs2_leaf_chain_check() moves
chain->checkpoint off leaf_no on the first step.  On a cycle of length 2
or more (such as leaf_no -> B -> leaf_no), the second iteration overwrites
bh via get_leaf() and calls brelse(bh), then allows returning to leaf_no.

On the next iteration, blk =3D=3D leaf_no skips get_leaf() without resetting
bh =3D leaf_bh, so bh->b_data reads from B's released buffer_head.  Under
reclaim this is a use-after-free, and if reused memory has zero at lf_next,
pass 1 exits into the second loop, which loops forever freeing blocks.

Resetting bh =3D leaf_bh when blk =3D=3D leaf_no (or tracking the first
iteration instead of testing blk !=3D leaf_no) would avoid reusing the
released buffer_head.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222063043.1681=
705-1-shawnq1@163.com?part=3D1
