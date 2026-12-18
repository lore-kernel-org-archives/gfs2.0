Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573596;
	b=a4LQAhGuk0ys9Y09PSISYAwL8z9YivtBoK8AtknS21Mq8hqt29nlQipfxH6DiiDINVM/
	 Ui+xBurxWY7aH4u3EPiFYJh5KwjL5xvxSn8cWdTAKLTzLp+IjCp+iaakLp17XFsJs8Kci
	 047N8EPe9Rlaa/uvbEJ3YPCjYFPjjx/aRxwBDBtZd5BLbNkSr7AIcxbWptzxCXFwic/0Y
	 t6YVSPCmBaAKEC2O08GMIqo1NRspo/FNHZDmYhzz9IB7mxAWh4iQ3OC79MQJNveLG8UFp
	 cE7CtA/YTcQR9Ck5oLU38F1Pv/AfCrUr5rbjMA1/0vO08neG0gWhZi314NJiKB4Y6SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=koHTSRMZzkcvIGP9B3M1uAI6NXxWJhDwbe+wH9e80vM=;
	b=Ze53Mv4Rb5fcPsJMMRflMenyHO+byW1cPp0LgESxo/wAtOJNogPg51xAThf3JWlsLOmh
	 ENVKwPQvYFbengDtMEpWipSpwc7LNXjzyQnMhnOVekNNfiTNhWjEsF2Q0gVOcnw2KwVkR
	 rPdl4c4ccwTQxOO4Ljp8dwKqN6J61XYHQham7Wj9cObBCH3JlVqVxItu834BXMLo2sBlr
	 +Kl3HXvHLYnBJG+eAShAfI6VIZomO/RtIQPvh2uz10sGBeBH03HBPRN4FTVgqjJeOtlvZ
	 OUWnZGr7QHNLQ3mdxdjeOKaSSgj4dmrFjScF1Y2ViTso3VhcP5gPkIibBy7PWQy+MQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X4HbN/gJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B774606A31D
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 05:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4HbN/gJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3CB1F000D9;
	Fri, 18 Dec 2026 05:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573595;
	bh=koHTSRMZzkcvIGP9B3M1uAI6NXxWJhDwbe+wH9e80vM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=X4HbN/gJCUHW75QFPGQaOpewBNMZH2fFjL2neEuMz9GZLEtamFczpgT+QUMYOeDY3
	 Bf1Fdu6MJhNF0zDk7AHSaj8eatmTrJUjlLrXZMLT165M3QGl4tVjOMZq1dxbGFFTY7
	 XPzBjU3jYz1NPduoRZKw/ZMi80ULcaX3RxjYBYbG6LNAUISclueFI7JF9eMQv526uz
	 7o0d9fUadWVQStAWGfnKnNpBOV08AAJGAnWzXW4yD/3WHoKdtle90DvUcla+WdFfxC
	 u/+Za/ZkJhG+emuWBDJqeHFjLnLOa1mG1nCQJzKVRCFrhI3tSrD4CaupYZTmpBOBre
	 hbiG0mSNVXuHA==
Message-ID: <sashiko-outbox-276798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in
 gfs2_inode_lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261218054520.84792-3-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
 <20261218054520.84792-3-r772577952@gmail.com>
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
Date: Fri, 18 Dec 2026 05:59:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] gfs2: gfs2_inode_lookup() check leaves alloc_dinode() race
  window open
--

commit 86b330557cdbeead56237f22c8ad33e618e11185
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup

This commit checks for a no_formal_ino mismatch inside the DT_UNKNOWN
instantiation path of gfs2_inode_lookup() before calling unlock_new_inode().
On mismatch, it clears the glock object and unwinds through iget_failed() so
the inode is unhashed.

> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index b8a06007e62e4..bfa30b1fa06a1 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *=
sb, unsigned int type,
>  				glock_clear_object(gl, ip);
>  				goto fail;
>  			}
> +			if (no_formal_ino && ip->i_no_formal_ino &&
> +			    no_formal_ino !=3D ip->i_no_formal_ino) {
> +				error =3D -ESTALE;
> +				glock_clear_object(gl, ip);
> +				goto fail;
> +			}
>  		} else {
>  			ip->i_no_formal_ino =3D no_formal_ino;
>  			inode->i_mode =3D DT2IF(type);

[Severity: High]
Does checking no_formal_ino after gfs2_instantiate() close the race with
alloc_dinode() when a stale lookup carries the same generation as the
on-disk dinode?

In gfs2_create_inode(), alloc_dinode() marks the newly allocated block as
GFS2_BLKST_DINODE and drops rgd->rd_gl before insert_inode_locked4() and
init_dinode().  When the glock LVB is cold, gfs2_inode_already_deleted()
returns false and a stale NFS handle for the old inode F_old can race in:

CPU0                              CPU1
gfs2_create_inode()
  alloc_dinode()
    gfs2_alloc_blocks()
    gfs2_inplace_release()
                                  gfs2_get_dentry()
                                    ...
                                      gfs2_inode_lookup(..., F_old, ...)
                                        gfs2_check_blk_type(...)
                                        gfs2_instantiate(&i_gh)
                                        unlock_new_inode(inode)
  insert_inode_locked4()  <-- -EBUSY loop forever

Because the on-disk dinode still holds F_old with di_nlink !=3D 0, the new
no_formal_ino !=3D ip->i_no_formal_ino check is bypassed.  The resurrected
stale inode stays cached and traps gfs2_create_inode() in the same infinite
-EBUSY retry loop while holding the parent directory's i_rwsem and glock.

If alloc_dinode() allocates a block without a valid GFS2_METATYPE_DI header,
gfs2_instantiate() calls gfs2_metatype_check() and withdraws the filesystem
via gfs2_withdraw() before the new check runs.

Even on a generation mismatch, gfs2_instantiate() runs inode_go_held()
under the exclusive glock, which can call gfs2_truncatei_resume() on stale
metadata pointers if GFS2_DIF_TRUNC_IN_PROG is set.

Closing this race requires synchronizing the window in gfs2_create_inode()
and alloc_dinode() rather than relying on a post-instantiate check in
gfs2_inode_lookup().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054520.8479=
2-1-r772577952@gmail.com?part=3D2
