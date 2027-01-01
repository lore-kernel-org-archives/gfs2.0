Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810112;
	b=2EY1LN1RiVdAuufENGRyzWwoFJGCp3dlBj+rPRIgVWyb6QFXQV6OQKRJ3SLUwPI+FqOo
	 W+0ydWyoEpejUAWblyIx2kzHzQIN/z56YydpH4y8qCucgtQMaq4w5eaEeopzgU5CqL8uD
	 hXhz8IkeZjHl7BVqqOn0ecRVFXtOHJCRU7G4ZU6MIsyRuTGbIwtCaDXpAKZ/O0gYVNfxu
	 6kr/iG3oiitrX/EuhuQdXkqxk8bZWtg5wmvIXud7+hJNrg+QLJI+5FsLhln+GoPlUU0KH
	 S8yjLcEW570TnNs5iTGGemQeh9JGEwXiM+fIFdXf0Ur6WSlrq8GkmS1mB9VXg1uMmvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bBYjDIYCRf9aWka4cAuTMvVvlixCokOC/Gr3A9LW1eE=;
	b=v1s6TKiInHK0dJqwD1BBnjZdx3RnHj8rlROe/q9iky8ohx6HZhG/itbEujOKqm+dQ3+m
	 fGjoX0HKTcaXC8Z4Gvsuvi/pOvshzoxUX94IYB5j+jrHt4Q3HoheqHoJ/wUHWrX4Frn5v
	 niI64IlrQJww1+mXyF1Bs1686yVhE62BaXvSwGA28NOfBzhVfJc4Q87Ck0e+hf8aId7v/
	 f0fBmrqeaBirf6oRiLU23hYrCrMRaP/CgauzVJNMkB7TgSRYPWjHHa28VwP1aJx0qCjAG
	 4MhmM6uzW9J35p/L6scQR7PUBdqnp7ie0RSdC26VkVCoPzUIXLWss5HQDVZ4tuTZZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mktuAumj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DB0606A31F
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 13:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mktuAumj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290BB1F000CA;
	Fri,  1 Jan 2027 13:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798810112;
	bh=bBYjDIYCRf9aWka4cAuTMvVvlixCokOC/Gr3A9LW1eE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mktuAumj/WKTcWnAfQvWR8JuYemm9hTBZnzcIhaPykieBLh7rp9fjf9lt7zfkiiTx
	 OTdsnoUEIF6DrYBnNuevht6dOU6vmSGtJBhI9qE1m+nqDsIHerpvXbIS/z+eHF8rx4
	 a3PkWdG/byNbClptjmxZUpTM3EEt++CC9rykPBXVzU2AX3JzvYmo27yTbFfYd3JW/m
	 3/VQx1OsODaif0b7NvG9GlNStLVT/V1/xGgMpE6b6Bd5F55SQoAMRq0ZqVtpG3yXM2
	 7IKKCcF4E7caLKNkX4qv7B/f4psqMXiuClbzwPYqxL+Q3/iAeCGwvJnAk2FMSEnhmf
	 q5GMT1eaIs66Q==
Message-ID: <sashiko-outbox-294730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dlm: drop WARN_ON_ONCE on callback allocation failure
 in dlm_get_cb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <20270101130116.904206-1-ptilopsis@cuc.edu.cn>
References: <20270101130116.904206-1-ptilopsis@cuc.edu.cn>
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
Date: Fri, 01 Jan 2027 13:28:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dlm: dropping WARN_ON_ONCE in dlm_get_cb() hides silent
  callback loss
- [Low] dlm: commit message contradicts WARN_ON_ONCE on get_rsb_struct()
  OOM
- [Low] dlm: Fixes tag cites 68bde2a67a6d instead of 61bed0baa4db
--

commit 3879ae4c0abecb4d8267990bb0ef2c0cbceaa141
Author: Yihuai Zhang <ptilopsis@cuc.edu.cn>

> dlm: drop WARN_ON_ONCE on callback allocation failure in dlm_get_cb
>
> dlm_get_cb() allocates a dlm_callback object via dlm_allocate_cb(),
> which calls kmem_cache_alloc(cb_cache, GFP_ATOMIC) because callers hold
> spinlocks (such as proc->asts_spin or ls->ls_cb_lock).
>
> Under transient atomic memory pressure or failslab fault injection,
> kmem_cache_alloc(..., GFP_ATOMIC) can legitimately return NULL. All
> other GFP_ATOMIC slab allocators in fs/dlm propagate allocation failure
> without triggering kernel warnings, and the callers of dlm_get_cb()
> already handle -ENOMEM. Using WARN_ON_ONCE(!*cb) on an allocation
> failure violates kernel conventions and panics systems running with
> panic_on_warn=3D1.

[Severity: Low]
Is that accurate for rsb_cache?  dlm_allocate_rsb() also allocates with
GFP_ATOMIC via get_rsb_struct(), whose only error return is -ENOMEM, and
its callers in fs/dlm/lock.c (find_rsb_dir(), find_rsb_nodir(), and
_dlm_master_lookup()) all run WARN_ON_ONCE(error) on failure.

> Drop WARN_ON_ONCE() in dlm_get_cb() and simply return -ENOMEM when
> dlm_allocate_cb() returns NULL.
>
> Fixes: 68bde2a67a6d ("dlm: implement LSFL_SOFTIRQ_SAFE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>

[Severity: Low]
Should this cite 61bed0baa4db ("fs: dlm: use a non-static queue for
callbacks") instead?

Commit 68bde2a67a6d ("dlm: implement LSFL_SOFTIRQ_SAFE") only moved the
existing WARN_ON_ONCE(1) checks from dlm_add_cb() and dlm_user_add_ast()
into dlm_get_cb().  The warning on dlm_allocate_cb() failure was
introduced by 61bed0baa4db ("fs: dlm: use a non-static queue for
callbacks") and converted to WARN_ON_ONCE() by 740bb8fc10d2 ("fs: dlm:
ast do WARN_ON_ONCE() on hotpath"), so the current Fixes tag misses
older stable trees.

> diff --git a/fs/dlm/ast.c b/fs/dlm/ast.c
> index 7dd38e15bd25c..3d5c28e46c18e 100644
> --- a/fs/dlm/ast.c
> +++ b/fs/dlm/ast.c
> @@ -126,7 +126,7 @@ int dlm_get_cb(struct dlm_lkb *lkb, uint32_t flags, i=
nt mode,
>  	struct dlm_ls *ls =3D rsb->res_ls;
> =20
>  	*cb =3D dlm_allocate_cb();
> -	if (WARN_ON_ONCE(!*cb))
> +	if (!*cb)
>  		return -ENOMEM;
> =20
>  	/* for tracing */

[Severity: Medium]
Does dropping WARN_ON_ONCE(!*cb) here make an unrecoverable callback drop
completely silent?

Despite the commit message stating that callers already handle -ENOMEM,
both call paths -- dlm_add_cb() via dlm_get_queue_cb() in fs/dlm/ast.c
and dlm_user_add_ast() in fs/dlm/user.c -- return void and silently
discard the callback when dlm_get_cb() returns -ENOMEM.

Because queue_cast() and queue_bast() invoke dlm_add_cb() after lock
state transitions have completed, a dropped DLM_CB_CAST leaves kernel
users or userspace readers in device_read() permanently hung waiting for
completion, and a dropped DLM_CB_BAST blocks cluster waiters
indefinitely.  Removing WARN_ON_ONCE(!*cb) removes the only diagnostic
when this happens.

Consider either replacing it with non-panicking error logging (such as
log_error() or pr_err_ratelimited()) or making callback allocation
resilient via preallocation or a mempool, and updating the commit message
regarding caller error handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101130116.9042=
06-1-ptilopsis@cuc.edu.cn?part=3D1
