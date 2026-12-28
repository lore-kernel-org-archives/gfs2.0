Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463514;
	b=oT6HbRE0TFByWhGfEZJbkLy4IlKRjlgPxHqOAtd+w90p3DKmsEjLtIZ3ksi0+dqYznmR
	 fDarQs24mZtbEGUesSZ0MNlrF5yQcyc4DbnwT8bD3HstWPvnsRx1AVxRsXiRoP2ASA3BY
	 RRHG/COkl3sdD5IK+BU3H3N6OY11UaFNGgs1v6QDDpTI2v+haKuJJ14UNV9sJDzQajoEM
	 7SASx5H62qnKggMR9nBznC9LRlc9A0KpBJVfyWzkdIqELJsCnEzKQGnf0vkXT/ytzgzg3
	 MYYACwzWo755YIrwZMR1LqD9GUt0ooRnzFt07t7eYBQcag6irQHiS+2oRnRfUb6wHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MK99+8oG6OAxqrlx2phdTLvB5QdGWSBh3pG5Y4HVJaA=;
	b=IjLNEif3DKgADYzh3tpYqbRiY8oErNpG5Iq8fbnlJstz+QQhRNZruO2M1P1cYW4r7hp0
	 ytlgIddNuLTV6wYd1dehYkAGLy7Bqj17vqN2aydUXMkQSGXix9xCmQf/CRA79T+43l7Hj
	 f82C0Lqta0EX9ynJqOXORuNOR8A3hsRQ+ysnrvEfXdvavzjk22E+SzrG9l4xQ/Mrqhr/r
	 7vkfbsXi6405mWvCP2ohcPiw/t0suwnN7TgutivYwj5gcrq35BhyOtCZ5bG/B1Dx04alE
	 RqpNdvFrdFT9frnW/vvtshbmaV7Ccy3rvGu5cR9QsiYZQYeeGtPqxZIX25OXwNPvOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/8MbEtu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61738606A31F
	for <gfs2@lists.linux.dev>; Mon, 28 Dec 2026 13:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/8MbEtu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136531F000DA;
	Mon, 28 Dec 2026 13:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463514;
	bh=MK99+8oG6OAxqrlx2phdTLvB5QdGWSBh3pG5Y4HVJaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/8MbEtukrVb4FsXnrG+qDgU/oL7pKMbKOqyl2Dlu4vhvHj8u96IgTdzuRsLkq9Pb
	 74gYXD7/FeUxOj2Nfy5lWIe7bJ5Buiak7/qGGjg3n7wuQEWXazeGaY2MuPLM79kI7e
	 G6F5jeb91jDUfpiQTE/8TGcviWBs372tgrtRVDt94xTDkp+uSFAqinOuNoSRSsAgFg
	 j7Sw3CDcBND2yoZDI047uBGpWN1GPxmTZsHI0a5YlFdjKvgo7a2vbTeUvHWO4WSRIT
	 1gncLEioZAkp0L+H175xSwoyFo5z7Ln2E9MwVhKk4DPIE70PrgRdwlCpzBHp8CMuB3
	 ldIfq9kLeZaGw==
Message-ID: <sashiko-outbox-290427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dlm: serialize listen socket data_ready callback with
 sk_callback_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>, "Alexander Aring" <aahringo@redhat.com>, "David
 Teigland" <teigland@redhat.com>
Cc: gfs2@lists.linux.dev
In-Reply-To: <179846272443.393.13221224933193364149.dlm-lowcomms-listen-callback-lock-v1@b4>
References: <179846272443.393.13221224933193364149.dlm-lowcomms-listen-callback-lock-v1@b4>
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
Date: Mon, 28 Dec 2026 13:11:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dlm: unlocked plain store to sk_data_ready in
  restore_callbacks()
--

commit 0012241ae90dc85c8169ca3511076d2b38ff0c8c
Author: Bin Luo <luob87709@gmail.com>

dlm: serialize listen socket data_ready callback with sk_callback_lock

This commit protects updates to the DLM listening socket's sk_data_ready
callback with sk_callback_lock and WRITE_ONCE(), and checks both
sk_data_ready and sk_state under sk_callback_lock in
lowcomms_listen_data_ready().

> diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
> index 3929b164dc0d4..837d9fbdea7de 100644
> --- a/fs/dlm/lowcomms.c
> +++ b/fs/dlm/lowcomms.c

[ ... ]

> @@ -1721,7 +1725,10 @@ void dlm_lowcomms_shutdown(void)
> =20
>  	/* stop lowcomms_listen_data_ready calls */
>  	lock_sock(listen_con.sock->sk);
> -	listen_con.sock->sk->sk_data_ready =3D listen_sock.sk_data_ready;
> +	write_lock_bh(&listen_con.sock->sk->sk_callback_lock);
> +	WRITE_ONCE(listen_con.sock->sk->sk_data_ready,
> +		   listen_sock.sk_data_ready);
> +	write_unlock_bh(&listen_con.sock->sk->sk_callback_lock);
>  	release_sock(listen_con.sock->sk);
> =20
>  	cancel_work_sync(&listen_con.rwork);

[Severity: Low]
Does dlm_close_sock(&listen_con.sock) right after cancel_work_sync()
bypass the sk_callback_lock and WRITE_ONCE() protection on
sk->sk_data_ready?

dlm_close_sock() calls restore_callbacks() under lock_sock() before
sock_release() unhashes the listening socket, and restore_callbacks()
performs a plain store to sk->sk_data_ready without sk_callback_lock or
WRITE_ONCE().

Because the listening socket is still hashed in TCP_LISTEN, a concurrent
tcp_child_process() reading parent->sk_data_ready or an in-flight
lowcomms_listen_data_ready() checking sk->sk_data_ready under
sk_callback_lock causes a data race with restore_callbacks().

Updating sk->sk_data_ready in restore_callbacks() with
write_lock_bh(&sk->sk_callback_lock) and WRITE_ONCE(), or avoiding the
redundant restore on listen_con.sock, would keep all writers consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179846272443.393.13=
221224933193364149.dlm-lowcomms-listen-callback-lock-v1@b4?part=3D1
