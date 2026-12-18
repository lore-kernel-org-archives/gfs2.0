Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583519;
	b=NxbfGspsDwOoaVhxm4K9SscnC7XTNRQoKf1a711BQY5BAUri5bpYFh16CiuBWo7iOoA2
	 A4tO029Ulbl/bm7v9XBlraktNiYrCmnDBT0SgGhAZC+a8JxU+8S0ZWTN1J0SOmaQcXYoQ
	 bd4jwnpj0LilPbym4VhvFJTdXlT7MaUxruILo/1wgZKm0ef4JjWvFHRuj+rIMQSAtLa03
	 KKUXQHgVtbqCuE+eDk4gOa3Bxp2PeI72wb+y6aQxlpvadzS3wLoXzDwexm37k3kV7iIj5
	 PGkKKtoHb5oUy2t1+YsYSPRxMiEfYP0OOF8CWX6s+MZ6YJSJKHFqsyD+H3RjLW8v8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5ec5toiJTHlNT/cJO7QLwWrJvQ8+gB3sJmVZB7lnzKM=;
	b=cxemMDI9lRQWDYdw10P1LjA+if1PYi0LZmGSNjWXszuCSdiWW9XWaQiHnXza0p2Ew/T2
	 4VB/TrurhJFTUjHATbzv9Ku7ZyK8tF16O1D1haAkgtMKBpyVGH3i7a1wkt79wTbo6Tk5M
	 f//hSG3d/6YTeCaY67hpv2QbtRsq6bfSkMUSBPiFdIpluWQquEEmE3gTkKY1HWFrmA4NI
	 S2dg3Ck2kZGEp+5+T/W1izqyIDjaEKwAuZCrywd0u1DSUluSGoulBoySjQFfTLzGau0WV
	 V5YZU6IceKOohaLWpHPaDk4icx8FBLYtYJ047wofJSeT5n6APz5j7KDRcd8/Wtcy/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B37FwUQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE564606A334
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B37FwUQZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CDC81F000D9;
	Fri, 18 Dec 2026 08:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583519;
	bh=5ec5toiJTHlNT/cJO7QLwWrJvQ8+gB3sJmVZB7lnzKM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=B37FwUQZCmUCkMm1gnhjns48DSfem/ZmTL9/jIx7ukUpl80X5oV3WhkDP4/eQN53O
	 jLwb4ypqcgKj4WZK7fpjHGLDDPsCRf8sRY/dAMizfP4kpf8OuafobiCc9+x55SLjoi
	 cRNYIGXSEOJTgLxY6QHTZDA/BDiat1CeLfoQ3O8vE5Q5yVYF79RaR9z7u3VRtwtyJP
	 tYqAL8ms6+WH8/ZR2Tj3Wp4Cq6qRlSekx2oQ0//oIyC6wxF2RlUCO17zVtQ8NweBkG
	 js5hfrwXxZ45aJpyr+1lxVtDkS+Do/WQs2akEjOMn8ytCBia5nJX/DdBoopzt598Zq
	 RHnpOhYtLBtMg==
Message-ID: <sashiko-outbox-277025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash
 collision in gfs2_create_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261218083232.251194-2-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
 <20261218083232.251194-2-r772577952@gmail.com>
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
Date: Fri, 18 Dec 2026 08:45:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gfs2: gfs2_inode_in_cache() TOCTOU and I_NEW skip leave -EBUSY
  livelock
--

commit 1cf564744ec675f64e3808b30ba0dea662fc016c
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode

This commit checks the inode cache with find_inode_rcu() in
gfs2_alloc_blocks() before allocating a dinode block, yields with
cond_resched() on -EBUSY retries in gfs2_create_inode(), and defers
canceling delete work and setting gl_no_formal_ino until
insert_inode_locked4() succeeds.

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
>  	if (error)
>  		goto fail_gunlock2;
> =20
> +	gfs2_cancel_delete_work(io_gl);
> +	io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> +
>  	error =3D gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
>  				   &ip->i_iopen_gh);
>  	if (error)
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
> +
> +static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
> +{
> +	bool found;
> +
> +	rcu_read_lock();
> +	found =3D find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
> +			       &no_addr) !=3D NULL;
> +	rcu_read_unlock();
> +	return found;
> +}
> +
>  /**
>   * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dino=
de
>   * @ip: the inode to allocate the block for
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
>  	rbm.rgd->rd_last_alloc =3D block - rbm.rgd->rd_data0;
>  	if (!dinode) {
>  		ip->i_goal =3D block + *nblocks - 1;

[Severity: High]
Can gfs2_create_inode() still livelock on -EBUSY despite the pre-allocation
gfs2_inode_in_cache() check?

alloc_dinode() marks the block GFS2_BLKST_DINODE and drops the resource
group glock in gfs2_inplace_release() before gfs2_create_inode() calls
insert_inode_locked4().  On a corrupt image where an uncached dinode block
is marked free, a concurrent lookup can hash a live inode in that window:

CPU0                                 CPU1
gfs2_create_inode()
  alloc_dinode()
    gfs2_alloc_blocks()
      gfs2_inode_in_cache() -> false
      gfs2_alloc_extent()
    gfs2_inplace_release()
                                     gfs2_dir_search()
                                       gfs2_inode_lookup()
                                         unlock_new_inode()
  insert_inode_locked4() -> -EBUSY
  cond_resched(); goto retry;        <-- spins forever

gfs2_inode_in_cache_test() also skips inodes with I_NEW set, so a lookup
already in progress passes the check and then unlocks a live inode before
insert_inode_locked4() runs.

Even on a healthy NFS-exported filesystem, a stale filehandle lookup via
gfs2_get_dentry() -> gfs2_lookup_by_inum() can race after alloc_dinode()
sets GFS2_BLKST_DINODE and before init_dinode() overwrites the old dinode.

Because the retry loop in gfs2_create_inode() remains unbounded, any live
collision spins forever while holding inode_lock(dir) and the exclusive
directory glock, hanging all operations on the parent directory; each retry
also refreshes I_REFERENCED and cond_resched() hides soft-lockup warnings.

Since inode_insert5() already waits on I_NEW and retries internally when a
failing lookup unhashes the inode (and find_inode() waits on I_FREEING |
I_WILL_FREE), handling a persistent -EBUSY directly in gfs2_create_inode()
without deallocating the colliding block would avoid the livelock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218083232.2511=
94-1-r772577952@gmail.com?part=3D1
