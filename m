Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817096;
	b=zj6naC4mhFb42IUpNRcMEZzwgQkzxiTKaTSxJOAMPi71bH1PhnVM+4IJktkcBXWrPe2o
	 PihAsZp2/ZOyi8GRajRJyyxXMP76Yhn0uwwalyBfqa8B8GOvyCICVQYDO3uTl1VTNRlkz
	 sjIg9xUH1nMOwwIrfzDgHCGgukTIkyKsUDfCgQY6oStPIm3yFQuarT+rmFWqfYarlniif
	 zjcB6Ev1YmDTGjWo/Avoj2n5AyA7I2YUEdp3wY2/T2erRp8XXVSTL5fYbr+VdF9J6egrv
	 4RWByG7FIak5gfw/NgnajtNKv7hJttr392/NpG7gtgYYKEFOJv/uWfQNNHWyC3QxmAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817096;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=;
	b=qlF4664jiMECRCD5rJ3ayq+U2gpYuJeCAchkg3KLoKc1WXopQLJ/kL4ZRiLy/4npHbwX
	 P1v2JvIyMa//ZNDpE2T7H0VDyjO/kLXsGCFnKgkRxOV0AlulV1ISJy3mVmg19qLC1MC/E
	 HcvEbt1pbZed7JGsDD8Je/kd4DoWiAyKkGph02Cb7pwnAAiCoWKlBXxsj+tJb+t4+N18k
	 Q01r9ASdDeiozQaaExtJpDb+ghM7suJYasHoBAqgOBw9Q7oS014Y4FTZAfpfhI7f3EoIU
	 GsApdjqS1O3omS8z+EyZHrNmqERebd02QATwpp7jxigGEiCSLBmk6TyttK7J17HBjyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RGrJdNeQ;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=cvJXLBQg;
	arc=none smtp.remote-ip=104.30.16.99
Received: from bg-jj.cloudflare-smtp.net (bg-jj.cloudflare-smtp.net [104.30.16.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95CB606A33C
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 11:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95CB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RGrJdNeQ;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=cvJXLBQg
DKIM2-Signature: i=1; m=1; t=1796817094; d=talkjune.com; mf=PGIxYXVqNHdq
	cHUyNnVncmp4YTRucXB4cGVrNGNhb3h5cWdhZHJxcjVvcjU0ZHA1dWx4anFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==; s=cf-bounce:
	rsa-sha256:JsrCzvucid2nPxuppJJxdsZYXL2Je6RgMRk6qV3QCKpgDmiZlypo1getfjMATqRA
	7GLkevZBgZ1CKX0rrzOuP2wvNy3Cp1TzV4/73JjO1nQtulY0I09IpsR1CW71djZYPCx5LRz9
	/0kcdgZwf1L/DqzpxF6nsjfVTWynvb6PM2yE9IdAPD5CYAjDXh+84HsVOx8QvodBXJA39fDi
	1PoRxUvE02om/p+BJM1bi6CPxNW1W3ne+xZgnNBRtxQY/qKF6Dllb2yk1TxFN4P87FuJbiWP
	s2jLn/BRD/mdvSB2AgwKLA4Amues9LBLJiDlQsjCGG9Ix1maaqLSADfg4iawKQ==;
Message-Instance: m=1; h=sha256:Rl+beYHv9d//RoSSsneXnXMdXEVzTwARsd4V+ZC/
	nk8=:AaoJccWSpJ9xFsMkzCLVqhwyVWyTQ+bYVSGumhTKTTY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817094; x=1797421894; bh=
	0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=; b=RGrJdNeQ6KJHZ0GXXhuI9F6c6lq
	jJoxun3jfOYCFG2E9TVEUMuE6uoMPyGKQ00VefFR2yVRwo1KxAgU/JRoxku5YU5b0pXGwIGjwGt
	JpwW0l6c2D8gBDL0DgFZKT2dWU0C2CU66EebOlwLSRud1D4eOgavsRehorAouuwSGf+z0x9+K43
	0CVZSH4n6OC8XGI+OsvNbOjRuHB1OMv7unXf3A/ZnHGUbCg18+uVV3m638Z8rw5QNrM2eZ+1MAK
	NevvAB7uim8gkhT4E+YmXgelLcSxpy5RHkLPXKT9j9fr+L10Ck9IrYWJDZhS9HtzKMsFb4IbJUQ
	/qgF0u8K/3TpIJg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817094; x=1797421894; bh=
	0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=; b=cvJXLBQgYqbj5ZpjlkXEt2TyL/0
	7gAT4F9IAZSl4PT4m+v88k2zG20KeSLfKTcPdj3viL9iA9J02k6Nre6iUB1Cy+AcZHmjprBL9Se
	e5s2f1c6wWfX6LdtkYA2NOpd125Tt0AYXjBrtKYrLwZJ6uxHhmHFruQIPV2HyN6S1NC8rEqp07U
	dmOtzkEnQAWbE7gIpZFVdXuCmqHLWHDck0aQs9qek5GXRBSQNODuH820BhqBZ2MPIo/enwhoDjD
	0dzOa2ffBnucYqcJ81jy6g6ox2g1IrWR+aPv7n+ahyrvNVtb3soJNFqy4Wots0k902wmuS3y5U0
	xIVA9N/kan1t4RQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
Date: Wed, 09 Dec 2026 11:51:31 +0000
Subject: [PATCH v2 2/2] dlm: check the length of a status request before
 reading its flags
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

receive_rcom_status() reads rs_flags from the struct rcom_status that
follows the struct dlm_rcom of a DLM_RCOM_STATUS request from a node
with slot support, without checking that the request carries it.  The
midcomms receive path only checks that a message holds a struct
dlm_header, so a 48-byte request makes it read four bytes past the
message.  They come from whatever follows the message in the receive
buffer, or from past the buffer when the message ends it, and decide
whether the reply carries slots.

dlm_rcom_status() always sends a struct rcom_status, so drop shorter
requests from nodes with slot support.  Requests from nodes without it
carry none and are answered as before.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that pass crafted status requests to
dlm_receive_rcom(): on the unpatched tree a 48-byte request from a node
with slot support, in a buffer of exactly 48 bytes, triggers a
slab-out-of-bounds read of size 4 in dlm_receive_rcom() (where
receive_rcom_status() is inlined), 0 bytes to the right of the 48-byte
region; with this patch it is dropped, while a full request and a
48-byte request from a node without slot support still go on to build a
reply.  Not tested on a running cluster.

Fixes: 757a42719635 ("dlm: add node slots and generation")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- None.

Link to v1: https://lore.kernel.org/gfs2/4TcqVBIFvtkoT7pbh7mFx0Gi2D0mprxH23=
Ek@talkjune.com
 fs/dlm/rcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a63..f9e63dd58 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -238,6 +238,12 @@ static void receive_rcom_status(struct dlm_ls *ls,
 		goto do_create;
 	}
=20
+	if (le16_to_cpu(rc_in->rc_header.h_length) <
+	    sizeof(struct dlm_rcom) + sizeof(struct rcom_status)) {
+		log_error(ls, "%s short message from %d", __func__, nodeid);
+		return;
+	}
+
 	rs =3D (struct rcom_status *)rc_in->rc_buf;
=20
 	if (!(le32_to_cpu(rs->rs_flags) & DLM_RSF_NEED_SLOTS)) {
--=20
2.53.0


