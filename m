Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894587;
	b=UmJRO7iM2iDGstZJN0rk3A1gl7c25My9iEP3VyWbAVtD8PetryCt9WxK+KfBqJbVzSeX
	 syxPuAKjxr2HLBHTjZj5uzlhVuAozAavSabnwbjsyy/iNHxTydqq/hqy9NNW70/ODGLF1
	 ELxX/VDs9CZqR8839yHvxcMXorBKwCAl1+47ubXh45Br8Nj5DPx0IAvRseqF9i91bVRra
	 MyKR6z5iaWnMatE/QpZIKLjLBRKGvuyRkqqDIRQZN8VWFG5BaVDslwwgoNieLO+zo6qyv
	 wWv/SIY4Azt2t0FuO6osZ+RxoVY+kUX7yePiD9tR2jxbbejeFw86fcNEqsLwR2Ymqkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QmRXXxHdwsqOg5J4at6RFcwdIyfkPnk58hiEOVOqzfo=;
	b=FrjzjJGtQRdWYd5Wr0QX1jkiPsSP8Z6x3EkS12qdzcePxgJehWuzkRGMRfuhMzLuoz0T
	 IhkxOMTTlF1bv253Yev3rAZKI0mttbm0yBL2nCutTrOnvfMA/FlyXJlC1SuOvA6VG7szr
	 8bh2Zlnzt+TFn6LZ62qCtS3ZIYdG8KYFvtLrMKaavdaOpgD9Pch46dYW5bZdKuSfErSWw
	 v6XOPMeXVUR/HNboelpdxiewH6ACJxoOaLopmcJIHikMEPHzsTwNr6FBNEu5/rW4b2qe6
	 /ETJY3A1XMkQZwL/IFce7vbsWXR0hzqojf22oAQqduDf1WAnH1Z5FUuihxaZoUUa/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiHjV4Ua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE532606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 12:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiHjV4Ua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271DC1F000CA;
	Sat,  2 Jan 2027 12:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894587;
	bh=QmRXXxHdwsqOg5J4at6RFcwdIyfkPnk58hiEOVOqzfo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RiHjV4Ua+SQQ2ZKw5G9aigvm7uroNOShJKkKJoxxZC7P//ah3LEAdtqfpIpvRRXwV
	 CoBn11L66FTYrLwM9Xef2cXnOMi5glo4jzPpEmc7t7EkpCk3DdR17ec+VyWnAaU8Zg
	 R/3MqFSig5Vp3PQa30dGr+zjBRe0CpsYv6STAZxe1AiwUBk5FzMpyU5GAHwiPpQS7/
	 IEgONv4kXmZKFXxpu9Fc20vlP2EiWd0gqVT+eOnOPWOgBerPazrK7rkcBJoqTZxoNG
	 Yg26o3GA1aCO8VA/LlORdJOQFKgUGiXzJB3zOY4DwKIY/jf5oWSdm8aPxcuUEB4/e6
	 lj8qRgE13uRiw==
Message-ID: <sashiko-outbox-295416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dlm: validate target nodeid membership in
 dlm_user_purge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <20270102124259.1392968-1-ptilopsis@cuc.edu.cn>
References: <20270102124259.1392968-1-ptilopsis@cuc.edu.cn>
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
Date: Sat, 02 Jan 2027 12:56:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dlm: dlm_user_purge() still races with lockspace teardown
--

commit 73ba655bd20bb72f3d051ca34a715d5b885146b7
Author: Yihuai Zhang <ptilopsis@cuc.edu.cn>

dlm: validate target nodeid membership in dlm_user_purge

This commit holds dlm_lock_recovery() across both branches of
dlm_user_purge(), checks dlm_is_member() before calling send_purge(),
and takes ls->ls_in_recovery for write around member and midcomms
teardown in release_lockspace().

> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index 934afc93464fc..ca9fd88f77f1c 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -6298,16 +6298,19 @@ int dlm_user_purge(struct dlm_ls *ls, struct dlm_=
user_proc *proc,
>  {
>  	int error =3D 0;
> =20
> +	dlm_lock_recovery(ls);
>  	if (nodeid && (nodeid !=3D dlm_our_nodeid())) {
> -		error =3D send_purge(ls, nodeid, pid);
> +		if (!dlm_is_member(ls, nodeid))
> +			error =3D -EINVAL;
> +		else
> +			error =3D send_purge(ls, nodeid, pid);
>  	} else {
> -		dlm_lock_recovery(ls);
>  		if (pid =3D=3D current->pid)
>  			purge_proc_locks(ls, proc);
>  		else
>  			do_purge(ls, nodeid, pid);
> -		dlm_unlock_recovery(ls);
>  	}
> +	dlm_unlock_recovery(ls);
>  	return error;
>  }
> =20
> diff --git a/fs/dlm/lockspace.c b/fs/dlm/lockspace.c
> index 2dccd080a10f6..5e3a614bd82d7 100644
> --- a/fs/dlm/lockspace.c
> +++ b/fs/dlm/lockspace.c
> @@ -758,6 +758,7 @@ static int release_lockspace(struct dlm_ls *ls, unsig=
ned int release_option)
> =20
>  	dlm_recoverd_stop(ls);
> =20
> +	down_write(&ls->ls_in_recovery);
>  	/* clear the LSFL_RUNNING flag to fast up
>  	 * time_shutdown_sync(), we don't care anymore
>  	 */
> @@ -768,6 +769,7 @@ static int release_lockspace(struct dlm_ls *ls, unsig=
ned int release_option)
>  		dlm_clear_members(ls);
>  		dlm_midcomms_shutdown();
>  	}
> +	up_write(&ls->ls_in_recovery);
> =20
>  	dlm_callback_stop(ls);

[Severity: Medium]
Can dlm_user_purge() still race with lockspace teardown here?

CPU0 (release_lockspace)          CPU1 (open lockspace fd)
do_uevent(ls, 0, ...)
dlm_recoverd_stop(ls)
down_write(&ls->ls_in_recovery)
clear_bit(LSFL_RUNNING, ...)
/* ls_count > 1: members kept */
up_write(&ls->ls_in_recovery)
remove_lockspace(ls)
  wait_event(ls->ls_count =3D=3D 0)
                                  device_user_purge()
                                    dlm_user_purge()
                                      dlm_lock_recovery(ls)
                                      dlm_is_member(ls, nodeid) =3D=3D 1
                                      send_purge()  <-- sent after leave

When ls_count > 1, release_lockspace() skips dlm_clear_members(ls) under
ls->ls_in_recovery and leaves ls->ls_nodes populated while
remove_lockspace() waits for open fds.

Because dlm_user_purge() does not check dlm_locking_stopped(ls), an open
fd passes dlm_is_member() and calls send_purge(), hitting
WARN_ON_ONCE(!dlm_is_member(...)) in _receive_message() on a peer that
already removed this node after do_uevent().

Even when ls_count =3D=3D 1, if dlm_recoverd held ls->ls_in_recovery for a
stopped lockspace, dlm_recoverd_stop(ls) releases it before
release_lockspace() re-acquires down_write(&ls->ls_in_recovery).  A
waiting dlm_user_purge() can run in that gap and hit WARN_ON_ONCE().

In addition, after dlm_midcomms_shutdown() resets peer node->version to
DLM_VERSION_NOT_SET and releases ls->ls_in_recovery, a local purge on an
open fd with remote-mastered locks still reaches dlm_midcomms_get_mhandle()
via unlock_proc_lock() -> send_unlock(), hitting WARN_ON_ONCE(1).

Checking dlm_locking_stopped(ls) under dlm_lock_recovery(ls) in
dlm_user_purge() and clearing members unconditionally in
release_lockspace() would close these teardown windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102124259.1392=
968-1-ptilopsis@cuc.edu.cn?part=3D1
