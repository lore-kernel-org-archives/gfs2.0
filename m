Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800101;
	b=sGGfF05snNKwTxaVsp/lj6kcOelbQyuepxGkSCP60gRko5zf1L1MU5w+4YodxJugsTct
	 qzuoaQws0+Rr8/483KlIMBQshEsEi6N79dHXKnUgD10Cl7WslXm3p0qn434dY72kd+Jpu
	 3BMKmkvmieyugkD8wH4oCThq+DwBK2ZtmF8IK9VmFKnUgNBg/EYtMa1V94TyUSQ5dm/9H
	 qvRsxrImkgJi7Uo2rruoLrezrqTCy9jkdWegf0q97U8bAMM6gUqguIBJHaRaFAOxS2+Mc
	 g9PNjipl06aHMG8ivrO5CDQmjj9DXoy3oEmAjdG86vIktCuivLyiYWgBnR9P9IabDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800101;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=;
	b=kpGAK3NiJ0+uUdkvF1dGSFQ84k99UffEyEg9/iycQxs77N/IZNxtWquM74WaOp7fMhvA
	 tz8j6KdSC3U696lwz1M2+kcYonUe2zbRDbtoFKZDQrcKgoQT39HsrDWv9TVoLej6NxIho
	 tor8x4ReZ6mXaQou271g4aXnFdfpc8zOzp6qmekW0WF6LAiygBlHoim903WTy8VUiAYk+
	 0PmaX7nAMOvlOTSW9ttvi8HGvnvkEQBP7dkwOHhBil5AvcSGHtP30XgjDge4LD8OH33uI
	 OOVelaiyFtm6mKexNfAGaZriACHhWFCW+32Y2aF8ZqCM4ofQ101C/p6+GzVfJyA5HiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=c4mTLJXI;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SPGakTHB;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EB8606A31D
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 07:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=c4mTLJXI;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SPGakTHB
DKIM2-Signature: i=1; m=1; t=1796800100; d=talkjune.com; mf=PGIxYXVqNDZh
	eGtyemh6eTR2dHFxZzJyajU1NXZod3I0ZHB4ZDY0M2o2dTR0MzYzaTZkanFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==; s=cf-bounce:
	rsa-sha256:bHFUzbkxxgQPd3PeYsw+8nZ/qxeYKDQO1LHbZ/jojRMW5qZHi7R9mByH5efQM4pp
	2EzGL1VrZHYWl1uEFaZd0clXhevURWLfTE4nH+nexSlW70Ve0wGny5JG5YNtpKmjaiyrh9Qc
	HoKgsqmKgZ4dTt3ApBFnkO+VG9Bzz3TnJx1ZPn9PlxnR4HkkyjJeONzgz0/ZL41LXZtR2BTu
	SF9CXdu0XdP+SdZudLmC6z2P7xmg+4aQm7+b+qLDylxCkCN6xjEMmzSyCU59/0QLuaT3HotB
	I2/s9CEWQHWZh90vHswLLkkgbFL1nTBWJ1h+02CZ0e9bORq3eNbtyfE4BY3jfA==;
Message-Instance: m=1; h=sha256:XtFXDO93UJ2LZ1EytnukB98GqXIDObkZxScB7co6
	p24=:O2CufKTpJoKM2nEXrApfgBQe6gCbQnaPy0/5BvPH5xw=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796800100; x=1797404900; bh=
	IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=; b=c4mTLJXIaK0M+yzvlj7q8+9SeNA
	zEiwwtiM2fhWzdp9K5KZIPKuR20FQY49pIgbUOSzuAU/xkg2Apl41rjtYoyL+Elku4KS96GX9zc
	9AETwRj9Oh0Yg+9U3WKp5Iu/8fTnIATr05ajK1GCU3nU2VZLCAmvinkVicZzOp+BA034e1xRaqP
	YXQTi69HS5r9rJE2lwYcyvrqPdOC9AyDpEJPlnQ7ENJPpZEAgzrs68fc4PeZ7oXFmjkUVcEM8jX
	+5kVGeYVsyhu5/n0ayJ0GavSTZsa8fvFGR0iljg3Ww35DLxPyjl/XWixWsbicuUCaLUY6LGSG9A
	OTAZ4peZJZacJiA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796800100; x=1797404900; bh=
	IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=; b=SPGakTHBoo6DwKRwkWR09GfVTfw
	t5iXZC0FEMcIiLEz6Mk3QDWu7pz7yaj+Eb5NTVGty74+5zQJeU3vihpmr8FPXuKpj05iRLR6Ku2
	9d/Df+1n+3fQQYqQ0eEDm54N/SRJdYuSOW7m+GhqqNCydNWpxJWIE2lFR7V26iya+RvvAsS8dc6
	f23UUK6txgzAVwtfJBzYZIcvV2FWjQPrfzWUabTqp2FqUHQSFhwqGO/7LcrDgxsH3UAAz+ihwPh
	BusQDJAqciz0vCKI/0GaihG5n57WFT4ZpPLw2VQEM6djvtJrv8rHDpS36FFnIDXhDKOF+ZxkmlH
	WiUkVHsmqLS4WcA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <4TcqVBIFvtkoT7pbh7mFx0Gi2D0mprxH23Ek@talkjune.com>
Date: Wed, 09 Dec 2026 07:08:18 +0000
Subject: [PATCH 2/2] dlm: check the length of a status request before
 reading its flags
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
References: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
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
Content-Transfer-Encoding: 7bit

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
 fs/dlm/rcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a630..f9e63dd58b 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -238,6 +238,12 @@ static void receive_rcom_status(struct dlm_ls *ls,
 		goto do_create;
 	}
 
+	if (le16_to_cpu(rc_in->rc_header.h_length) <
+	    sizeof(struct dlm_rcom) + sizeof(struct rcom_status)) {
+		log_error(ls, "%s short message from %d", __func__, nodeid);
+		return;
+	}
+
 	rs = (struct rcom_status *)rc_in->rc_buf;
 
 	if (!(le32_to_cpu(rs->rs_flags) & DLM_RSF_NEED_SLOTS)) {
-- 
2.53.0


