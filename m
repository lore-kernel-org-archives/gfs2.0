Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583576;
	b=Kvq4SozYSoA9ZasbupJaGwOA6aoas9oDGzi+xnXmXfAfXf0+NU4UhTKYqDC2AqKj/i8C
	 iTnZ6yVkLyHcdXUyk+BkKRLd92FWXEPS76KWAfsHJ+UBeC4aWyFfGff9bc0Lwtmykou7S
	 w6KlLLDolgIygXsRZ1f7OUFFHgitm71oxiBHkMH6CyhfNUjShpFoI+Xb29z874KcBNjUo
	 InpUtGar4EHab6/jQexEdkuaBYTs45A1A9cFfJQPc805lD+v3jvBXIn/7ml4TwMdxpvHY
	 /B5DptUgg4KvJ2bCLphibWtergq8Bo2R7xViS3gXdIrMOh9ce8lD6zbkW8QDxUNdJ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7VAbdO0U8dOsXS5pcOcUVXCL2NNhVWTFD1IQBbs1MxA=;
	b=BfjPjMPA98t9pTJbDEWUIyhCGlDR+35Ct0eUfBI5kWscqlXXy76Oiuu+jS4WWGc66D4n
	 OspZ8kkUs6BvnTl4FazfGhjYfcHtRe7YpkRhZM0dgH3Q5mrvdEKJW+STykIHmOlc2AsEP
	 DEJZGEeaCouu4+67AFKdjrwppuAxws0LKf5haJ4TwB6dpT5ETLGAEKsvroPCsE12k8diA
	 WKzsccTAEkcklxRMCKjtVKRWoYZOEZTtUVyGHCSVGISATdgQ77Yk8XbWjJRPMdM+8QNcG
	 TvGvCt5hq1f0IXJDGvD6O3ReBbi3o/j2x7IMfQ3jI8e1gZWwiETqn+jtDQS3dIz2J7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCDSEk+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C55606A331
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCDSEk+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845841F000DB;
	Fri, 18 Dec 2026 08:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583575;
	bh=7VAbdO0U8dOsXS5pcOcUVXCL2NNhVWTFD1IQBbs1MxA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VCDSEk+5ZDIV6jYDFUEeATnjJ6doHEv0qFTirTHFYX+91H7Co0KNHq394+YuBflAI
	 PrSvHYhq9BicKPuOcq/BINoNGgiiT5n+JVNlJ1HEk45/5hYmi2qFU/VrUtOHjxrJcZ
	 QcIVtLyb+KsgUD8EJt1j0F798JFGxqZdeonOs7bbsUcBhQWfF37SuNRFixXpQAPGBv
	 W1/MwQfVd7Ychz7Agc1yckzI08mY6hBZV+cj42zGSKIaKaH7jxccjJJ4EXfFkWpgAL
	 MvjM0syxxruu4ZzzxMi2U8iJIPa56pPgOG1Hws/MADlE9jHI7A/hJm43SRRRld7LDu
	 sll5sNxqHdekQ==
Message-ID: <sashiko-outbox-277031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in
 gfs2_inode_lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiaming Zhang" <r772577952@gmail.com>, "Andreas Gruenbacher" <agruenba@redhat.com>, gfs2@lists.linux.dev
In-Reply-To: <20261218083232.251194-3-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
 <20261218083232.251194-3-r772577952@gmail.com>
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
Date: Fri, 18 Dec 2026 08:46:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] gfs2: discarding mismatched I_NEW inode breaks stale NFS
  lookup caching
--

commit 362d4cc4e7b5e0a9ece836d663de7d8f81e43ac9
Author: Jiaming Zhang <r772577952@gmail.com>

gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup

This commit checks for a no_formal_ino mismatch during DT_UNKNOWN
instantiation in gfs2_inode_lookup() and discards the newly allocated
inode via iget_failed() before unlock_new_inode().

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

[Severity: Medium]
Does discarding the newly instantiated inode here cause repeated stale NFS
lookups to thrash cluster glocks and remote page caches?

When a stale file handle hits a block reused by a live inode (di_nlink > 0)
with a cold glock LVB, retaining the live inode on the VFS LRU lets
subsequent lookups via gfs2_get_dentry() -> gfs2_lookup_by_inum() find it
cached in iget5_locked() and return -ESTALE in memory with no glocks taken.

Jumping to fail calls iget_failed() and drops the inode, while the LVB
stays cold because gfs2_inode_remember_delete() only runs on unlinked
eviction.  Each repeated stale RPC then re-runs the I_NEW path, taking the
inode glock in LM_ST_EXCLUSIVE, checking the rgrp, and reading the dinode.

If another cluster node is actively using that live file, each repeated
LM_ST_EXCLUSIVE acquisition forces it to demote its glock and run
inode_go_inval(), truncating its page and metadata caches.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218083232.2511=
94-1-r772577952@gmail.com?part=3D2
