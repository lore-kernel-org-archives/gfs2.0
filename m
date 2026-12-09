Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816849;
	b=yf8/oIiJ00ZK3l9zmK1Kx02YG8lDIQ7qZNkqgLJJwMNEAy2YAhgaxxxhGxtlunX7UhJ0
	 xLi5bBshX7jd3XKWMcqq8/Uf65diot81G6oT5TLAGE5WzpsNNZCeuALv525on0hbVqZ8F
	 n31RBqewEKe/tm55RqxCD5uLvGAbBowMFjCqcIJ8i5l6pC0xqYd429oinMUInOsBlx3pC
	 FGdkR1NdAm1fr5riR5GdPJ1d2jYm+vdoolREC5VU9VRFtxIeQCJrojDuEIZ78sz4nOMC3
	 sySZDtfHbU8N2/USYV/WnQAd5y3FZfEtNjnnzwMphgtYdgAldE6uhasT7Q2HRD3qczQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816849;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uCww1AXDrpmD/1pp5JCMN7zozrFE1EFXmu1MHyJSc5I=;
	b=kFpbrHsr96e6FQ9mW+5a8Ww4+UqJRrssGAOlxOsLoqSKHMFBJr/s3MKRkeldd4EcHjBH
	 GJPKs0rR4QKWUQ6NkZikpZ+SaCQ8nXXBdsO0lelNDIEW/XjqwYAp44L9aeUYfAtjybQ1/
	 t829yA0Dh+99LW6Qyp//8oBirfo5d5lhfEFgQro07pUiBdOGih8Fnc3qTNM30ZtkcALwn
	 pZ1ndDCyj+FC49QRKhZimdC1QxKJx8Y+yYAhzckiRXjUjemppmUT/Wa/aBQrRwuoJGrzT
	 euCSshfIqUoFL2ilJEluyl2uKLuUCMIk+qTc2HndCtoq9bROdOXoj4qYifwl2Khc+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=SADQiT1I;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=LaLSTOWu;
	arc=none smtp.remote-ip=104.30.16.99
Received: from bg-jj.cloudflare-smtp.net (bg-jj.cloudflare-smtp.net [104.30.16.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B677606A32D
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 11:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B677606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=SADQiT1I;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=LaLSTOWu
DKIM2-Signature: i=1; m=1; t=1796816848; d=talkjune.com; mf=PGIxYXVqNHhw
	eWl1a25ncTZ6NHFpenp2cnBsZHVlN2U0aGF4dHluc3F2Y3R6NGhhanJoMmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==; s=cf-bounce:
	rsa-sha256:IM5RRc1uu15VDVYkp6QF/4p/Gym+8jJKIJsOUFGtI6pyw97ql+DOq+LFB3Div2aE
	QkvtEi9wZCSv8cZW/savwluLhYXtMs+Hbrr6C5dxHw4Dvr8rKefpk04+2GHLBxotUPQuiKU1
	5eJ4ueuE/wdOIzh7R/1Y2el4Z9RsdvqnCP+rRySzwPFN3SKGydatwriGE+a8X0Z2OQd9d0zt
	/ji6CdtwqGq1Cbm1M6vdX4CdIOvjuPO6B80acWSDeS8WDavLLRQB/BIU/OEmZHUicnVfK+9u
	fGCUhAv8fIt/mrqKbwsIpJ58B1kxLkbCBQsHoi7ho5yOlAysabxruS2E0/+PlA==;
Message-Instance: m=1; h=sha256:v24/fylt0Tfl74dYrNuclkE5vtlbYx4mtI1DZXv/
	y7U=:K5MMuoT5QEgOu9+DUtw2fuJpEmWO92L7JJwzU5sYpnk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796816848; x=1797421648; bh=
	uCww1AXDrpmD/1pp5JCMN7zozrFE1EFXmu1MHyJSc5I=; b=SADQiT1IN66AC8sqh7OoA6pdY/a
	19N/48lbb5lti7im783MfyUOOh69R1a1fjhQYTe948sv0duh7T/Ot93zX1cVS97YrJasOt3elKj
	jompdaveHU15NSFY4Xl4nHlPW/sqMbCETWE+C69l2/5toYvScpBtaCYPvreiZDlojdmsKiOoOif
	BLqw+kqQcHr/Fzz2zOmZJ2BI0SEnEeY/mmJEeEeXc+e7SIkry7p0MPD3nj++ZsbJXSGweileC7c
	wjc2vfU8GWeKy/SNXBzlWHtdMcwinr6n6cQInJ5AS3pAza2Aqzzi8Py8FldeQg4U/CUL6IJXHFD
	Npkigjm798GkPcA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796816848; x=1797421648; bh=
	uCww1AXDrpmD/1pp5JCMN7zozrFE1EFXmu1MHyJSc5I=; b=LaLSTOWuJaaRB1SgOvPxc2NBtbR
	u44Jzr1D0/6+Y9W5V8BDPcQwHFvX91rpGIWZlmKzFizw98zytejuzclHQPaaSmOfyMiFFWjrWFx
	620iaExi90WuLBPeAVbE/joRo1wttrNQeLbkUGOjSWJeCBKtK4Gjp2w3mWBw+Olb43kWYZseYta
	HxpWCtiDT+a+7ifaMFmgH2TZiPTpKKHAy/Acm2XIFzH9HMDcART4iG2DD18dvKhnwEuSYGeMRv2
	EIdb4fokm9/dU7ZOPdVNpUnsVwq1cZyrIixx2IJlv0Pj/6p9jNoE32zJArbXy4LsRdF9MvSZK+8
	mknmZMhIS0SKAiQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
Date: Wed, 09 Dec 2026 11:47:19 +0000
Subject: [PATCH v2 0/2] dlm: check the lengths of recovery status messages
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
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

Two length checks in the DLM recovery code, for the status messages the
nodes exchange when a lockspace is recovered.

Patch 1: the DLM_RCOM_STATUS_REPLY of the low nodeid carries rf_num_slots,
a 16-bit count, and dlm_slots_copy_in() walks that many entries without
comparing the count to the length of the message. The reply is copied
into ls_recover_buf (4096 bytes, room for 251 slots), so a reply that
claims more slots than it carries reads past the message, and one that
claims more than 251 reads past the buffer, up to about 1 MiB with
65535. If an entry there holds a member's nodeid, the 16 bits after it
become that member's slot. In addition, dlm_slots_copy_in() previously
read rf_generation and updated ls->ls_generation before checking that
h_length covers struct rcom_config or validating num_slots and the slot
array length. The patch checks h_length against struct dlm_rcom + struct
rcom_config before reading rf fields, and validates num_slots and the
slot-array length before updating ls->ls_generation or walking the slots.

Patch 2: receive_rcom_status() reads rs_flags of a DLM_RCOM_STATUS
request from a node with slot support without checking that the request
carries the 16-byte struct rcom_status, which is four bytes past a
48-byte message. This one is minor: on a node the bytes are whatever
follows the message in the receive buffer, and they only decide whether
the reply carries slots. It is in the series because it is the same kind
of check.

Both need a message from a cluster node, patch 1 from the low nodeid.

Tested with KUnit tests on UML with KASAN (mainline 007722b8211f; member.c
and rcom.c are the same on dlm/next). The tests build status messages
the way a peer sends them, in buffers of exactly h_length bytes, pass
them to dlm_receive_rcom() and then call dlm_slots_copy_in() as
dlm_recover_members_wait() does. Without the series a reply that claims
252 slots gives a KASAN slab-out-of-bounds read at offset 4096 of
ls_recover_buf, a reply that claims one slot more than it carries is
accepted, and a 48-byte status request from a node with slot support
gives a KASAN report in receive_rcom_status(). With the series these are
rejected, as are replies truncated before struct rcom_config and replies
with zero slots, leaving ls->ls_generation unchanged; replies that carry
their slots (up to the 251 that fill the buffer), 64-byte status requests
and 48-byte requests from nodes without slot support behave as before. I
have not tested on a running cluster, or with gfs2. The tests are not
part of the series; I can send them.

xuehaolin's "[PATCH v3] dlm: fix out-of-bounds read triggered by short
rcom messages"
(https://lore.kernel.org/gfs2/20261207020409.1423117-1-xuehaolin@uniontech.=
com/)
rejects rcom messages shorter than struct dlm_rcom (48 bytes). Patch 2
is about the 48 to 63 byte status requests that check lets through, and
patch 1 is in a different place; both apply on top of that v3.

Changes in v2:
- Patch 1: check that h_length covers struct dlm_rcom + struct rcom_config
  before reading rf fields, and validate num_slots and the full slot-array
  length before updating ls->ls_generation, so rejected or truncated
  replies do not mutate lockspace state (pointed out by Sashiko AI review).
- Patch 2: no changes.

Link to v1: https://lore.kernel.org/gfs2/Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL=
3X@talkjune.com

Found and written with an LLM coding assistant.

Mar Dominguez (2):
  dlm: check the slot count of a status reply against its length
  dlm: check the length of a status request before reading its flags

 fs/dlm/member.c | 27 +++++++++++++++++++++++----
 fs/dlm/rcom.c   |  6 ++++++
 2 files changed, 29 insertions(+), 4 deletions(-)


base-commit: 2096d60cea2b494e82e5cdace108b61392307ff9
--=20
2.53.0


