Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462727;
	b=XHs69DLxluFqaaa6KENGWXS9+x+J1mQH9ZgykqpO/r+WWmfLFYI3FuMq4pkLrP635MMj
	 s0ajQn45PXxrkN7QqWJG6cVyy1wMg6XuR4RwZ8KsGQFhqCG+xPVRdBbEUQs6fsvqWvyUl
	 zwl4H8/qvjqaD3TBVOWJ90VHtHttV4uS8fAI69PDiCUQAa3AvpAqrdzose42+VOPG8wUZ
	 dog7eQpXGTtjGlkk4e15ByZORlWzEHtK0pr8Px4/gRTpukpGF5a6w9Hlpvj3nehnxluFP
	 5/Es97G1WbLQKdvnD0hYIIt2Q/ffmqTWOej1MMO7Vm7dC9O/J8s2hzC+WkSS5PxJJlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462727;
	h=Received:DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=LXwq3sBL8qjwe/LF5/+aRSHtoiGhbAlkuaOCMcTk+Mo=;
	b=r4gdr1IdhcZGxvJ934SwS50ByQNM0G0kHOA7YHqnnzRVzAM1NLpbvAegLMPsnlbRh9Fl
	 OsSoh/tlMx+uI1L7XqXBCPaSKW8x6Yoyi728Bh90/V9yZvazZB4ydJS4JjPEVWJuCmTOy
	 Legvmm4k2cEApf22icyeDGpqnRGgyZ2Tllj5HL8+bwev7sVREhJrR0/zAvS5/SU4jDcbf
	 oa8XVMeKnkPr5vVrOm7GMAcvIMbaTri5ut1U0VIS8nTK48vhDDWezw+kSgU7moup1uGCo
	 2KX0xOR7ycn7Q7ocM2j8Jd25GMW+9PwZODN2VQRnEPEaz6sLjDLt9zbR7HTJaPWp7nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0zkseyl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048B0606A696;
	Mon, 28 Dec 2026 12:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0zkseyl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798462726;
	b=rBMOlBne1/vZW+wUpgcIANLK2z1ldTUy8LeD3JJ2J3noMnZXViFJPFnbtfb4Kr2EopIJ
	 cPpy3snWrM30yo8Y9v1os71+n7qYm3ohkHVxnYrungFhLUphSttawL01e8d1Ep/5RGSx1
	 KghnaC2op0yn46gcfHcQYA61orV+twAWBC5TMaKRFJ4WUAp7DV54QDK0kFfyU9csOdKOS
	 /6tVCjBlE9RgUOHqp6E8P00Zu4WBmGgBn/8rn60kObtEKyzl8B2dOHjXixQ3kEituqWFc
	 uiFhGNoHmEfFadXdiRLrqHu9rkgJdqILeFCRx8p/J+bI7RNRoqtSbHrAWJqGmwfjQ/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798462726;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=LXwq3sBL8qjwe/LF5/+aRSHtoiGhbAlkuaOCMcTk+Mo=;
	b=RV+vVo1diEYvssubMVWp0P1+VKGd3cfZwNFYqeyzCLzYRuG2M9tZVM/UwJpM2huI0SD3
	 /5UZTznxNUBfBp2K7FtEvvfxCKgXASNcMBUK7yChGGO+oPvBZ0lkM8s9qwE8LzYqDej82
	 mZJ2wQXn+x0d5ufObChibDnVCtiTJNBWyn3lz+AUIpfZ1ZjL9q2dFoYLQJbMYoYGq+yGc
	 aibZQyptR6XTy0iM2OvEKPeVqiygOAj5KuCnI200USa7i8ik/jQA7mDKw+7tPRmjQFe1v
	 T6tISjAL9jBaZ/4XvrfbUv4b7b9CNN/83/3/OewpXN7djxHn+22czvBZobUgXg4cbig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 51F371F000DA;
	Mon, 28 Dec 2026 12:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798462726;
	bh=LXwq3sBL8qjwe/LF5/+aRSHtoiGhbAlkuaOCMcTk+Mo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=P0zkseyli/0UTxIKfZ95Le9ctGtUeWo38LRXWR9KrbmFUOXSqAUH21Q4/CuKqvoeB
	 c6Op1kFMJifox4Ys7YeSgd2rGroblg0a81+w2AIQA3P2l7YkDD8V2JPP64aeXxqi8t
	 lsmhsPhybBTBAsnssJhopalOTziD6DPwN01H/WOR/LXTB3bgXy888Y9HQmr+5hEGwm
	 4+uYeym7qaRQWOBcZaWwhXE1/ho+DatUvicWJW6w2PV9Ijw6bE4SGGH2m38rqXy7UK
	 /YgS7/RDvqmlIGCJvMQ7vNAcGSgdFBId8jLt3YL1F4LnhYA67zWJ8Rgrd64C89xa6T
	 bH9QTlrjiS5bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1F215835B;
	Mon, 28 Dec 2026 12:58:45 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:51:36 +0800
Subject: [PATCH] dlm: serialize listen socket data_ready callback with
 sk_callback_lock
To: Alexander Aring <aahringo@redhat.com>, 
 David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Message-ID: <179846272443.393.13221224933193364149.dlm-lowcomms-listen-callback-lock-v1@b4>
X-Mailer: b4 0.16.0
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798462724; l=3704;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=O3GVobR8X6Lhg50N2oz0VUKdnI/gh/Gf/Ss47pmVzaE=;
 b=gvlb11hD340FqrP3aaKXS0aoXXTLvdoUcM5QVD9T2KUjZZqKNGFpmvjXYtl4eoY7hyzxY5xXy
 Atutuqc+mrwAf42Y8+m+0aYikyNRidhU7gspXCX8pL68NsRLb6V46qW
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

dlm_lowcomms_shutdown() restores listen_con.sock->sk->sk_data_ready
while holding only lock_sock(listen_con.sock->sk), then calls
cancel_work_sync(&listen_con.rwork) and dlm_close_sock(&listen_con.sock).

However, lowcomms_listen_data_ready() can still run concurrently and
re-queue listen_con.rwork after cancel_work_sync() in two ways:
- tcp_child_process() invokes parent->sk_data_ready(parent) without
  holding lock_sock(parent), so lock_sock() in dlm_lowcomms_shutdown()
  does not serialize against it.
- Accepted child sockets inherit sk_data_ready = lowcomms_listen_data_ready
  via sk_clone_lock(); incoming data on an unaccepted or rejected child
  socket invokes lowcomms_listen_data_ready() without checking
  sk->sk_state == TCP_LISTEN.

When listen_con.rwork is re-queued during dlm_close_sock() or
work_stop(), process_listen_recv_socket() calls kernel_accept() on a
closing listen_con.sock whose sk has already been cleared (or
lowcomms_listen_data_ready() queues work on a destroyed io_workqueue):

  KASAN: null-ptr-deref in range [0x0000000000000398-0x000000000000039f]
  Workqueue: dlm_io process_listen_recv_socket
  RIP: 0010:kernel_accept+0xd9/0x340
  Call Trace:
   accept_from_sock+0x98/0x12c0
   process_listen_recv_socket+0x13/0x40
   process_one_work+0x917/0x1c40

Protect installation and restoration of listen_con.sock->sk->sk_data_ready
with write_lock_bh(&sk->sk_callback_lock) and WRITE_ONCE(), and take
read_lock_bh(&sk->sk_callback_lock) in lowcomms_listen_data_ready(),
queueing listen_con.rwork only when sk->sk_data_ready is still
lowcomms_listen_data_ready and sk->sk_state == TCP_LISTEN.

Fixes: 92c446053814 ("fs: dlm: replace use of socket sk_callback_lock with sock_lock")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 fs/dlm/lowcomms.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
index 3929b16..837d9fb 100644
--- a/fs/dlm/lowcomms.c
+++ b/fs/dlm/lowcomms.c
@@ -542,7 +542,11 @@ static void lowcomms_listen_data_ready(struct sock *sk)
 {
 	trace_sk_data_ready(sk);
 
-	queue_work(io_workqueue, &listen_con.rwork);
+	read_lock_bh(&sk->sk_callback_lock);
+	if (sk->sk_data_ready == lowcomms_listen_data_ready &&
+	    READ_ONCE(sk->sk_state) == TCP_LISTEN)
+		queue_work(io_workqueue, &listen_con.rwork);
+	read_unlock_bh(&sk->sk_callback_lock);
 }
 
 int dlm_lowcomms_connect_node(int nodeid)
@@ -1721,7 +1725,10 @@ void dlm_lowcomms_shutdown(void)
 
 	/* stop lowcomms_listen_data_ready calls */
 	lock_sock(listen_con.sock->sk);
-	listen_con.sock->sk->sk_data_ready = listen_sock.sk_data_ready;
+	write_lock_bh(&listen_con.sock->sk->sk_callback_lock);
+	WRITE_ONCE(listen_con.sock->sk->sk_data_ready,
+		   listen_sock.sk_data_ready);
+	write_unlock_bh(&listen_con.sock->sk->sk_callback_lock);
 	release_sock(listen_con.sock->sk);
 
 	cancel_work_sync(&listen_con.rwork);
@@ -1778,6 +1785,7 @@ static int dlm_listen_for_all(void)
 		goto out;
 
 	lock_sock(sock->sk);
+	write_lock_bh(&sock->sk->sk_callback_lock);
 	listen_sock.sk_data_ready = sock->sk->sk_data_ready;
 	listen_sock.sk_write_space = sock->sk->sk_write_space;
 	listen_sock.sk_error_report = sock->sk->sk_error_report;
@@ -1787,7 +1795,8 @@ static int dlm_listen_for_all(void)
 
 	sock->sk->sk_allocation = GFP_NOFS;
 	sock->sk->sk_use_task_frag = false;
-	sock->sk->sk_data_ready = lowcomms_listen_data_ready;
+	WRITE_ONCE(sock->sk->sk_data_ready, lowcomms_listen_data_ready);
+	write_unlock_bh(&sock->sk->sk_callback_lock);
 	release_sock(sock->sk);
 
 	result = sock->ops->listen(sock, 128);


