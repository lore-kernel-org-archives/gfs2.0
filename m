Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134207;
	b=ny7iu3YZgUQmI9IEn8rLlirOEQkof+nADEB7Fu8tBNytRYHoaP+lffc0X9QNtW8uLOr8
	 Eud/3Uwa3HK0BteB7DcYXnusBc+SMW0SUbYyp15WP1ZYsdFkKsQWsxD8fnt3Md6KhadAB
	 HnUPJWaHgAgXN3KHGLxSBoA4/nSx8Zucf7BxwdBuh8re4Ihel6XvlY/ElNIOVNSZ0jX/R
	 Bqvme37orKISgAuzc9MPtrwpOo2z9igl7KynRJTOUkRhMVQ3Orago7VroZoXLkQfbZpuB
	 HH9ovf+ScK/nttHGVQOkwY9n0OM8sLpldYyWqCaheg4moe1e7NkABWknHdMvwsnjoTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134207;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=wUn+xjZf2RkrQlQVay9SAxhBzw97XvANLaoAjYC66lg=;
	b=uX+nZZoKQ/5yfYkDifrvabq5wHIhrlYL8HQkdLqk8yPYPiYMUqi5bf713xqqt73k2VPA
	 DxjdAvFGC8OGYjXpkTLv6wifR5m0wzX+lSaU2c+Zv+XipLox3Jk1jJnNzcThhp7Sxzgtu
	 4M98SjpfMwMCIEcGSGRPuOf66jsrQe5+wznTI5Md3cCqw7Gc8I2ytghViqbgg+ge/V5Ni
	 CTCPwEr3A9CkIdnCuPKp47NQciNO1sVTx3atLylauhuiaVd0d3Lmw7FPfRezwzSkbFWet
	 vBOXDWxOFIrDBwXN459+hA5cgTD462zRlUhJVoQjdYWQ1aJCTt+Ye/lunhSPQdb72pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhl5kmtJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CFC606A327;
	Thu, 24 Dec 2026 17:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhl5kmtJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B631F000DA;
	Thu, 24 Dec 2026 17:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134207;
	bh=wUn+xjZf2RkrQlQVay9SAxhBzw97XvANLaoAjYC66lg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Hhl5kmtJFJvuPoL6yo5No/GJTP6V6IskKljCpZAMqgoivukWQDw00QzDIGCeikSzx
	 l7i6cHmnTi3FFdFmbRZpEec3n1iJ5AqNeReeW41RbZHFKwLx+URrWGwKjuEHLKCaYy
	 eIPmJoOQM/SfJg4lV26M8MMay1EMTGKLv4uwO89pELe1ykQnvuXN3uRcutHxch4P3L
	 6DMOk03ZPKRB/ppu4pBdRE69mwhuSCWElupLpx9DYu+MBsw2A/zPpYfdWom0v0UTsE
	 EotYXHDpBr6ms4UcRLjgaDLhwm9mGTtDLOoeOM6GWYlXfUVakGHv5QeY11MuP1rMmS
	 piDVJJzWi5oRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3FF7B380820F;
	Thu, 24 Dec 2026 17:43:27 +0000 (UTC)
Subject: Re: [GIT PULL] gfs2 changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261224115324.3339783-1-agruenba@redhat.com>
References: <20261224115324.3339783-1-agruenba@redhat.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261224115324.3339783-1-agruenba@redhat.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gfs2/linux-gfs2.git tags/gfs2-for-7.5
X-PR-Tracked-Commit-Id: 8252bbf0d6b58349ed2e246cca139bf5430c1002
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
Message-Id: <179813420573.54998.15450846621155816221.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 17:43:25 +0000
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 12:53:23 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gfs2/linux-gfs2.git tags/gfs2-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a79543c10b2022bbe6bc557a4c2f945f3b959e9e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
