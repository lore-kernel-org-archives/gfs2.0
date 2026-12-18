Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573704;
	b=pwMGnGKSSDEo7/U395qwQUWScVraEs8xsUNBPiPsZfa3+TxlLGT0ZSvCPkJyHuWY5pGG
	 2Px5PSRz0uK8UP4rbUILfpMifeONQq5hMl1xuWsv5wapsg8R8WWK1ZpserQKVQ7Y12Gjv
	 ZcmaFDeQBoSyKUGj33BudOK5jyt8BRKUwoP3r06mAF/FAujvaRQNfNqzakTb7cL/tHpJB
	 WxPcm1EMSRqtjYuweU1CYtafGKV+1zlv1aaSt2fmNv9Ajq8hJPHDla2R2QD7XocMJb+m/
	 H3uDarSl4e7/QF17M9CcN5ui1s9O4gXP628GeWqmYmv5pMKaL7Rjlc2RCWstxh7SxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkYvHWp891PWcuDfPERChc0A1cAsnjO7VzvLmDwhMrc=;
	b=qrJ9xzjNP4sEAnkSIRjRADkwgpy8HE2iAfV+9WmI/SiVNyfX5c3g6M7ttgLeISMZZQQB
	 1x0aYdx7FRemp78wxtSJZum2gJaRdHYh/KH4ee1aITCfbgr74JWVG6JJJJP+atkyxEEna
	 7IcnRkEvx74Y/18p0V6Xm8SEtYcPRcY9+V1wxtGQjywFKtJqTnoff8PVguKf8UmiVrmw4
	 qOtK9UL4DmGjJtXBlapCfrwAKezKfPgGGnVHhrl5Xy5gj0HNmwRTrzcpR6n6HeB0bSp3G
	 Wh+92ENbJDxNHpCoYzK5UjdRyKbY4x94qfN98v23WQGcvNTskFagsnYT7yqbGSm6OiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jjFpo90/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89EB606A31D
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 06:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjFpo90/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357E71F000D9;
	Fri, 18 Dec 2026 06:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573704;
	bh=qkYvHWp891PWcuDfPERChc0A1cAsnjO7VzvLmDwhMrc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jjFpo90/bnQkuC2zU/tNwod2XxZkTUTiSHO3gusc1Arcd1QuatXDxE23CkNxtIy7A
	 gQRbnAKEGYWDPP7RVlwfte2Njhtuc14PHCvApkrmsqzM71tZ1pi3Wj2o/Poi9NPUdv
	 IcsX0FgffWjIJlt4s3Ocfk3zQXrPeCtZkED8Yo2WC/lT3w7Y12wbxncNuOaeCoRJi3
	 QHwCTRge2yxPCCmKEVn7cKMxVNh0DvQYXCQ8fIW8GXK/XvbhTIazTGSwnfDmuN00Uh
	 SUlmbBfwLfC4qqDyxK42eGzxXCEaSTs47KzvjUY+MYuKXN3jaU96/XUM02b1a4ROEU
	 JGSjflw29Mcqg==
Message-ID: <sashiko-outbox-276799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] gfs2: avoid infinite retry on inode hash
 collision in gfs2_create_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261218054520.84792-2-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
 <20261218054520.84792-2-r772577952@gmail.com>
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
Date: Fri, 18 Dec 2026 06:01:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
  livelock
- [Medium] gfs2: find_inode_nowait() in gfs2_alloc_blocks() adds global
  hash lock
--

commit 188e57453d3603946f14521989171c158264e2e6
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode

This commit checks the inode hash table via find_inode_nowait() in
gfs2_alloc_blocks() before allocating a dinode block, yields with
cond_resched() on -EBUSY retries in gfs2_create_inode(), and defers
canceling delete work and setting gl_no_formal_ino on the iopen glock
until insert_inode_locked4() succeeds.

> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 75fb1a0c91425..b8a06007e62e4 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c

[ ... ]

> @@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, str=
uct dentry *dentry,
>  	error =3D gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE,=
 &io_gl);
>  	if (error)
>  		goto fail_dealloc_inode;
> -	gfs2_cancel_delete_work(io_gl);
> -	io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> =20
>  retry:
>  	error =3D insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_=
no_addr);
> -	if (error =3D=3D -EBUSY)
> +	if (error =3D=3D -EBUSY) {
> +		cond_resched();
>  		goto retry;
> +	}

[Severity: High]
Can gfs2_create_inode() still spin forever on -EBUSY despite the
gfs2_inode_in_cache() check in gfs2_alloc_blocks()?

gfs2_inode_in_cache() runs before gfs2_alloc_extent() marks the block
GFS2_BLKST_DINODE and before alloc_dinode() drops the resource group
glock, leaving a window before insert_inode_locked4() runs:

CPU0                              CPU1
gfs2_create_inode()
  alloc_dinode()
    gfs2_alloc_blocks()
      gfs2_inode_in_cache()
      gfs2_alloc_extent()
    gfs2_inplace_release()
                                  gfs2_get_dentry()
                                    gfs2_lookup_by_inum(...)
                                      unlock_new_inode()
  insert_inode_locked4()          <-- -EBUSY, spins forever

Even on a healthy NFS-exported filesystem, a stale filehandle for a
previously unlinked dinode (whose unzeroed block still holds the old
formal inode number and non-zero link count after glock eviction or
remount) can win this race and leave a live cached inode at ip->i_no_addr.

gfs2_inode_in_cache_match() also skips inodes already hashed with I_NEW
set, so an in-progress lookup can pass the check and unlock a live inode.

Because gfs2_create_inode() holds inode_lock(dir) and the exclusive
directory glock across the loop, operations on the parent directory hang
indefinitely, while each retry's find_inode() and iput(old) keep
I_REFERENCED set and prevent LRU reclaim.

Since inode_insert5() already waits on I_NEW and I_FREEING | I_WILL_FREE
and retries internally when a colliding lookup fails, could
gfs2_create_inode() detect or bound persistent -EBUSY collisions and
abort instead of looping forever?

> diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
> index 3ac751eea0550..a775d7fdac5bb 100644
> --- a/fs/gfs2/rgrp.c
> +++ b/fs/gfs2/rgrp.c

[ ... ]

> +static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
> +{
> +	bool found =3D false;
> +
> +	find_inode_nowait(sb, no_addr, gfs2_inode_in_cache_match, &found);
> +	return found;
> +}

[ ... ]

> @@ -2451,8 +2478,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *=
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

[Severity: Medium]
Does calling find_inode_nowait() in gfs2_alloc_blocks() introduce
unnecessary contention on the global inode_hash_lock?

Every dinode creation now takes the kernel-wide inode_hash_lock twice
(here and in insert_inode_locked4()), and takes it here while holding
rgrp_lock_local(rbm.rgd) and an active journal transaction, extending
resource group mutex hold times and delaying log flushes.

Because gfs2_inode_in_cache() only probes for existence and GFS2 inodes
are RCU-freed, could it use lockless find_inode_rcu() under
rcu_read_lock() instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054520.8479=
2-1-r772577952@gmail.com?part=3D1
