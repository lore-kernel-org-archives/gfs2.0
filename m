Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799792;
	b=xciXxhNpdG+6IVfILafCWwBum9/pEmcZBXrEz86Pp/1SOE2UVCAzu5eIp9b8x9q1S/Vc
	 0FvIv36xO83O4WgUZp7j+R7rSsiF2X/9F5E3tuTh0LKkklJ/sj41Jr6r9xd0uY2NqdT8r
	 GgLwjs7gwanpRn3A4rhZpOPZDaVyeD4DOZ5TnbYxVspRplm+ARO4y7dQiOspLtMK80NnF
	 IaUV0GGlUI9CKNTOQ4A76nFtdRQX1gZAxwEY2fhSNl9tIESPp6Nn0jCtfgq5OX1i1Rm0i
	 dYxWc2chZQGIKEFJ8X5XuG5YzcPMGKe9X6gWHVC7p9+6KDyuP3TVUPL01/xXun4LqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799792;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=;
	b=E7pgY+bdNI/2uyjqdU0udmSkPeCnj/DwPiuKBr4uDLP+0I6oJpOtchiqiYclGaOymxHK
	 CvgQ84olOK1HpXwFy8ilHEyAvidve9WYGrEgMlRI5ZqUd6kVzkEd30Ac+pLQ0BPAai5EG
	 26M3GSr500c0sy7xLMz3LoqreQVyE5J7gjNdbOCTZ/xv4eMMCcJ08BpTP79kQfJ9HBg9u
	 FvH1IUqabeYZKly8Y8HUmrG0CeTDpMN0TYTrnKjia0I4Tr0Z4eJmYI/bTprpQ9KQsOF8j
	 Yi0sJlrNycOn3S2XJYGTSze9EOiiRqaPbqrdhG2b8vLGr7p2boY42K3+P11qWQ/71EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=P459i0qw;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IFntIr+Y;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC82606A339
	for <gfs2@lists.linux.dev>; Wed,  9 Dec 2026 07:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC82606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=P459i0qw;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=IFntIr+Y
DKIM2-Signature: i=1; m=1; t=1796799791; d=talkjune.com; mf=PGIxYXVqNGZ1
	Zjd3anlsZGFqZTVwZTV6b2lsanZzNWJ1dnJnZXpjeGVieGM2ZjZ5bnQzb2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==; s=cf-bounce:
	rsa-sha256:O3LqivMFmgtCLoZRtJ3z6byIZo4iX6ToFZJYkwDaa0T0rhD2ZT17CSCLkPvHDjP+
	tG2kTsofVuRkoi6Hfg8YG2e+BMOy+Ne1emlU3TZYfigEpzX0ayhAw3GEe++B7vf1oOcwxCSE
	i4daPHIBBs4Ld6gqw9rGSPj1pAXPnNsbN/0J8F4gls6uCOWKifTwIDnywM36j8YJZTVxPeew
	M9ktWk+5H2ffd+LJ3cz0KeyP/F8mG5vgGuI89osTXuXrXoasrHoEaNullIZozIK6zNHZXXSl
	Yd8grBEBMrc30GiGiPywGpERo66K+tUBdfNlgbpGtPR91ylTaFhJLDTC4/gopA==;
Message-Instance: m=1; h=sha256:4XOqrpRYny+onDs3nGqY9QPZWFRYoVmi45Y7EpW9
	d8k=:cx6+wzshgVf1NwYZr5YZb9eheOM3zPNuW/51h/rLRss=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799791; x=1797404591; bh=
	T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=; b=P459i0qwebgsh6+NJX+ALlpsAkJ
	ejbiOSbFG5MTiH/9tXSIRzwXXHh0JQPQWOC8y1zfvtDs/9PokmD/lZtuPxzsnDuaRZx7+e0HNIt
	vDIpIwz8pA58Sw4Uc7yXQCjCXViVfTd76tLrWfgprdI31R1faPlYTNjf6vwzJO07gOBeRmO8tny
	iJS2e/vMlOhRjM5sTLqitlpbg+DV7+tLHOBIHPGd6s/Pb+nnEXjMptv2RcIhCreBQwtAfBeP2vk
	pYKQzNy2+P69qWt9KHUOR6Y301rn6wHvx8Wphc7xT0PCBwRnKk2MZuNciwtufkdLiFIgHJW1v29
	q3j1zjFx4/wLvBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799791; x=1797404591; bh=
	T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=; b=IFntIr+Y2USx0c9Puhf7Trnpcdi
	slHPflDsKhEOOe6p6DVYLQIKHUTiwdcgH9xoPXkqezvUzEWxr9I5nJ/cRQeZ/j5gz+Z6zOUws6y
	5PJ5mmdb8HHTFNvdDkf+K54rHZ9gkIlvWIaH+H9ZLmm+Zi5l3EGbqRl8QID3v7sqEiWcmAxJGET
	vLEhuWMg5BO39wW5RCXokp9UTNc7rwiXS8ZxVE9Hfc3d2lwFzmjR0GH2nqKcl9FH/tPImpU9X+d
	t3Yyxj8VBjattbGIfZ4zIHxUXrjoWkSG+Gao+DUkaGHy46nbEPZrfpOPzNo/PGLr/mHVQH+ol1J
	MK06XBolc4y9dGQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
Date: Wed, 09 Dec 2026 07:03:00 +0000
Subject: [PATCH 0/2] dlm: check the lengths of recovery status messages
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
become that member's slot. The patch rejects such a reply.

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
rejected, and replies that carry their slots (up to the 251 that fill
the buffer), 64-byte status requests and 48-byte requests from nodes
without slot support behave as before. I have not tested on a running
cluster, or with gfs2. The tests are not part of the series; I can send
them.

xuehaolin's "[PATCH v3] dlm: fix out-of-bounds read triggered by short
rcom messages"
(https://lore.kernel.org/gfs2/20261207020409.1423117-1-xuehaolin@uniontech.=
com/)
rejects rcom messages shorter than struct dlm_rcom (48 bytes). Patch 2
is about the 48 to 63 byte status requests that check lets through, and
patch 1 is in a different place; both apply on top of that v3.

Found and written with an LLM coding assistant.

Mar Dominguez (2):
  dlm: check the slot count of a status reply against its length
  dlm: check the length of a status request before reading its flags

 fs/dlm/member.c | 13 +++++++++++++
 fs/dlm/rcom.c   |  6 ++++++
 2 files changed, 19 insertions(+)


base-commit: 2096d60cea2b494e82e5cdace108b61392307ff9
--=20
2.53.0


