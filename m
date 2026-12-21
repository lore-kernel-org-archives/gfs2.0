Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857150;
	b=Tz8G1D72lB3xILowscbcOWJf9EiUySPRGWRRlLr+YKTDT42zIDQPq6VcO0wJe72TDrnS
	 ukX2izd0CqND0kZXDSKXUAv2eK9YoTyP5MSRI4ZDAvej+IVnYIDTsRONxs0sN7cn4TchU
	 YFZuzhj2+GpQf/zukXDyens0lAZMxLm3SWdSOqBEjasNNbSvVqMdti10ywZ9/EWRD+CCg
	 ztCQliB720folKkCWLJwmfaRz4FU9rZZev6rFzuTRyE+V7SB6kMA1A4ByTyWstSJM2PpV
	 CiILk94mAvhsTJ5PwxYEpygybdSJUcVuGg4OqACWXbzEIEvn2ToRfjq82y6pZmFKS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zb4+n+2rFJmz4CFXCKdYmIZxSpquhtcMYt0DHcqerE0=;
	b=EC4+UOya7XE2n17iqWZrxMMbGP3qSkN/PfO4cOc1RiY6SzLZg5Dx1wfEc8PD/QhFsnXy
	 zOljbXhE1wYxqycYjzD4PcnaA56aHjlI3T99X5sMgBudcBfXhS+qaRpsyO4yGIC3n1s9w
	 zxvJFszVDSEkz+KbpS+DnF3jTfBMOasGG5mPkdVx/5gS9vTHGRX8QsfR/cMm9ps4bBVST
	 UxueNF1TUFWFDOu+BwiD/i/DYmiTAUV751hnkDA8mqibBwMPdHeX4ufIa8j2V+qE5eQ0V
	 x2VJUw0mqb92LjsTM3dVy1LEJhfNwgXOC9HRm99IallYSXvd55kA6chGLkl1iUezDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MoH6y/Uk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EC1606A31A
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 12:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MoH6y/Uk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D601F000D9;
	Mon, 21 Dec 2026 12:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857150;
	bh=zb4+n+2rFJmz4CFXCKdYmIZxSpquhtcMYt0DHcqerE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MoH6y/UkEcL9lhtgiK6tJye+ueWk9egZSlRQEergSn/E3UGpz3LyO7ZlZtPU+Zkec
	 OwkRkr5/AiNsEWaX1xSyWAyLiTjydPNFL2mDJHdCcpr1S6pf1yXwQqUIWZCJ8hhOnu
	 fJeVrzvPvp0onRphWWJnm57cBGlQ2L0GYiw2WthoJtl8u9R4xVqZQTUaCqHreFHdNs
	 LuAxTaM8lhWBGdbWL4HeYS/C3wVha+7WRl9/Q1/nBc8WcMxKRVL8CcUIwY0Hr9+QLp
	 TAUieMuO6Z9NYK2I700paiuamOmFbXldPzt6zBVmFzW3w5JeruU+uUWNcC/wgav3NO
	 D2WY3gQoAjtxg==
Message-ID: <sashiko-outbox-281642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: pair clear_and_wake_up_bit() with
 test_bit_acquire() for HIF_WAIT
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, "Andreas Gruenbacher" <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn>
References: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 12:45:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gfs2: missing Fixes trailer for commit 6802e3400ff4
- [Low] gfs2: stale source line numbers in commit message
--

commit ca907c80731a58590f621f95e90d5a58ffb6922b
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> gfs2: pair clear_and_wake_up_bit() with test_bit_acquire() for HIF_WAIT
>
> gfs2_holder_wake() clears HIF_WAIT with clear_bit() +
> smp_mb__after_atomic() + wake_up_bit() (fs/gfs2/glock.c:327-332),
> while gfs2_glock_poll() checks HIF_WAIT with a plain relaxed
> test_bit() (fs/gfs2/glock.c:1542-1545).
>
> Callers such as gfs2_upgrade_iopen_glock() (fs/gfs2/super.c:1252,
> 1257) poll gfs2_glock_poll(gh) and then inspect HIF_HOLDER
> (super.c:1267) and gfs2_glock_holder_ready(gh) (super.c:1273).

[Severity: Low]
The source line numbers cited for gfs2_holder_wake(), gfs2_glock_poll(),
and gfs2_upgrade_iopen_glock() are stale and do not match the current
tree or the diff hunk headers.  Since the function names already identify
the code, could these hardcoded line numbers be dropped?

> On weakly ordered architectures (e.g. arm64/riscv/powerpc), the
> relaxed test_bit() in gfs2_glock_poll() does not provide an acquire
> barrier to order subsequent reads after observing HIF_WAIT cleared.
>
> Use clear_and_wake_up_bit() in gfs2_holder_wake() and pair it with
> test_bit_acquire() in gfs2_glock_poll().
>
> Not build- or runtime-tested on a live GFS2 cluster (patch context
> verified against current mainline).
>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a memory-ordering bug introduced when gfs2_holder_wake() and
relaxed test_bit() polling in gfs2_glock_poll() were added.  Should this
include:

  Fixes: 6802e3400ff4 ("[GFS2] Clean up the glock core")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179785665395.729657=
.2275395529584538916@otcaix.iscas.ac.cn?part=3D1
