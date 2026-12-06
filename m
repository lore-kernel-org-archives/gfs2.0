Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559435;
	b=TYLJs8HspiuBhB8GxrY/8DvA5usXtoSOStIEjMPg6dholbDEvaaCcI0is6sMZl4m6vDa
	 XPhn3K/hxfoFTbVV7nMBRwq7KlQPv9Frxrrd7b+apAwZErkgzMa+dDMoYswJfgh2kWsop
	 zkPDKlf2bsNCd2RWayj2bgXvVhOPZeqUJ02UoMg6PRmtAY3n9WTsjzodSuwpWybBb6HDC
	 hn4aFvJr+HhUwZhHvaoAEGoZcD/F/eBL6aLGvB7kkdYBAcfKeKFWofuXg5Hrq677yxmWo
	 WMJ4BfiaBycl2s9ofji+xPET6etIUk6UfXqiJ3MohnvW2wR/oTLXnZJ98r+o6sYU61Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2lClF3+e0GOmR+oFxEDOyFEw7fVB8I/dD3HGlT5bH0c=;
	b=gK3bX80NtutkbiUmlX7JZim3JD99gULULw5b5sMlcYSpQwOZDGyi8sgv3biIKGe0AUmp
	 SkfUI35/ykKeXSLveKmfMuYkrWV+OITUoJZTqfY7GZTAuWlYVc0wPUZvaJDT0LqDrpNVR
	 6qWfMqbaV6QvYiU4D52lSnXd7hf7ULNbXvPeVyRDFkWY1XefVJ3at/CVhMOf4QIk4uCdC
	 0JdJVJM1F1iejPQsk2tsoOkqcfQZDVtr1WevdaIMRQAZbTKA99OoYNnOdi3WQ/+CLvcBY
	 C2Dl3/QnGcoYtU++h9Y4kq/9Xj76LvUs3JR4TJFyIN38AiTCfybuPUv1lo3yK6hd3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqPy1jja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ED9606A321
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqPy1jja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059631F00A10;
	Sun,  6 Dec 2026 12:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559435;
	bh=2lClF3+e0GOmR+oFxEDOyFEw7fVB8I/dD3HGlT5bH0c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WqPy1jjayN93K2drbFaDRRHJirWs9YfPt1KftiANFGBHynfvh2KWMgIHTRR+RHTZE
	 0U6gwpHvPpa+ctPU8rf/YqX77mnTQ8d7UvODeiBxp2Y9kqS5jEx2PFs4qKwuHEemg9
	 s+lpN2j8EZ9NPR5leTK2f7A+NWN4ajSiW7u/V0QVNja+gE4sO/O0UY8xiHe+DBblcd
	 /l77Iz2nLUR9U/51n2yVOMzxIl0J7G3/QOx3kYwdYfvSqQdAu44AzcOksjg8oszYa3
	 loUFCGqRIrJ8AAkkycrS4I8xd8IAIxm+2YCJXCzwbxgAAuYa/lxbgjD7dUoSD4zIOM
	 3JlewnN+b2iSw==
Message-ID: <sashiko-outbox-252409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: avoid infinite retry on inode hash collision in
 gfs2_create_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261206115601.482515-1-r772577952@gmail.com>
References: <20261206115601.482515-1-r772577952@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 12:17:14 +0000
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] gfs2: SIGKILL or timeout in gfs2_create_inode() withdraws
  healthy fs
- [Medium] gfs2: deadline check after iput() in gfs2_create_inode()
  skips retry
- [Low] gfs2: gfs2_create_inode() open-codes insert_inode_locked4()
  internals
- [Low] gfs2: gfs2_consist_inode(dip) logs parent dir instead of
  colliding inode
- [Low] gfs2: deadline sentinel 0 collides with jiffies wrap in
  gfs2_create_inode()
--

commit 6925346e6a7f1e214cd0e09fc37fa72aec0aa6d9
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode

This commit replaces insert_inode_locked4() in gfs2_create_inode() with
an open-coded inode_insert5() call so it can inspect the colliding inode.
It retries for up to one second when the collision looks transient, and
otherwise withdraws the filesystem and returns -EIO.

> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 75fb1a0c91425..2541c04b9d1f0 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c

[ ... ]

> @@ -846,14 +848,33 @@ static int gfs2_create_inode(struct inode *dir, str=
uct dentry *dentry,
>  	if (error)
>  		goto fail_dealloc_inode;
>  	gfs2_cancel_delete_work(io_gl);
> -	io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;
> =20
> +	inode_state_set_raw(inode, I_CREATING);
>  retry:
> -	error =3D insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_=
no_addr);
> -	if (error =3D=3D -EBUSY)
> -		goto retry;
> -	if (error)
> -		goto fail_gunlock2;
> +	old =3D inode_insert5(inode, ip->i_no_addr, iget_test, NULL,
> +			    &ip->i_no_addr);

[Severity: Low]
Should this avoid open-coding insert_inode_locked4() in GFS2?

Outside fs/inode.c:insert_inode_locked4(), nothing else in fs/ calls
inode_state_set_raw(inode, I_CREATING) directly.  If GFS2 needs to
inspect the colliding inode on failure, adding a VFS helper would keep
the I_CREATING state handling inside fs/inode.c.

> +	if (old !=3D inode) {
> +		bool retry =3D !old || !old->i_nlink;
> +
> +		iput(old);
> +		if (retry && !fatal_signal_pending(current)) {
> +			if (!deadline) {
> +				deadline =3D jiffies + HZ;
> +				cond_resched();
> +				goto retry;
> +			}

[Severity: Low]
Can using 0 as the uninitialized sentinel for deadline collide with
jiffies wraparound on 32-bit kernels?

When jiffies + HZ wraps to 0 (first at 299 seconds after boot via
INITIAL_JIFFIES), every retry in that tick re-enters this branch and
spins via cond_resched() on inode_hash_lock instead of sleeping.  A
separate bool for the first retry or (jiffies + HZ) ?: 1 avoids this.

> +			if (time_before(jiffies, deadline)) {
> +				schedule_timeout_killable(1);
> +				goto retry;
> +			}

[Severity: Medium]
Can checking time_before(jiffies, deadline) after iput(old) skip a retry
that would now succeed?

When old has zero links, iput(old) can synchronously evict and unhash it
via iput_final() -> gfs2_evict_inode().  If that eviction runs past
deadline, this falls through to gfs2_consist_inode(dip) and withdraws a
healthy filesystem even though old is already unhashed.

> +		}
> +		gfs2_consist_inode(dip);

[Severity: Low]
Does gfs2_consist_inode(dip) log and dump the parent directory instead of
the colliding inode?

gfs2_consist_inode_i() prints the passed inode's i_no_formal_ino and
i_no_addr and dumps its glock.  At this point ip already has the
colliding i_no_addr and i_gl populated (and before iput(old), a non-NULL
old is the live colliding inode itself), whereas dip is unrelated.

> +		error =3D -EIO;
> +		gfs2_glock_put(io_gl);
> +		ip->i_no_addr =3D 0;
> +		goto fail_free_inode;
> +	}

[Severity: High]
Can a SIGKILL or 1-second timeout during a transient collision withdraw a
healthy filesystem and leak the allocated blocks?

Transient collisions happen on a healthy filesystem, for example when a
failing gfs2_create_inode() frees the block in gfs2_dinode_dealloc()
before iget_failed() unhashes its I_CREATING inode.

If SIGKILL arrives or DLM contention exceeds the 1-second deadline while
retry is true, this calls gfs2_consist_inode(dip) -> gfs2_withdraw(sdp).
An unprivileged user with write access to a directory can thus take the
mount offline (or panic under errors=3Dpanic).

Jumping to fail_free_inode also skips fail_dealloc_inode, leaking the
allocated dinode and any xattr block on disk and returning -EIO instead
of an interruption error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206115601.4825=
15-1-r772577952@gmail.com?part=3D1
