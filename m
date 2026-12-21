Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831045;
	b=H5gYEKeDSuH5jJ4o3nU2DBUiehb35qazskQCN8LFftgYBM8W4Bqpu1nf3rAHQy/5PmQw
	 YjGqjIV3v/m8X9gZk42mkUjpKrjIIP49RlZ79azDILl/QMZxlz4nY+Mt5EBGusJfHuA7U
	 Q7RESdUJE6BjC1vTWwky8pdp/iSA71sxHzKudnXgBWS5a+85otIWA67ffBfeyXs7tNy+g
	 oL9/rFKja6AlwbeVivEPCvzgxFdRTlvnffcmaUemPt4RSaJIeIHuPvdkqBLEMDlJJfx+o
	 7pYLwzLWLgMwYukQxri8Kq3zxP/8A1Iszs1pe5sdYlvnXk+f8EBwORapppai10fnfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=85lyYi/LlcfPQds+BypNQjscApQJwV0POEsOClOtw7k=;
	b=QLgsr9aqj3qnmUqyG5293+ayx7n0cJ42nQREuSW57Sng6mY5aIcwVafYsEDM4+n/i5W2
	 p1iaHtMckMXUgUgvsFpnj7Zj0ZPAYLvx1mLLvoJnWHcr23Zsw/Ll1oMr8PIXhY9XHFNbG
	 oODCXM9030fW0vxTA0cA9Gdewm5XmtLss90Hjz0das3A3HJ+QQq+ZZTvRndCkMcgqeaKN
	 iOs4w0Pk8zzJpay8hqFG9D8hkYA2skcjlmPG2o7MAU2A7G5Bw8O2RnO8b8GtoI/hmzM47
	 78bhf1gy6cS4xzdx5vSsj19hIUEZbNlWKrxy0UZLaE4WEcm1GiArmYoBg34QXUmhYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o28n4fkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256A4606A334
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 05:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o28n4fkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D1A1F000D9;
	Mon, 21 Dec 2026 05:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831045;
	bh=85lyYi/LlcfPQds+BypNQjscApQJwV0POEsOClOtw7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o28n4fkS+hoMCw/BcF4i1zFpRYnGI/IdX9DQ6EbyAvO9Hz+TDjh+WVFCgp6KplboV
	 IbBiIiU/PX4jCfPDq9jkMuOTUPHLlHGrbe8anZ3T4L7arRm+xpoh9zbHQPbE3ojA1f
	 yqJqkpl8pkNKku2U6hGx7xum6ESgKvlioRZJmaOpHfJRdt0fIDSXdH5sLCKVXqXxtC
	 aqwnZ8GB7p1+C+M/lCxu5Fi4ZzBOEE2+re9T3o68VD+9Zpjdpa+Q2BYm5xiSQSfAQA
	 VAAWf8xkhB5SyfTiyksQj/B4AoxAJySBT6CybJlFhiM+fGBk7PZ+zizbf52jZh9a2T
	 3eqV2C6Xh0khw==
Message-ID: <sashiko-outbox-280958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gfs2: add smp_mb__after_atomic() before checking
 sd_log_blks_needed in gfs2_log_release()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>, "Andreas Gruenbacher" <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn>
References: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:30:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gfs2: commit message contradicts gfs2_log_release() code and
  line numbers
- [Low] gfs2: missing Fixes trailer for commit 5ae8fff8d031 in
  gfs2_log_release()
--

commit fede1c88937cc30c34bd29649a55f71315d356c5
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> gfs2: add smp_mb__after_atomic() before checking sd_log_blks_needed in gf=
s2_log_release()
>
> Insert `smp_mb__after_atomic()` after `atomic_add(blks, &sdp->sd_log_blks=
_free)` in `gfs2_log_release()` (`fs/gfs2/log.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/gfs2/log.c:473`
>
> ```c
> {
>         atomic_add(blks, &sdp->sd_log_blks_free);
>         trace_gfs2_log_blocks(sdp, blks);
>         gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
>                         atomic_read(&sdp->sd_log_blks_free) <=3D
>                         sdp->sd_jdesc->jd_blocks);
>         if (atomic_read(&sdp->sd_log_blks_needed))
>                 wake_up(&sdp->sd_log_waitq);
> }
>
> /**
>  * __gfs2_log_try_reserve - Try to make a log reservation
>  * @sdp: The GFS2 superblock
> ```
>
> Analysis:
> Dekker missed-wakeup defect in `fs/gfs2/log.c:468-474` (`gfs2_log_release=
`).
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Does the verification description match gfs2_log_release()?

The Verification section describes an AArch64 release-only clear before a
waitqueue_active() load, whereas gfs2_log_release() performs an unordered
atomic_add() on sd_log_blks_free followed by atomic_read() on
sd_log_blks_needed.

That distinction matters because smp_mb__after_atomic() is only defined to
order unordered atomic read-modify-write operations, not release-only
operations (which would need smp_mb()).  The line numbers cited in Affected
Location and Analysis also do not match gfs2_log_release() in fs/gfs2/log.c.

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes a missed-wakeup bug introduced when gfs2_log_release() began
checking sd_log_blks_needed after atomic_add() without a memory barrier.
Should this include:

  Fixes: 5ae8fff8d031 ("gfs2: Clean up gfs2_log_reserve")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946959.383472=
6.9439892894269840582@otcaix.iscas.ac.cn?part=3D1
