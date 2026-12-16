Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452293;
	b=bduRNnURn2VH5b523YngvyvN9Z7ju7AwL+fnhqiBWsQpwzp1Q8uM9pSZoub0ZEOLxywS
	 HB3Iekjy/T7P9r3NjccgAMdQhk+FDV0ixYibxSj9sfDamS8YJSbkzjJGFzTSzF5xxj9Vo
	 vjIcL7bvNa7daszmCKPMrg9jx7Kj4n2NMLrcS7JgsAPrPVPhXQBWHYHME52ZRRSVcMCZ7
	 cOb77kefoXsXEofgq5Yk/VYWiOfmFFt1T5nJj58eW1XxeOulEQIcDrr+tvpcIE4YLF95D
	 fHRRgwi6nfFuigx4Ejp1xJKlEwUASjrOz1HInOqIqtFVDSItIqj9NRWZVZPSziKs9Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452293;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=YkyOfEzXgfUqH/tj0uao7etwGwtfCzfgsdntyCtMMoA=;
	b=I2TIN1/lGvk63/AQPYA37UBCT5oDwhwtUwMYBQjOShaQ4ml52q8DRNn2QHoUL1IYmyNE
	 pdfXi2uMMe+Vla6mLYW4tYoRJ6D3NuulmXyGNz+sIlAtNpDCZQWW5wWOLBAzGdejBh8gI
	 TXRyOEih9AEsc26/h2qZEYwKRwgEiWVKwWTOlRD3jZOS2phanSRKEZhUI9cgizFC6UUDI
	 i2GCK9StSqIJlaUhGFomXvHiOjI98qQdUbFQJ4x8mfqv9/iXH76aatlQwkrsnem/AQVoK
	 u7SdqzyQ0Rs3Nl6cAAnvc1CGPoazWNnCgQ7AEsbSCdFyWfBdRnEEgOUukwk4EeyLfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Ua58WHIM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jAjdPJX+;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F2C60A2605
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 20:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F2C60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Ua58WHIM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jAjdPJX+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 7BEE61300180
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 15:18:02 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452281; x=1797455881; bh=Yk
	yOfEzXgfUqH/tj0uao7etwGwtfCzfgsdntyCtMMoA=; b=Ua58WHIMQUfokatITA
	Gs+YnJL/3fLGuSf40P0WsUh+XlxWtHvIhsALu4TRw0iqg/54/wMqMVacuuPwhovM
	lSj0BgOygkVmAQJ9dI7Yg2tfZt6XDEHZgjDutSojI9aXAS7GPIZeQTYiEOxgd+jl
	E1bY4IAckoa0n3YTEa0EumAzooDByfsxwAJSBdO7inBGnt6rMhRC0GCC/7kSV8A+
	WLy89FmsTKh3MZ4rt0x9n7UpGc8DNor8K4dpZYubRH85iql03QmRA8V0c8pC+04B
	nbplBgAuvUAlLbttDBLLtRj+P7V3rDhxVCg3s6kEK8tG3fBzse8Pa5t5gBdflnP8
	fcgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452281; x=1797455881; bh=YkyOfEzXgfUqH/tj0uao7etwGwtf
	CzfgsdntyCtMMoA=; b=jAjdPJX+Mu6PtKH8musDBwDB/Kb5cBp0MFYqGwx550Mb
	SjPp8mG00dHG2pcrceN9miNdgj/oyp/I2SkhPneM8l5Afo/kyGOjCLAVWMgKvE3h
	d1wcjOKDL1vChbWktB+tjIawJ/amwfKVW11MOHhHD76BwB2Va4lt70rqFUQxRO4a
	EBye6AcN9wx77NWjTOBZ4LJiREuk/UWl5mxitpXkLtgGwiK6tecrgMWF4c0KxVDb
	gkzNlt+pjtgeEddwhw2wERohMXv/ghioCTyI/bqTtmMpuTd8TPwOwikgVpJ7nw4R
	T4+mvLX9HVQNxR2kgF9+o4rWjPBgx8ZcwSYXN2prPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452281; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGdmczJAbGlzdHMubGludXguZGV2Pg==;
	s=fm1:rsa-sha256:Hp0Q6Rs+LEztTZ1NoPyw+uN2nM/I4YR2epZerrBbTFTnKPd
	RmEworpeZuV1MMQUb/xq1N+Vo0PaxqmsVuNXEJEBC38WYfD9FrU3aYFI3pWpeHMY
	JITnpycD04Bzvo192Pyjs5APjVnuhOoxIm6YUWM1pETP5Jb1f4cPw8mLvCRURSbv
	uCmTJ+IU9HWYL7o4RDwqytPGYVvX0X9NgfJ90iQQUmn7vAleJQuqrnChmnDrQMy1
	r2B0NQ9sih1q8UJRCTPTmHIKd84LCTJYv6hbeMtpWnpSnzBWZDeScKld4SyRjHC8
	qvSB5AGjSrMt7EpMmTzpzaSzDUxYUy3U4vnG9IQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:HworyhgcStNKz14c/8D1fKGjE1HohEvLKjT/9W8YpWo=:yA/maIpyJp4hX5gwhSIBjP3coquktcQs8B29jXhoY+8=;
X-ME-Sender: <xms:-PEia97N_raFuIaD05YQn1fD23TVGF5rVga46io2DmpOhJdjaI5crQ>
    <xme:-PEia1vvqf-FvSKwnFW3TGkzaFg_iytp8oHHsMMtWQZ04Jh-J-e3JXJbJdWTfz3LD
    zePPEUtfp_NFkovFr5jOjedqVi3w6AJIhz9CYqRmOLBhbcBkCBF8LqG>
X-ME-Proxy-Cause: dmFkZTFlQ4lBQEDILbHfCZsFQ2xHjWxftEt/7TrGOkv8aQorqde5s908PkvlWRSpbhhFzR
    LI7TDfu0QRRi6GlGmoPAcFHa8fFW9qDQ5x6EbfbYThXQ4VvyBWcZksOBX2XbH7BWF3FS3M
    EsSbox5+bzVl/2xDoQizRr9F6imBp2kNb/Uzo7KxOrHo58A7bdaShVwpL0maJ7lSDZaxSt
    k2fhR0gLxnONfKDs8XyQ8YOwGPwnHW6oove/DSwTF36A1Ey6uqqWMdQdINzFx4Rg1L9NCs
    769FIloH5ro1Fb6AT9JMBrYX9Lcjp+rrA4+dQxnek//nCp9AUa68feMa4C2VVrxonrlLpk
    D/gtasWiqp6ZfQr8X0Kq4pVayxTpmEodyqYkPRn50zvmIYittYynsR4xR4CJrd0Do/NLlu
    YErPKOrCLYlXJVVnbjW8+IfVQ7RPKoDkspgZqbnrEPK1Z9yXCpQnKybl1mOzbB8NrNCXpl
    qIISzbdVaJJMjyX3OeF4R5J5FVcrjT/kPOVKpk+Sv6BsxyrJTICCTOl0TxBkrZUAguBPTQ
    qeDUIkmfrFjYH4a4879SQHPHx+XyIXoULt4vImPXxTiGt3uzx/M5mIcqde0m8/UMKkmI/G
    UxbYIu6rPjBtS+GVYSmkegWf1FRrJyFav1MYZwxAeG+Rqq1eSUoKG2s2wOkg
X-ME-Proxy: <xmx:-PEia8i4qaPN6cPvHv6-fR7DMiskTJu1LwYhYUQos-R8k6tIkyKsdg>
    <xmx:-PEiawerPUKU7qxT7Swew3hyeQPQpd9mdbvcLcTiDhjoFiZVukqhzA>
    <xmx:-PEia3kvSeCBVjvB0jLDW8-c5rPogGHRjceTohGSQ2EfD2yp-A5QzQ>
    <xmx:-PEiaxvTiAyIwM_jvTursMVswFBDAHg1v30_V2MdsEM80uzc311xjA>
    <xmx:-fEia-AAQFuKlSeIbDwcwuQD_5x0WwY-UcM2cbTVK1GH_j6myivYWJRK>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D886AB6006E; Wed, 16 Dec 2026 15:18:00 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AN89cfypHZOo
Date: Wed, 16 Dec 2026 15:17:40 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Andreas Gruenbacher" <agruenba@redhat.com>
Cc: "Alexander Mikhalitsyn" <alex@amutable.com>, gfs2@lists.linux.dev,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
Subject: [PATCH] gfs2: hash the quota id instead of struct kqid
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

gfs2_qd_hash() hashes all the bytes of struct kqid.  That only works
because it doesn't have any padding.  If somebody makes kuid_t bigger,
there'd be padding, and the same id could end up in different buckets.

Hash the id and the type instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/gfs2/quota.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/gfs2/quota.c b/fs/gfs2/quota.c
index b2984fb7b35c3..ade7e341be3fb 100644
--- a/fs/gfs2/quota.c
+++ b/fs/gfs2/quota.c
@@ -88,7 +88,7 @@ static unsigned int gfs2_qd_hash(const struct gfs2_sbd *sdp,
 	unsigned int h;
 
 	h = jhash(&sdp, sizeof(struct gfs2_sbd *), 0);
-	h = jhash(&qid, sizeof(struct kqid), h);
+	h = jhash_2words(from_kqid(&init_user_ns, qid), qid.type, h);
 
 	return h & GFS2_QD_HASH_MASK;
 }
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-gfs2-quota-hash-1ce700f487af
