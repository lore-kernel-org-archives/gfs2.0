Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491317;
	b=Y5CAERV0k8llv3W2dUfYzLL0tlMOplk1rc4f+C4jMZXe63dYi3sheijgvm/D0OQkEA+Y
	 84BOKctwuM9AMGWRV8I8pN5HpRC7NMp9knUFftqUMFoNiiyIL8jg+LenAsJ/RKCGTF9jD
	 fOq/bpCC5aK346ftVkII0Y/MzGDri1yVyztYNoeDTN5gSoS9moUlbhOmI9UabPmsNGZNB
	 6Tazw1ks2dAdh62wbE71mj/Is+igwvgqw62PvSH/ZPfIayjnaHHHEvMc3FXtDAmC0TR9T
	 kLVF8mRkzLicj0o18sJ4rbRUIlkLdw4/jMmv2hO1kvVY2t+kb+mAHUUk4GPh33FPcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k2ycJhs+URMMPeFd+JBUAywYIifZmkNhAPoywjglWec=;
	b=f6769qPE7oqz4NY/IoR0MxmOkkiAceVu8yc4NkXb1FCJWr2ay0e8uwZV5qrXN6vGlbav
	 LZ3pG2jCN+9QdYeUlAP20q+9ADStlVUTxL7gTtJez1OyW2AGyyMd1x2UD0AFHczPE3L/6
	 MlF04KTe8HNl+dqY7NvE4GO3u86jS/oFuZV0HmIyw6xb/Nz0qnojTTGAlVNf0n+RUCSiW
	 4dOZ5oOWBMfirTi6QtFAQu2s3P8C9/oZog9b/TWB3q20/VwGIuI/ZUluMZBNazJAsV19B
	 fL+iMK9iSw+mR9S3I6KmXiEKppgIgH9sNQvDSWelk21eYtQxIt1bBYQUO3J2iUyMkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh7zL4wp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B69606A31F
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 17:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh7zL4wp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AD91F0092B;
	Sat,  5 Dec 2026 17:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491317;
	bh=k2ycJhs+URMMPeFd+JBUAywYIifZmkNhAPoywjglWec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yh7zL4wpDEGTtYbjy7uNvZZAEUvz2V8ZBqEfF/7Y6dhe7JzFX5OPtykVILLE+XDgs
	 e0U4hRdLul3b3yYyp8bXPTbmhKlNvhPmGngBTi+vjxRe6sk3BvWGKtXeIQ1Q7pemG8
	 4dTL/cFy3hp2HNpqdCpBN/zxKNgFRih7j5Ufd/2TdRgICxY7kNZXd7+dJhWOEFDpD6
	 CRQpeXCyfvuog4UgFrpkmXB01Gzzc6zDe4w+F5LlnhY/AcYpclPcNzJbtGaQ/IUxHq
	 rjwWJgDSxj23gXL1QNmifPdXzC5epgYPtzvyiz+9QrWaTufD+aHl+zOLuHXzotd7TY
	 TjgdKpk3sPK+w==
Message-ID: <sashiko-outbox-251763@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: skip gfs2_dirty_inode in PF_MEMALLOC context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Al Viro" <viro@zeniv.linux.org.uk>
In-Reply-To: <20261205170424.3686244-1-r772577952@gmail.com>
References: <20261205170424.3686244-1-r772577952@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 17:21:56 +0000
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] gfs2: early PF_MEMALLOC return in gfs2_dirty_inode() loses
  lazytime timestamps
- [Medium] gfs2: wrong-layer PF_MEMALLOC skip in gfs2_dirty_inode()
  loses lazytime
--

commit c1c530e233dcbc62874e126ec2bff49723b1b936
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: skip gfs2_dirty_inode in PF_MEMALLOC context

This patch adds an early return to gfs2_dirty_inode() when PF_MEMALLOC
is set in current->flags, avoiding glock acquisition and metadata buffer
allocation during memory reclaim.

> diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
> index 04bb4cf787d4d..3ec6599a36e68 100644
> --- a/fs/gfs2/super.c
> +++ b/fs/gfs2/super.c
> @@ -497,6 +497,8 @@ static void gfs2_dirty_inode(struct inode *inode, int=
 flags)
> =20
>  	if (gfs2_withdrawn(sdp))
>  		return;
> +	if (current->flags & PF_MEMALLOC)
> +		return;

[Severity: High]
Can this early return permanently lose lazytime timestamp updates?

When dentry reclaim drops a linked inode under PF_MEMALLOC, iput() ->
sync_lazytime() -> __mark_inode_dirty() clears I_DIRTY_TIME before
calling gfs2_dirty_inode().  Returning here skips gfs2_dinode_out(),
and gfs2_write_inode() never serializes the dinode.

Because I_DIRTY_TIME is already clear, later fsync(), sync(), or
unmount never writes the updated mtime, ctime, or atime to disk, so
they are lost once the inode is evicted.

Unlike gfs2_drop_inode() and gfs2_glock_put_eventually(), this discards
metadata instead of deferring work, while __mark_inode_dirty() still
sets I_DIRTY_SYNC and triggers a wasted gfs2_write_inode() flush.

[Severity: Medium]
Should this PF_MEMALLOC reclaim hazard be fixed in VFS iput() rather
than inside gfs2_dirty_inode()?

iput() calls sync_lazytime() under PF_MEMALLOC and retries if
I_DIRTY_TIME stays set, so filesystems cannot leave it set in
->dirty_inode().  XFS (xfs_vn_sync_lazytime()), ext4
(ext4_dirty_inode()), and nilfs2 hit the same __GFP_NOFAIL hazard here.

Deferring sync_lazytime() in iput()/iput_final() under PF_MEMALLOC for
normal cached linked inodes (while still handling immediate-eviction
cases like drop or I_DONTCACHE) would leave the inode on
wb->b_dirty_time for non-PF_MEMALLOC writeback across all filesystems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205170424.3686=
244-1-r772577952@gmail.com?part=3D1
