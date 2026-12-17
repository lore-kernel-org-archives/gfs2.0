Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532848;
	b=Gsq3uFSD/6bCnNbWDTr0ys0RPVzoeD35qyW89YhdcQeEjobey5p0LQuqOgQNRqa3iFsW
	 m1rt4XPIe9JSHdUpVnVtf0iZBu/SQlVUV/CNt5Wxy9/FpXII6WWp9+vGroC6bdID5J1rZ
	 YS08X78BhoHD/CWRp3GhqognN/6S5RBcW0vfFteL5y9sstNkclLSvbIdjeveDWlo/FE0d
	 yOWmbnbIC415aO3D9tY0FpKW4BuOUgwhoIz1hTiYqU2JOv2JtN9pQaq2kWSQETjSfwm5U
	 guWumO5Q7u+58OZzVcK5NH/W+631T9rjgwOThiZeiUAjJPIwwChcpIM9NQG1zoUIVkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mzldvSMQ/sn0b2kfICfet3EDPp7ypbkLxwJdfgpdXkA=;
	b=md5fbtbR3ohZ/aeb2Vhf+RC8t+itlNBpgcAgGa15eKJOxmurLPg3e+LGe8UNb2SFZMzy
	 6eie54n3tOIvD+E6/JUXRu2BhumE507WgIpjPVmRcInyjyi6d1p9AK1ix12pt2GZHFgxe
	 JdPfRu1+lHcdVXvUD6KOJmrxMzFfAXn0FwaYWm0N4DG/C3nZSMeTSyYqTaqV7wk3lXbdk
	 nqaAOKSt7F/iHmfvdNnamHm8gwFNiEO6DjpTfY5Rz/Ab0KWti8Ik3VdPyw84mFQU9VH9d
	 qWPLSmNsmjNs82zmFQHkdzHPfNuRTmZdp4DZyJ8XPHcXBjYnqKAk66bf7MN/wZHjqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/hx7Wou";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC35606A31D
	for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 18:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/hx7Wou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55561F000DB;
	Thu, 17 Dec 2026 18:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532848;
	bh=mzldvSMQ/sn0b2kfICfet3EDPp7ypbkLxwJdfgpdXkA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F/hx7WousH9nDykDMhhFT/07SS4UdltV++jTWKRipPGtmvnO4py0X4PztBZmbf/Wg
	 we/CccZZnhrJrlGVTtmvHnkHVURKTW6kqhHQXBJZNjaC5bJLPR3J68nMrrC6tAgda5
	 RFDKlCyYm53CN3ED9jvYs/Uq0sh9swwdh7oD4+8uePHO8oCoZ/XTf0N9F3C8WHb4LJ
	 rTpKWKPT3cet7L3DDg3N5h4U+PXjQHraUoIxDGFk23/XbmpMVoDmWb21CmrHhtZ7ZI
	 IfpjAWD9OTysvyR7QJJvo9V+KO6zwsmHukSImQ0o+wx1DosFNAc9arO0mnch1gjNGp
	 e6/dKC3pMTq9Q==
Message-ID: <sashiko-outbox-275938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] gfs2: avoid infinite retry on inode hash collision
 in gfs2_create_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261217181651.3636178-1-r772577952@gmail.com>
References: <20261217181651.3636178-1-r772577952@gmail.com>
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
Date: Thu, 17 Dec 2026 18:40:47 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] gfs2: false-positive withdraw on stale lookup race in
  gfs2_create_inode()
- [Medium] gfs2: gfs2_create_inode() frees block of open-unlinked or
  I_CREATING inode
- [Medium] gfs2: gfs2_cancel_delete_work() runs before
  insert_inode_locked4() succeeds
- [Medium] gfs2: 5-second timeout in gfs2_create_inode() returns -EBUSY
  on create
- [Medium] gfs2: NULL glock dereference in gfs2_write_inode() on S_IFBLK
  unwind
--

commit 448439048d2d99b8d473a91f6ca8c17bcf6dec8b
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode

This patch replaces the unbounded -EBUSY retry loop around
insert_inode_locked4() in gfs2_create_inode() with an ilookup5() check
that withdraws the filesystem on live colliding inodes and bounds other
retries to 5 seconds or SIGKILL.  It also defers initializing
io_gl->gl_no_formal_ino and ip->i_gl until insertion and transaction
setup succeed.

> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 75fb1a0c91425..f2cfca90d37de 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c

[ ... ]

> @@ -840,20 +843,53 @@ static int gfs2_create_inode(struct inode *dir, str=
uct dentry *dentry,
>  	error =3D gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_inode_glops, CREATE,=
 &gl);
>  	if (error)
>  		goto fail_dealloc_inode;
> -	rcu_assign_pointer(ip->i_gl, gl);
> =20
>  	error =3D gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE,=
 &io_gl);
>  	if (error)
>  		goto fail_dealloc_inode;
>  	gfs2_cancel_delete_work(io_gl);
> -	io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;

[Severity: Medium]
Should gfs2_cancel_delete_work(io_gl) also be deferred until after
insert_inode_locked4() succeeds?

gfs2_cancel_delete_work() clears GLF_TRY_TO_EVICT and GLF_VERIFY_DELETE
and cancels io_gl->gl_delete before gfs2_create_inode() knows it owns
io_gl.  If a colliding inode has eviction or deferred deletion queued from
iopen_go_callback() or gfs2_drop_inode(), canceling it here prevents the
eviction that would resolve the collision and permanently drops that work
when gfs2_create_inode() aborts on -EIO, -EINTR, or -EBUSY.

Because gfs2_cancel_delete_work() uses non-synchronous
cancel_delayed_work(), an already-running delete_work_func() can also
still read gl->gl_no_formal_ino concurrently with the unlocked write to
io_gl->gl_no_formal_ino after the loop.

> +	for (;;) {
> +		bool timed_out =3D retried && time_after_eq(jiffies, deadline);
> +		struct inode *old;
> +
> +		error =3D insert_inode_locked4(inode, ip->i_no_addr, iget_test,
> +					     &ip->i_no_addr);
> +		if (error !=3D -EBUSY)
> +			break;
> +
> +		old =3D ilookup5(sdp->sd_vfs, ip->i_no_addr, iget_test,
> +			       &ip->i_no_addr);
> +		if (old) {
> +			bool live =3D old->i_nlink !=3D 0;
> +
> +			if (live)
> +				gfs2_consist_inode(GFS2_I(old));
> +			iput(old);
> +			if (live) {
> +				error =3D -EIO;
> +				gfs2_glock_put(io_gl);
> +				ip->i_no_addr =3D 0;
> +				goto fail_free_inode;
> +			}
> +		}

[Severity: High]
Can a stale NFS file-handle lookup racing with file creation trigger a
false-positive gfs2_consist_inode() withdraw on a healthy filesystem?

alloc_dinode() marks a free block B as GFS2_BLKST_DINODE before
gfs2_create_inode() hashes the new inode or overwrites block B in
init_dinode().  If block B was previously a dinode freed via
gfs2_free_di(), gfs2_journal_wipe() may have discarded its di_nlink =3D 0
update, so block B on disk still has a valid dinode with di_nlink !=3D 0:

CPU0                              CPU1
gfs2_create_inode()
  alloc_dinode() -> block B
                                  gfs2_fh_to_dentry()
                                    gfs2_get_dentry()
                                      gfs2_inode_lookup(B)
                                        iget5_locked() hashes old
                                        gfs2_check_blk_type() succeeds
                                        gfs2_instantiate()
                                          reads stale di_nlink !=3D 0
                                        unlock_new_inode(old)
                                        no_formal_ino mismatch -> -ESTALE
                                        iput(old) (stays hashed on LRU)
  insert_inode_locked4() -> -EBUSY
  ilookup5() finds old
  old->i_nlink !=3D 0
  gfs2_consist_inode()  <-- withdraws healthy fs

When the glock LVB is cold (for example after glock reclaim or on
lock_nolock), gfs2_inode_already_deleted() does not stop the lookup and
gfs2_inode_lookup() unlocks old before checking no_formal_ino, leaving it
hashed on the LRU.  A remote NFS peer sending stale file-handle lookups
can then take a healthy filesystem offline.

old->i_nlink is also read here without synchronization against concurrent
link or unlink updates.

> +		if (fatal_signal_pending(current)) {
> +			error =3D -EINTR;
> +			break;
> +		}
> +		if (timed_out)
> +			break;
> +		if (!retried) {
> +			retried =3D true;
> +			deadline =3D jiffies + 5 * HZ;
> +			cond_resched();
> +		} else {
> +			schedule_timeout_killable(1);
> +		}
> +	}

[Severity: Medium]
Should the 5-second timeout propagate -EBUSY back to userspace from
creation syscalls?

When the deadline expires, gfs2_create_inode() breaks out with -EBUSY and
returns it directly from gfs2_create(), gfs2_atomic_open(), gfs2_mkdir(),
gfs2_symlink(), and gfs2_mknod(), where POSIX creation syscalls do not
expect EBUSY.  Under heavy cluster or journal load, a legitimate transient
lookup or eviction of a prior inode version can exceed 5 seconds and now
fails spuriously.

In addition, calling ilookup5() after insert_inode_locked4() already found
and dropped old performs a second hash lookup across a TOCTOU window where
old may have been unhashed or replaced.

>  	if (error)
>  		goto fail_gunlock2;
> +	io_gl->gl_no_formal_ino =3D ip->i_no_formal_ino;

[Severity: Medium]
Does unwinding through fail_gunlock2 free the dinode block of a colliding
open-unlinked or I_CREATING inode?

An open-unlinked file remains hashed with old->i_nlink =3D=3D 0, and
ilookup5() returns NULL when the colliding inode has I_CREATING set.  In
either case, the loop does not treat the collision as corruption, stalls
up to 5 seconds holding inode_lock(dir) and d_gh, and then jumps to
fail_gunlock2 -> fail_dealloc_inode -> gfs2_dinode_dealloc() without
holding gl or withdrawing.

gfs2_free_di() then marks the colliding inode's block back to
GFS2_BLKST_FREE on disk and decrements rgd->rd_rgl->rl_unlinked while the
colliding inode still owns that block.

[ ... ]

> @@ -869,6 +905,7 @@ static int gfs2_create_inode(struct inode *dir, struc=
t dentry *dentry,
>  	if (error)
>  		goto fail_gunlock3;
> =20
> +	rcu_assign_pointer(ip->i_gl, gl);
>  	if (blocks > 1) {
>  		gfs2_init_xattr(ip);
>  		xattr_initialized =3D true;

[Severity: Medium]
Can deferring ip->i_gl assignment past insert_inode_locked4() cause a NULL
pointer dereference in gfs2_write_inode() when an S_IFBLK create aborts?

When gfs2_mknod() creates a block special file and exits the retry loop
with -EINTR or -EBUSY (or fails gfs2_glock_get() for io_gl), it jumps to
fail_dealloc_inode while ip->i_gl is still NULL and I_NEW is clear.
__mark_inode_dirty() skips its inode_unhashed() check for S_ISBLK inodes,
so mark_inode_dirty(inode) queues the inode on wb->b_dirty before
gfs2_dinode_dealloc() sleeps:

CPU0                              CPU1
gfs2_create_inode(S_IFBLK)
  ...
  insert_inode_locked4() -> -EBUSY
  goto fail_gunlock2
  mark_inode_dirty(inode)
    enqueues onto wb->b_dirty
  gfs2_dinode_dealloc() sleeps
                                  writeback_sb_inodes()
                                    I_NEW/I_FREEING clear -> proceeds
                                    gfs2_write_inode()
                                      gl =3D gfs2_inode_glock(inode) (NULL)
                                      gfs2_glock2aspace(NULL)
                                        gl->gl_ops->go_flags  <-- NULL deref

Unlike gfs2_dirty_inode(), gfs2_write_inode() does not check for a NULL
gl.  Guarding gfs2_write_inode() with an early return when !gl, or
skipping mark_inode_dirty() in fail_dealloc_inode when ip->i_gl is NULL,
would avoid this crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217181651.3636=
178-1-r772577952@gmail.com?part=3D1
