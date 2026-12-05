Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458947;
	b=pBqpjO2EPKZTkgjQzc7z2BOKaQoKvtouj6QOMU2MhuEi0gCjrvuSkx5HhlQJ5g1sKUAJ
	 eQBJ1MHAi9qcP6I59YADDkgXhCoy8EDfKvPjMZvZe5ca0OEqv6MP1unF/yKAmNEs4GWqt
	 1N7Ic/xgdV11moshIQHsvGfBpSKlqcLF2jAat4dp98ax8RILloXQREBTfGTz4Zy6dMTDL
	 1etalJdbaOC1ndunTPvyv0XDMrPcjrpEd72O0WVb928rXiiOlGvLftSsH2U/BJenlBLLC
	 u42N7nzl181HWYmiKgxoPDti1MUSyg0i3qx8xSkc314NzEiCjZcm3Ft7Py4fptgIiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458947;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SclkB2SPIx2PiGWlQxpVCXcSt7l86AGGPu9VtrlZ8TQ=;
	b=plAAbdhwo1T5o4RlNNj/BiE0oLlH39DmIBuPFBO5KTlGdzpIg1twVzuhfvTyPwaXqajR
	 3SX/NcVpOmTGSqdPtIS1OYNmooQsStnxqwVl1PAY/R+BFAtkzA/kgwGj0l40S+TsTX4r5
	 ojOk6+F/NwlaJ5kLZmGf+Xgfvg2LDF2dtOr61PQxa+ytk+g62fXeUYvV6DCRsAzUJ//b1
	 2i7KkO+lAiT5BzwCLC4Dky40rwzAAsKfUV1Apd8dyaghABq6w2/yd9GKDhiml+nf4wZh4
	 dLRm9Fe9/vHabD7nR8ut4Y03U0l6MJayYDpmSWZlHLYiS7jv92N1Uf7oDQnN0mGZRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=wCy1iQKN;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rM+pZlk4;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE41606A322
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 08:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE41606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=wCy1iQKN;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rM+pZlk4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796458944;
	bh=lGyo2fBBVmuV4eDbVrobyqeV5L1dA4AQywLI6gRsB5A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=wCy1iQKNY+4gJNR+TaefAEY2U81+eTGTeZ2C8cqdcrDyDKYgh3Gw7EeGwFSM3jgSC
	 I16OyGufwQGkzrMpwTkhGfqk0hxQhc+rUNDhI/d46tXlwMnsKOtvi0jQdyiOm1TRyy
	 u07Gulm3Qm2pGnpGPnSPueP1KBBHwFTONIjXXK5i1AzsuERZlc7Aw8J0VRZZoBB5rb
	 OYfLWWR8XtCoL+T9a1GJQ9N4nYg+YKQzsSbLNgqLLsg1/uNOvsRIkGr/HpOQ9mtFzJ
	 WepWDzoqCUoZSXEBUGe8OynnEM7zzj/wmUApg/BL8GSsC5Oc7NVsIySvLYfyFF7NW2
	 0VxwPZ6+uWkXw==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id wZUICul6RKun9l+PWDFVJA
  for <gfs2@lists.linux.dev>;
  Sat, 05 Dec 2026 08:22:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796458944; bh=lGyo2fBBVmuV4eDbVrobyqeV5L1dA4AQywLI6gRsB5A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rM+pZlk4uL4G2nvbk89BJnG9vdwz+AMWa4heKFpGDGAw/CL02pc0wReQJm/k/zyvS
	 n9zd37DU0QTjIPq/ezhHYK3WMFgFKu153efWG++UJB5xAddoTAm1MMomrAs6PqcoO/
	 Wh/AtxWLMt7IjoPaPzzFarvp8Cq7kz9SdiJJWhBCzdjXHE1Go30mmOKjv7b2CHxzQ3
	 0svcFjKt2LDeRzATJkY7+SB9hL80M94Whbwwb1HU1OyuuQLHS077WcxoSZJuE0vOXW
	 JhjfSCyBYqE2RX49KaIKHWXj8Qk1bC8uBYQpEY2k+ZrYmkLb4SJX15EbeKlg4ZArgf
	 ONgR5pMHI9iEQ==
X-Session-ID: ZJdpygCjRxSS0qpY6CBrnA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqYZFAMlFqJZ+HmdFAEr+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id ZJdpygCjRxSS0qpY6CBrnA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 08:22:24 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] gfs2: validate log descriptor tag counts during replay
Date: Sat,  5 Dec 2026 17:22:23 +0900
Message-ID: <179637501339.1425433.12125703467334955836@skku.edu>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Journal replay trusts ld_data1 as the number of metadata or journaled-data
tags stored after a log descriptor. A corrupt journal can advertise more
tags than fit in the descriptor block, making the replay scanners read
beyond the buffer.

Validate the format-specific tag capacity and the exact descriptor length
before the replay-pass check. Besides protecting the tag scan in pass 1,
this prevents pass 0 from advancing with an invalid or zero ld_length.

Apply equivalent consistency checks to revoke descriptors. A zero revoke
count underflows while scanning, and a count that does not match ld_length
makes replay consume the wrong number of log blocks. Compute the number of
revoke blocks without overflowing the rounded-up numerator so an on-disk
count near U32_MAX cannot appear to fit in one block.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v4:
- Use an overflow-free block-count formula and validate the revoke case near
  U32_MAX. This addresses the Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-249266@kernel.org/
- Keep the revoke descriptor checks added in v3 at Andreas Gruenbacher's
  suggestion.

v3: https://lore.kernel.org/all/179636379461.1106205.14894674361180500595@skku.edu/
v2: https://lore.kernel.org/all/179632380570.3852104.9882872917590234700@skku.edu/
v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/gfs2/log.c  |  2 +-
 fs/gfs2/lops.c | 21 ++++++++++++++++++---
 2 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
index d6876d2091c9..8dbebb432ac2 100644
--- a/fs/gfs2/log.c
+++ b/fs/gfs2/log.c
@@ -58,7 +58,7 @@ unsigned int gfs2_struct2blk(struct gfs2_sbd *sdp, unsigned int nstruct)
 	if (nstruct > first) {
 		/* Subsequent struct gfs2_meta_header blocks */
 		second = sdp->sd_inptrs;
-		blks += DIV_ROUND_UP(nstruct - first, second);
+		blks += 1 + (nstruct - first - 1) / second;
 	}
 
 	return blks;
diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 657edd406dd1..e08d221f038c 100644
--- a/fs/gfs2/lops.c
+++ b/fs/gfs2/lops.c
@@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 	u64 blkno;
 	int error = 0;
 
-	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
+		return 0;
+	if (blks > buf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
+	if (pass != 1)
 		return 0;
 
 	gfs2_replay_incr_blk(jd, &start);
@@ -925,7 +930,11 @@ static int revoke_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 	int first = 1;
 	int error;
 
-	if (pass != 0 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
+		return 0;
+	if (!revokes || blks != gfs2_struct2blk(sdp, revokes))
+		return -EIO;
+	if (pass != 0)
 		return 0;
 
 	offset = sizeof(struct gfs2_log_descriptor);
@@ -1000,13 +1009,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 				    __be64 *ptr, int pass)
 {
 	struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
+	struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
 	unsigned int blks = be32_to_cpu(ld->ld_data1);
 	struct buffer_head *bh_log, *bh_ip;
 	u64 blkno;
 	u64 esc;
 	int error = 0;
 
-	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
+		return 0;
+	if (blks > databuf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
+	if (pass != 1)
 		return 0;
 
 	gfs2_replay_incr_blk(jd, &start);
