Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798808985;
	b=F/wCwk0q7NHRUobpC8g8IG6o8pPhgLsGFODhoGzxQ9c0jBedRy8ovg+Y+m/0S/I56O8R
	 1gAbVz4tGXE8/O9+yS0GbIQ92EEo+mJWb/AC+y8SovC03vZJOUorFJ0kf9poj08KAimKH
	 YjaH4UVhiHpgE5aZwyFSFuXXUAQnwQQva+pPeTUWz2wBbgelAhj4AT78VHvOrF2CG0gWA
	 eBFcnxuCovlDyYKIp1Zi66iAVNr22gF0HtETvIa07UGnjLFnJvDICPUNMW1HyklEUZOJ7
	 pFqOKKvp6L7h0cpjUltnbAss8qpXHmHjFx54ltYK3bEEm89lY2XfeqYtqBVCqxylh8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798808985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/HfUb+7qutm/iV4GKsNuHJBKHx/VtJIOG5Ckxus3Rqk=;
	b=lgwtEZ0jENGRhGwwjaOLhnU/JZqsmeXA/5Vw8k53m0M+6WN9kyHUpir1C01HCF/EYvjp
	 BTnzygVvH/VGv6/vRAzwbkCyAgaQhyBahHtU2yUhniZfgan0NpOLWk+rSQVHEs4xzDxIU
	 +P1Yo+pKqcg5ZOp/x4yfQvVIXBFN5NoGh8Q+W4ONADXCqUKBV2jtYAEbq5Ds2e3pshSH5
	 0Pma+rqiH769JKen1zKEOTPaxT2ZVRYc0yWKNhVbsu/wF2kwerIQ9jZE/3rBoevTKhrZh
	 FmFUmKYTY4wq3UTNI03sbNPhVjnb7zmkRakTSOoB6dvknHALd3oJcrkEPqrbLHUeuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adVYkOWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46F3606A684
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 13:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adVYkOWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2F01F000C4;
	Fri,  1 Jan 2027 13:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798808985;
	bh=/HfUb+7qutm/iV4GKsNuHJBKHx/VtJIOG5Ckxus3Rqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=adVYkOWPB8TOP/hMAdRk++FqTyrN/VGFIBWiaGS93nWAwt8cS6e3dLKv9zPMgSsLo
	 OkZR9PPJPNZCuX3m5VndGV88FLhRS5Sp6OC/0KjqdyNv/8uBJ85f6Z4AVLnEFXlURr
	 nDWPIrsB4d7obR2cVqXXvR8YVBURXxCPxtDPhQR9CqUzBJncaLsSxaNL8QqeA21oBC
	 8AKURrOIaw66joy8gW13Q3hQ11DS0NM2HW/7P36lpNyjrnYrTmdTWZctMhabYk1gS8
	 Sqmp1hwFK/vuH5/3b3mQlbEh5zrvYABhVzU/NBnyLLjmkinTyT5hrgRZOryU//1PQA
	 rJECJtKvT/hpw==
Message-ID: <sashiko-outbox-294720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dlm: validate target nodeid membership in
 dlm_user_purge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <20270101125200.903293-1-ptilopsis@cuc.edu.cn>
References: <20270101125200.903293-1-ptilopsis@cuc.edu.cn>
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
Date: Fri, 01 Jan 2027 13:09:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dlm: nodeid < 0 check in dlm_user_purge() rejects valid
  unsigned nodeids
- [Medium] dlm: dlm_is_member() in dlm_user_purge() races with
  release_lockspace()
--

commit 631fd2380bb5be52cfb10da36148bdb72d93be94
Author: Yihuai Zhang <ptilopsis@cuc.edu.cn>

dlm: validate target nodeid membership in dlm_user_purge

This commit rejects negative nodeids in dlm_user_purge(), holds
dlm_lock_recovery() across both branches, and checks dlm_is_member()
before sending a remote purge.

> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index 934afc93464fc..cb1e0b170aba6 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -6298,16 +6298,22 @@ int dlm_user_purge(struct dlm_ls *ls, struct dlm_=
user_proc *proc,
>  {
>  	int error =3D 0;
> =20
> +	if (nodeid < 0)
> +		return -EINVAL;

[Severity: Medium]
Can this check reject valid unsigned 32-bit nodeids?

struct dlm_purge_params defines nodeid as __u32, and device_user_purge()
passes params->nodeid into dlm_user_purge() as a signed int.  Configfs
(make_comm() and make_node()) parses nodeids with kstrtouint(), so valid
nodeids >=3D 0x80000000 (for example IPv4-derived nodeids) become negative.

This breaks local and remote DLM_USER_PURGE for such nodes by returning
-EINVAL before checking dlm_our_nodeid() or dlm_is_member().  Since
dlm_is_member() already rejects unconfigured nodeids regardless of sign,
dropping the nodeid < 0 check avoids this regression.

> +
> +	dlm_lock_recovery(ls);
>  	if (nodeid && (nodeid !=3D dlm_our_nodeid())) {
> -		error =3D send_purge(ls, nodeid, pid);
> +		if (!dlm_is_member(ls, nodeid))
> +			error =3D -EINVAL;
> +		else
> +			error =3D send_purge(ls, nodeid, pid);

[Severity: Medium]
Can dlm_is_member() race with release_lockspace() freeing ls->ls_nodes?

When removing the last lockspace, release_lockspace() stops dlm_recoverd
(which releases ls->ls_in_recovery) and calls dlm_clear_members() without
holding ls->ls_in_recovery for write, before remove_lockspace() waits for
ls->ls_count to drain.

An already-open /dev/dlm_<lockspace> fd can still enter dlm_user_purge()
via device_user_purge(), acquire down_read(&ls->ls_in_recovery), and walk
ls->ls_nodes while clear_memb_list() unlinks and frees each dlm_member:

CPU0                                CPU1
release_lockspace()                 device_user_purge()
  dlm_device_deregister(ls)           dlm_find_lockspace_local(...)
  dlm_recoverd_stop(ls)               dlm_user_purge()
    /* releases ls_in_recovery */       dlm_lock_recovery(ls)
  dlm_clear_members(ls)                 dlm_is_member(ls, nodeid)
    clear_memb_list(&ls->ls_nodes)        find_memb(&ls->ls_nodes, ...)
      list_del(&memb->list)
      kfree(memb)                           memb->nodeid  <-- use-after-free
  dlm_midcomms_shutdown()
  remove_lockspace(ls)

This causes a slab use-after-free or poisoned list dereference in
find_memb().  If dlm_is_member() succeeds just before teardown,
send_purge() can also race with dlm_midcomms_shutdown() and trigger
WARN_ON_ONCE in dlm_midcomms_get_mhandle().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101125200.9032=
93-1-ptilopsis@cuc.edu.cn?part=3D1
