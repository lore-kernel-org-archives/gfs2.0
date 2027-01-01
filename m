Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829047;
	b=SXAS3LGq+6EFLPI5brt6FxoCZ0OIHwDWY+tRsFcOiXlGkPh+s0627uO2uJlzV+xJdKs8
	 yVhsfNt4+DM8EoY+Qgh+/jD94mZKl+7GQwwCJonS0SpxvJmRmezq7uBDDePgQpvW5Vknt
	 +TlJtlJ/O9zgrsBFyfOg8zCkzKlNt8YFEJiATpwL67/l1jrUhnMEOJmTD/wgYKbrgPrQC
	 uO33FkHR2OJxHpudt9K2vlvpeyddZNKpuxDwlb49yKDdEJoIKL4Zh1whRLFgS2TJzXMxa
	 dialwvU4q6gHWKyOmXuAI7/sV6sJuHctPfcWCJqDVGognsSL5xYEdDluJNFZPhKYUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829047;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VXj1gzKN+TpLZ9KKh40hKS90iLF6HVguCkaH+wG0V+o=;
	b=JdTqGAN48JFQ+V8omZTLxyjZt7AmT7oXkz3oF6V5Dvnk7vkr3byaG/wfkJXHQjDhs9eI
	 IxP64rkEY5nvwOcgzZLxsD6dtSMnNVwmdGSXk/tsz3ixlZinMSjVMCvqqOnERH3KVzaGA
	 0b05Weg1Fe7ZG/rvle5+cwbaECFimQqbwyWm8Nml2UuoJZH2C/vQD4egMb83Qtior14yY
	 MXFLicuTmB+JUs+kQh66digD4aetpLJ4sbnrDPao5riOwyyi15sNcxy5o90cy0udBmzML
	 YzbbxcjVymyLmJZEN1wSxnciArMlCFMwhIgF0VTGcswPs8OULYzN7jY+ix1D9mMVb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juwou7D6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0B2606A6A3
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 18:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juwou7D6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5471F000D4;
	Fri,  1 Jan 2027 18:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829046;
	bh=VXj1gzKN+TpLZ9KKh40hKS90iLF6HVguCkaH+wG0V+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=juwou7D6dQsjOxjdrc+qCOfx7xG7St4FLrahxmW9v7O3UUzCwU1teLNz7IcxoqOY9
	 NTSQG/l7QGyrfcf1jT9IpMGRpjrpnBXFw8TGuPLD9zKm75gk7C833fB3uXJHIiwAu/
	 Jg691Ege2tpGkSg+yGLuL8+ABIYgGMgI3PVfBYRDGeugfSNkv920SnwzOzuQuhKigj
	 MCQx0bjHsoZ7uz++d+ehNH2BqOy69en49DUP5b74FFrKrS/9NPrxHRHXwOJJhqiSOg
	 8cr+IyGkLrIgL48jspTt4IZZ2AUheMiPkkGSC79+HOsHHOtVeIgtU+PTY6VJXheQhI
	 0PzyQQfgOn04g==
Message-ID: <sashiko-outbox-294918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: check buffer status after waiting in
 gfs2_meta_ra()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QWRyacOhbiBHYXJjw61hIENhc2Fkbw==?= <adriangarciacasado42@gmail.com>, agruenba@redhat.com
Cc: gfs2@lists.linux.dev, cucdylandeng@gmail.com, aisec@cuc.edu.cn
In-Reply-To: <20270101181755.515322-1-adriangarciacasado42@gmail.com>
References: <20261224080916.3325498-1-cucdylandeng@gmail.com>
 <20270101181755.515322-1-adriangarciacasado42@gmail.com>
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
Date: Fri, 01 Jan 2027 18:44:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gfs2: gfs2_dir_read_data() swallows -EIO when copied > 0
- [Medium] gfs2: gfs2_quota_init() fail path triggers gfs2_qd_dispose()
  assertions
- [Low] gfs2: missing Fixes tag for unchecked wait_on_buffer() in
  gfs2_meta_ra()
--

commit a1a9e67c06fe800b15c1932483c2c1b25b9c3dd6
Author: Adri=C3=A1n Garc=C3=ADa Casado <adriangarciacasado42@gmail.com>

> gfs2: check buffer status after waiting in gfs2_meta_ra()
>
> gfs2_meta_ra() waits for the first buffer in the extent via
> wait_on_buffer(first_bh) and returns it unconditionally without
> checking whether the read succeeded or whether the filesystem has
> been withdrawn.
>
> After a failed read I/O (such as reading past end of device on a
> loop device), callers receive a non-uptodate buffer_head containing
> stale or uninitialized data. In gfs2_quota_init(), this leads to
> mark_buffer_dirty() being called on a non-uptodate buffer (triggering
> WARN_ON_ONCE(!buffer_uptodate(bh)) in fs/buffer.c) and stale quota
> entries triggering the !qd->qd_change assertion in gfs2_qd_dispose().
>
> Check gfs2_withdrawn(sdp) before reading and replace
> wait_on_buffer(first_bh) with gfs2_meta_wait(sdp, first_bh),
> matching gfs2_meta_read()'s error handling (calling gfs2_io_error_bh()
> only when a transaction is active and TR_TOUCHED). On failure, drop
> the buffer reference with brelse() and return NULL.
>
> gfs2_quota_init() already sets error =3D -EIO and checks if (!bh).
> Update the other two callers to handle a NULL return properly:
> - gfs2_dir_read_data(): set error =3D -EIO and jump to fail to avoid
>   dereferencing a NULL bh in gfs2_metatype_check().
> - gfs2_replay_read_block(): return -EIO when !*bh (and return 0
>   otherwise); all callers already propagate non-zero errors.
>
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Closes: https://lore.kernel.org/gfs2/20261224080916.3325498-1-cucdylanden=
g@gmail.com/
> Signed-off-by: Adri=C3=A1n Garc=C3=ADa Casado <adriangarciacasado42@gmail=
.com>

[Severity: Low]
This fixes the unchecked wait_on_buffer() return in gfs2_meta_ra()
introduced when it was changed to return struct buffer_head *.  Should
this include:

  Fixes: 7276b3b0c771 ("[GFS2] Tidy up meta_io code")

> diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
> index 89a52b07a0460..553b33dcc584f 100644
> --- a/fs/gfs2/dir.c
> +++ b/fs/gfs2/dir.c
> @@ -305,6 +305,10 @@ static int gfs2_dir_read_data(struct gfs2_inode *ip,=
 __be64 *buf,
>  				goto fail;
>  			BUG_ON(extlen < 1);
>  			bh =3D gfs2_meta_ra(gl, dblock, extlen);
> +			if (!bh) {
> +				error =3D -EIO;
> +				goto fail;
> +			}
>  		} else {
>  			error =3D gfs2_meta_read(gl, dblock, DIO_WAIT, 0, &bh);
>  			if (error)

[Severity: Medium]
Does goto fail swallow -EIO when gfs2_meta_ra() fails on a non-first
extent?

The fail label returns (copied) ? copied : error, so once any earlier
extent has been copied, error is discarded and a short positive byte
count is returned.

The sole caller, gfs2_dir_get_hash_table(), allocates hc uninitialized
and only checks ret < 0, caching the uninitialized tail in
ip->i_hash_cache.  Later directory operations treat those bytes as disk
block numbers, and dir_double_exhash() writes them out to disk.

> diff --git a/fs/gfs2/meta_io.c b/fs/gfs2/meta_io.c
> index 63591a4be10a0..faa6a2d13b3dc 100644
> --- a/fs/gfs2/meta_io.c
> +++ b/fs/gfs2/meta_io.c

[ ... ]

> @@ -510,7 +513,10 @@ struct buffer_head *gfs2_meta_ra(struct gfs2_glock *=
gl, u64 dblock, u32 extlen)
>  			goto out;
>  	}
> =20
> -	wait_on_buffer(first_bh);
> +	if (unlikely(gfs2_meta_wait(sdp, first_bh))) {
> +		brelse(first_bh);
> +		return NULL;
> +	}
>  out:
>  	return first_bh;
>  }

[Severity: Medium]
Can returning NULL here without withdrawing sdp trigger the assertions
in gfs2_qd_dispose() during gfs2_quota_init()?

gfs2_quota_init() runs from gfs2_make_fs_rw() with current->journal_info
as NULL, so gfs2_meta_wait() skips gfs2_io_error_bh() and returns -EIO
without withdrawing sdp.

On a read error in a later block of sd_qc_inode after earlier blocks
populated sdp->sd_quota_list, gfs2_quota_init() jumps directly to fail
and runs gfs2_quota_cleanup() -> gfs2_qd_dispose(), bypassing the
withdraw in gfs2_metatype_check().

Because gfs2_withdrawn(sdp) is still false, gfs2_qd_dispose() hits
gfs2_assert_warn() on !qd->qd_change and !qd->qd_slot_ref, dumping a
stack trace or panicking under debug or errors=3Dpanic mount options.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101181755.5153=
22-1-adriangarciacasado42@gmail.com?part=3D1
