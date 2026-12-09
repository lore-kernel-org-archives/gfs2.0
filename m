Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817003;
	b=fnFvpc/qc/DzynTo3UqpvaYhUe3GMEd45MkAQDPXqdnZO2aPJkbf9D54NSxNcYq9HpjP
	 jB91mtyaweIFG/pH1mgLC+5236MkG+D6Hqfz3pTDHl44RZDZWVJAqGNUwDSYFxf17L53T
	 f8un5LOoUsYh11sV9EgNmssTU5AZOri3kUeZ2ePOwd1ilxN+bU9mvZYCxy+ghSL8cpw/L
	 NDAMe2F5MHjmpIZ/t+BCddUoXJ5hK7urh9qD/YFY1qExB0V15oTeVTgdnJ73PK5poDUDj
	 U4nezgj9sZ+tMDH8LZro1ytQN2BOlQWo6T3XKR6NvyRppI0X5gw2nX8VxBcEREOz8Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817003;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=;
	b=x8s4u6T7S4q2hpPeHLAySQb0TnAwIlM+LfAJquufXXg2L7wUZOgJkKJ1NZK5JOThjfiG
	 7GDTZCbDTjGZQwJauj4RD99hEOyi6zvqGRPgMV28Y1FRSIdHUNijJcPSbmgZF7MYjl7H9
	 bUvaot2EsnTy7BkQGw07jFF2/ted7O1CbVO9FPDH2hA4no1Y2eD0G99ORO/gk6/Ex+TCt
	 MuYLe5KiUUkGHPMxclZmGVQ+b3A0PwV45jTO+KKHgNah+ZjAObu3+zykPRLS91ai3VnpS
	 4HNTXkeSHVig/wq3IX8dW1Y5V4JEm7is88awao4q2UEXwa0vWIBbTCG5AHrb/aLXX2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=MD72BgLl;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Om9XF14b;
	arc=none smtp.remote-ip=104.30.16.99
Received: from bg-jj.cloudflare-smtp.net (bg-jj.cloudflare-smtp.net [104.30.16.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34387606A31D
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 11:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34387606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=MD72BgLl;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Om9XF14b
DKIM2-Signature: i=1; m=1; t=1796817002; d=talkjune.com; mf=PGIxYXVqNG1w
	NHRhaGk1NDZjbmYzdGRqdHRiaGdlc3V1N2dnem4ydHJxeG9uYzQ1eWE1N3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==; s=cf-bounce:
	rsa-sha256:IR3bAws31OMl9dW6kzSdnl26LQUCsygN79Wq03btGI8pD8y6G8zZPoU/ghweKh/H
	FJwBYogru1UR4Jw9dKJtT9VHmRw6pdFbIqBuE3nywYqNwVr95ItZnNoFbLNRcLxJ6vJjdmrU
	HuDvQp/saLpDnevfufBwPPlYskY5r5m99CrO4u6CxV3GsBZX6tJURCQyw8P1vf+nEagDGj0J
	5brkmnUBunlX1j37A4Re5InmZWmpDWosdpQ8S1hSER/RDeCi5QNoYF1T6mHrAIYQzOO5JZBH
	+ISSHdciIPNuBCfldEy6b60WcFHnLOZT9DMoxXN4XhknxzLzqEGTR1jDTBapqw==;
Message-Instance: m=1; h=sha256:mR04F5bDjr2Ju1pwLkrTi5/63IQL8kVrvhLjF1VI
	2Yg=:hnFvGromADLOQC6lMAlHzpL0Tnwm0Tyjv2MIDw1ZHPA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817002; x=1797421802; bh=
	S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=; b=MD72BgLlohJjsDsdWr3y1p7mLTJ
	gmdYl0pZ82b1Xaf3og6FZcZZXAuzMetZrMGUbwxWIHuV8e07efki4CeKuFgDfL2z4lrrojU25Ei
	L7npTQb+9i2Re6jIVi5oxBXX7txZXxblWD/LtR/UBkmS4B9dV0kiHtujFujY46SlQrWvtb065JD
	+P0V39s8pBwr3Oim76NLWqUQlK+Ulu4vO0tyz/0W+JZUkrERJSi/vhWfNO9l6cGp2lZ/mGJ5z99
	lSViodh20pdhAWZ/mQ9zJDvADmH9UrrhD6PuDSOM8YkBL01kmJs1jCa4ciARb7plsq18kbCOYfS
	sl80VxbK3B9/H4w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817002; x=1797421802; bh=
	S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=; b=Om9XF14b7sE10CVPYVNo+4LWzrs
	6nvgu0oVT2B5nHC8r44xUzUs1Kf6KTIo2xl5RL2yyF0B5CFzJKzXL76AfDzhc8xb7ktKBJesN/N
	wb3rY2cXF7PT3XjWAwoo2ME+WJQYbmbXSnHa0+dAqGdIUkMid96K8phPrGITm8zBvCjfSYNyqlt
	TsgWPbbq4JCtQZnFjOP3EZHvTY9fbz3mSeJjfWUZ1Hl0IICMkaYYcd2s5WCAwVWAMq5uoM0pvCH
	NMoIlin5irKHEzVWJ6Uld619G0gAkvpyFcKB2BvPswBldzLWOfVg57KLZFTeMNXRrDg06D5P+dN
	9SLV4/tIdkOlD9w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
Date: Wed, 09 Dec 2026 11:49:59 +0000
Subject: [PATCH v2 1/2] dlm: check the slot count of a status reply against
 its length
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
In-Reply-To: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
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

dlm_slots_copy_in() takes rf_num_slots from the low nodeid's status
reply, which receive_sync_reply() copied into ls_recover_buf, and walks
that many struct rcom_slot entries after the rcom_config without
checking them against the reply's h_length.  rf_num_slots is a 16-bit
value from the wire, while ls_recover_buf is DLM_MAX_SOCKET_BUFSIZE
(4096) bytes, room for 251 slots.  When no listed slot matches a member,
the search for that member reads every entry: a reply that claims more
slots than it carries reads past the message, and one that claims more
than 251 reads past the end of ls_recover_buf, up to about 1 MiB with
65535.  If an entry there holds a member's nodeid, the 16 bits after it
become that member's slot.

In addition, dlm_slots_copy_in() previously read rf_generation and
updated ls->ls_generation before checking that h_length covers struct
rcom_config or validating num_slots and the slot array length.  Because
dlm_recover_members_wait() ignores the -1 return value of
dlm_slots_copy_in(), a truncated or malformed reply could overwrite or
zero ls->ls_generation even when rejected.

receive_rcom_status() sends a struct rcom_config and as many slots as it
counts in rf_num_slots, so a reply from a correct node always carries
them.  Check that h_length covers struct dlm_rcom + struct rcom_config
before reading rf fields, and validate num_slots and the full slot-array
length before updating ls->ls_generation.  h_length itself was checked
against DLM_MAX_SOCKET_BUFSIZE when the message was received.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that pass crafted status replies to
dlm_receive_rcom() and then call dlm_slots_copy_in() as
dlm_recover_members_wait() does.  On the unpatched tree a reply that
claims 252 slots triggers:

  BUG: KASAN: slab-out-of-bounds in dlm_slots_copy_in+0x39f/0x680
  Read of size 4 at addr 0000000080417000 by task kunit_try_catch/28
  ...
  The buggy address belongs to the object at 0000000080416000
   which belongs to the cache kmalloc-4k of size 4096
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region [0000000080416000, 0000000080417000)

With this patch that reply is rejected, as are replies truncated before
struct rcom_config, replies with zero slots, and replies that claim a
slot more than they carry, leaving ls->ls_generation unchanged; replies
that carry their slots, up to the 251 that fill ls_recover_buf, give
each member its slot as before.  Not tested on a running cluster.

Fixes: 757a42719635 ("dlm: add node slots and generation")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Check that h_length covers struct dlm_rcom + struct rcom_config before
  reading rf fields, and validate num_slots and the slot-array length
  before updating ls->ls_generation, so rejected or truncated replies do
  not mutate lockspace state (pointed out by Sashiko AI review).

Link to v1: https://lore.kernel.org/gfs2/8Wou33pbXLpsi12pXeaaT4Qu4pJC63XbLc=
IW@talkjune.com
 fs/dlm/member.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/dlm/member.c b/fs/dlm/member.c
index 3a1c558ce..d7600260e 100644
--- a/fs/dlm/member.c
+++ b/fs/dlm/member.c
@@ -102,11 +102,34 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	struct rcom_slot *ro0, *ro;
 	int our_nodeid =3D dlm_our_nodeid();
 	int i, num_slots;
+	unsigned int len;
 	uint32_t gen;
=20
 	if (!dlm_slots_version(&rc->rc_header))
 		return -1;
=20
+	/*
+	 * ls_recover_buf holds the reply as received, h_length bytes of it.
+	 * The config header and every slot the reply claims must be inside
+	 * the message before updating lockspace state.
+	 */
+	len =3D le16_to_cpu(rc->rc_header.h_length);
+	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config)) {
+		log_error(ls, "%s message too short %u", __func__, len);
+		return -1;
+	}
+
+	num_slots =3D le16_to_cpu(rf->rf_num_slots);
+	if (!num_slots)
+		return -1;
+
+	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config) +
+		  num_slots * sizeof(struct rcom_slot)) {
+		log_error(ls, "%s num_slots %d too large for length %u",
+			  __func__, num_slots, len);
+		return -1;
+	}
+
 	gen =3D le32_to_cpu(rf->rf_generation);
 	if (gen <=3D ls->ls_generation) {
 		log_error(ls, "dlm_slots_copy_in gen %u old %u",
@@ -114,10 +137,6 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	}
 	ls->ls_generation =3D gen;
=20
-	num_slots =3D le16_to_cpu(rf->rf_num_slots);
-	if (!num_slots)
-		return -1;
-
 	ro0 =3D (struct rcom_slot *)(rc->rc_buf + sizeof(struct rcom_config));
=20
 	log_slots(ls, gen, num_slots, ro0, NULL, 0);
--=20
2.53.0


