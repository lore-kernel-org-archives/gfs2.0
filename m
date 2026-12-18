Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604845;
	b=clERUnd4gL3ycubiEP1XC5xLhLC1eFa5nYhG4Ir+PHRBTecaHVjfazwaPl0h+m0UDKgu
	 U1jW48e2ce+MI2oX3v2bYf0+jDAdPqiK71y2KHDN35nmbtBayIjDlcXhHjnjp5mBm3LEe
	 Dzm8y8OlLbxSXiJ6GCrGA904xHRArsWvOMwtXVA9D/J8NTSVIjEmg7SwrWkoCDna23dBJ
	 vK8Goggns3kz/PiyGDgkJiLBosE3dtGfv3c/+bKEqwyVhqVOqd2JwIfLrEdzn1ZzNGGMe
	 soxkGqE7aOYZFDcFtJyToFACLRX59bsXk+H6YMPd8JWukDPeFAyVIHdN1C+Ry33kU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=feu+6fVM+Tdqhqy2bjHyvEW+OQ5cxYjvNC8TwfS33zE=;
	b=NtbP46q2igP268K+rHTdZu7kV9bU544fxBRb1UuwlyEs+iMkfLb5fAm/KBJn1PoCabyR
	 NEI0dnxmwSFT22aJ5q5a8NfcPpoSmuvW/Ss3Ofgc7IviT5uag/h74CK1HGo69O7kE3Dpl
	 AahbR+Ry2Za6k/6VNZFe2ekwKKYT3ATIXpC6/YiB94QdxEua+ZeBH3PGRok/PBip4WRR9
	 0fP8usGizMfAESaZ2xxIBOmvJJ9DIaD6CaMD+Ob0Xdo9dqw6NS4ESz/7I1yD21QUrn/xs
	 FYTEiBZQYwJT5gGQj9VVBN+8aBtlU+O269PaArb4fmaGrRyFtSoikUoIpX8GaztFoMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exe1C+Fy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F23A606A331
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 14:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exe1C+Fy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0C61F000DB;
	Fri, 18 Dec 2026 14:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604845;
	bh=feu+6fVM+Tdqhqy2bjHyvEW+OQ5cxYjvNC8TwfS33zE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Exe1C+FyqCOU+jxoDV2Bhb40yXdY8cuvdz0NGo8TPNjZVmWgCtlmx75FDif2c9+C7
	 zOM5gMydN/EfiJd5yZR+0gbxe+U20g4t4jrXY4NCUbhxY4Gdu9PiDXaENyKlwTSQc+
	 avQd1cF72VKU8ERyfxVM1UzhR8x7i2gdB85g1OCDjEBcDTbRQmiekBbltzGRG3E1gL
	 KqwSl6MuicVm72b72NxOA3yOrisOPxVgOAoRjVI3Ch/hpkfJi/Fa8Ll8hRQgNu51LJ
	 WINn/iwkz39mezTvHl52LLBKk/Rr6gtHWblJDG6hCopVjuFbICjZOfh6WbZAYdlL9p
	 wp/n4Yqnh2cgw==
Message-ID: <sashiko-outbox-277950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] gfs2: avoid infinite retry on inode hash collision
 in gfs2_create_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261218142648.396382-1-r772577952@gmail.com>
References: <20261218142648.396382-1-r772577952@gmail.com>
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
Date: Fri, 18 Dec 2026 14:40:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
  livelock
- [Low] gfs2: data race on i_no_addr in gfs2_inode_in_cache_test()
--

commit f0d7c52e3d88a1cf4c0e776e0ee06e2e85b5cb0b
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode

This commit adds a lockless inode cache check in gfs2_alloc_blocks() before
allocating a dinode block, failing via rgrp_error on a live collision.  It
also defers gfs2_cancel_delete_work() and gl_no_formal_ino setup until after
insert_inode_locked4() succeeds, and adds cond_resched() on -EBUSY retries.

> diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> index 3ac751eea0550..0aed7f614d0ba 100644
> --- a/fs/gfs2/rgrp.c
> +++ b/fs/gfs2/rgrp.c

[ ... ]

> @@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *=
rbm,
>  	}
>  }
> =20
> +static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
> +{
> +	u64 no_addr =3D *(u64 *)data;
> +	bool live;
> +
> +	if (GFS2_I(inode)->i_no_addr !=3D no_addr)
> +		return 0;
> +
> +	spin_lock(&inode->i_lock);
> +	live =3D !inode_unhashed(inode) &&
> +	       !(inode_state_read(inode) &
> +		 (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
> +	spin_unlock(&inode->i_lock);
> +	return live;
> +}

[Severity: Low]
Can the unlocked read of GFS2_I(inode)->i_no_addr race with
gfs2_create_inode() clearing ip->i_no_addr on error?

find_inode_rcu() walks the hash bucket under rcu_read_lock() without taking
inode->i_lock.  On error after insert_inode_locked4(), gfs2_create_inode()
frees the dinode block and clears ip->i_no_addr without inode->i_lock before
iget_failed() unhashes the inode:

CPU0                           CPU1
gfs2_create_inode()
  insert_inode_locked4()
  ... -> fail_dealloc_inode:
  gfs2_dinode_dealloc(ip)
                               gfs2_alloc_blocks()
                                 find_inode_rcu()
  ip->i_no_addr =3D 0;               gfs2_inode_in_cache_test()
                                     GFS2_I(inode)->i_no_addr  <-- data race
  iget_failed(inode)

This triggers a KCSAN data race (and a possible torn 64-bit load on 32-bit),
violating find_inode_rcu()'s requirement to take inode->i_lock and check
i_state first.  Moving the i_no_addr check after the i_state check under
inode->i_lock avoids the race, as i_no_addr is immutable once live.

[ ... ]

> @@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *=
bn, unsigned int *nblocks,
>  		goto rgrp_error;
>  	}
> =20
> -	gfs2_alloc_extent(&rbm, dinode, nblocks);
>  	block =3D gfs2_rbm_to_block(&rbm);
> +	if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
> +		fs_warn(sdp, "dinode block %llu already in inode cache\n",
> +			(unsigned long long)block);
> +		goto rgrp_error;
> +	}
> +
> +	gfs2_alloc_extent(&rbm, dinode, nblocks);

[Severity: High]
Does this pre-allocation check still leave gfs2_create_inode() vulnerable to
an infinite -EBUSY livelock?

After gfs2_alloc_extent() marks the block GFS2_BLKST_DINODE, alloc_dinode()
drops the resource group glock before gfs2_create_inode() inserts the inode
or initializes the dinode.  Even on a healthy NFS-exported filesystem, a
concurrent filehandle lookup can unlock a live inode in that window:

CPU0                              CPU1
gfs2_create_inode()
  alloc_dinode()
    gfs2_alloc_blocks()
      gfs2_inode_in_cache() -> 0
      gfs2_alloc_extent()
    gfs2_inplace_release()
                                  gfs2_get_dentry()
                                    gfs2_lookup_by_inum()
                                      gfs2_inode_lookup()
                                        unlock_new_inode()
  insert_inode_locked4()
    -> -EBUSY  <-- spins forever

Once the block is marked GFS2_BLKST_DINODE and the LVB has been cleared by
glock eviction or remount, gfs2_get_dentry() passes gfs2_check_blk_type(),
reads the unzeroed old dinode, and calls unlock_new_inode() before checking
no_formal_ino, leaving the inode live on the LRU even on -ESTALE.

On a corrupt bitmap, gfs2_inode_in_cache_test() also skips I_NEW and
I_CREATING inodes, so an already-hashed concurrent gfs2_inode_lookup() from
gfs2_dir_search() passes the check and unlocks a live inode before
insert_inode_locked4() runs.

gfs2_create_inode() then loops forever on -EBUSY while holding
inode_lock(dir) and the exclusive directory glock, hanging the parent
directory and blocking unmount.  cond_resched() hides soft-lockup warnings,
and repeated iput() keeps I_REFERENCED set so the LRU cannot reclaim it.

Since inode_insert5() already waits on I_NEW and retries after
iget_failed(), gfs2_create_inode() needs to handle a persistent live -EBUSY
collision directly rather than retrying indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218142648.3963=
82-1-r772577952@gmail.com?part=3D1
