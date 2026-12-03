Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327557;
	b=H4H8wVcM35zeJQKtZN0EJvK/n3YzsVtS6UVdPNRFOulCfcj+imif1rZcwi/3LRZEL5Ec
	 +/bjmSxoBtk2v27c9zZSw2Zfm7p3ZlZE/ku6mfdiuBJcNI7xacioiWP/j62TdmT9pdWfM
	 V9Sa03nxR4QNqpZ2J+7jcZ4iatvxRg4QW1sLbxqN8NACUZB1wqWOmkcbLtW70wpoQOpJG
	 /cM/WRymbsQxB33wSyfBxDowPeunTesRCgJ00tQb42bdgwlVzkXGInNKztf7nnecu0vfx
	 0p1YN9rkizEGG3JX7aHvPfgbsJGW/TkejoGUZ4nIUI+/2OR/KOKnWm8iLy8CzXuHRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327557;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jW545n1rDryvmilduJ0NNpMxL3/5uB90FbGFQWL5s8=;
	b=DnLCvj2Mwhv8+CCrSnas8u6384IDUpoc1zjm6WdcmTbOxYZEBsxKLqaw9jmXHschhWYy
	 UkPYR6XjVfqZ0LXV9e5wDQDAQIwxgC4QHxu+3kshuBTYyfxJA0VvKCmMDK7zi/XaZakyA
	 ehCrxVbmER2dvFOI0RBSzW5TesZ9ONVhlWxGsohIOj142qZEslnIhGMTAVuor2nvYIW9/
	 EXkFAFcYS4O8STUxdt2A+gSDIjmg8pODfRJDmt3+kUs9NMhSyc1W0HMgiag05ndtPcYBE
	 F+PrbqRIfLsc34Kd1ZN1bK+hnzV4Gvw/BusaRFdTG7Clmao6KGAwJaz+JdtikcVQB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oopzL0oh;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=sUzdw35n;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA672606A322
	for <gfs2@lists.linux.dev>; Thu,  3 Dec 2026 19:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA672606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oopzL0oh;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=sUzdw35n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327555;
	bh=jpwX9hp7tMhiBc8fqiiJtazPNBR/Gc2b42qScABRMLU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oopzL0oh+iNOk/68H/saEm8of/w1G1nP3lJgQEAsOW2CcdehYFEFNNMtnfVPLSkBb
	 fyinUDKU9fmWrqjWbmhN/1sn2SBy5ODGW8exozVhMHq1de6cgSklofyn0v0V3qTmoB
	 AGKRVn3z4+WcFUlshvjN4DypPWznlbE2nwpYrMxz3HmRO7M/Ogy9vU/BvQOKziaqAR
	 L099tT9xz4hL+sri/IgnZoH/i3EDbNfRFENM3nzXWMfmVuHQ3CdweruH5aeUvYA6go
	 uWv/J4Iv2AIw6G6gKrkDMc8ByzjDrW+IjGlYN2VfylyhhbLMe2Fs5cqDcjZQWtE8jL
	 4rxeI4es9TeJg==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id aekef2CgR5GC4axtOH6RDw
  for <gfs2@lists.linux.dev>;
  Thu, 03 Dec 2026 19:52:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327555; bh=jpwX9hp7tMhiBc8fqiiJtazPNBR/Gc2b42qScABRMLU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=sUzdw35ng/tPNGFp4bkyUTteF8QcJz5b9sraVTRBhRgEoqaCxP1KMlJgKu/K2qr6G
	 PNOdikHS+zaViFdwVglT48jBzj+2sm/kBF/UpH/KxMu+8yGJTbe9J351z20wIsehJs
	 +TuZBeIqchGoQQ5PW4t3W5cNmHvDzIU28k6VhjygktZx+tp4dZOKCYBpwQrr9UPStp
	 yv3wzRaJMAa5qZqDiu1BgEAbtaH3ZREwbHf6fz4fHtgAYBd8bvXZOES4xF6P/Xc/bN
	 6zmECP+rVSRu/ZrWMVdMCn07vTKx2Eu7EEVwLeRVSCWEDxjFd9ZaTBH4gXNSLqUbcP
	 p1qISAv5M32BA==
X-Session-ID: N5wZ1A+GR7iX06jPZ46ekg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VqKlKoMlFqJZ+Hm9Fxu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id N5wZ1A+GR7iX06jPZ46ekg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:52:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] gfs2: validate log descriptor tag counts during replay
Date: Fri,  4 Dec 2026 04:52:34 +0900
Message-ID: <179632380570.3852104.9882872917590234700@skku.edu>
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

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Perform the length checks in pass 0 as well as pass 1, as suggested by
  the Sashiko review.
- Add the introducing commit for databuf_lo_scan_elements() to Fixes.

v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/gfs2/lops.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 657edd406dd1..61cc39db4437 100644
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
@@ -1000,13 +1005,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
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
-- 
2.43.0

