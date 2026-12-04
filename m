Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366317;
	b=MrdsswIyvTVG36m0z0DOokTesxEKxk1vgPXaPBS4Bv/MlZXZd4Ep0FrY1IfGeA/GdY7d
	 IMRSgvUdMvrLLcsi+njFZHBJKzOmIaInKYVv8eQlIZ6xlwRqcXgN6DuFwVniWQQ5blyok
	 97xbX/Ktm5gjNSEH+rrRXc9up1Ler2vjQOXSI9ntYur0sXZFnlHqqrIOGy2H4K1vGxZQO
	 FToL2OWFOPK0yLrPHoXAj338Z9JVzW9ZtXRl+TO2nbRaXHu2mNuNAhpycHqrZk2+EpSxa
	 g80GuhbQ1Xx+/J404tjujfuiAKbEXqLj7xWa2L+naiMq/8ckGLU/t9HrHP8WjKZ9W+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366317;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uEjCW1P1dZek+ZpSDQ1NtW3iv+wcHLMHPEQpqX1JQ6E=;
	b=SFywYZ2A0hRy5EYXWVrGCGxZaH3O8ltG+HYBWUN7lAuNbkeQgcjHDF8NxIn/B3XluegF
	 qllhpxQ9ULr6e3j0Lf/U+bQksiB80VLzJujK7B+mC/hzh140r41w8byPGhA1ouF19s/ex
	 vv7kgXn147hB2MvML64iu9qGJJXVJfBouELDVY+MT9h8Ab2Y9srfqBjn8PHxEx7+A8GjV
	 OKTitNNt5zGmH/nuFp79izIErDxD/f2DsTXlrGYmZChGKE8u2F7uOAzhCgNhwAF+d0zYm
	 aOc7zd+MYfHLOoBwX0BBSs9jDPuFjgT2WSiKhURSwZXqemdaYg7ABNLxHtTXr+TpEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=e5YGrNMt;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhemob9w;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF22606A338
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 06:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF22606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=e5YGrNMt;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhemob9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366314;
	bh=uC59rUV8xm+7ynB7WStQdVXj53zepFh3dpxyOHhhq3w=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=e5YGrNMthgc0VprnSUPzRY5cpXXsCcNEBBdKfGTnTRsEUv4rWTb3VZsTIinfLrbiZ
	 cqBomLDAtqhFVNVgMFwEznApa6xtDyb/phM7kL3C9xmVjU5f2lLQQM5KM3QGl76L9P
	 zW9e8hQqN/DOAlJ93bnk0n22jOHOMJ0gw0U+dOFXaXQv9PbK+aYwFOsdC60/ZUF/cX
	 ZVJgVEz54o+sVJfPrcZErO3Kx2D5AD2VkvjsvPhpxICr3XNlNxQM4yb64LNzj5D0Hm
	 g9/dzkLyro6n8VCwRHu++YJsA7n8eP0pfYwI7idpvaSRZXG0EkXd90hjtVR2RVcwDP
	 sc/hva0uZxAwg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id wTlcfovPTV6Wb93vpxMAxA
  for <gfs2@lists.linux.dev>;
  Fri, 04 Dec 2026 06:38:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366314; bh=uC59rUV8xm+7ynB7WStQdVXj53zepFh3dpxyOHhhq3w=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dhemob9woLOQzoFstCsjOXcl1JoGACtjllInCMY5P1iuBl294kAb9Iq6WtkqiwK3u
	 +OlW5T9p7m3pD0ifykmpumFDlCjBNnchdl8ie+XAfalHHRAbvn0oC7tJKqH78vIqdV
	 CcMJ0VZB5oyCbmqRg0MhkyNYUwIpgVj2L5YwGFl/m/3alf4S19axliJszOLuCXrZw6
	 MmDweW7b3ywGQqxe0WWrZ45TNcyx3+YF/7SZc4nAn1tLrceMj7acdbaYibohm+sVdf
	 zvPSz94d7izLSVFBsHUsX7RuF9XmwYKsfHJtd/SL7lxC5YHeXwCQeGVxvSPTaFWKdd
	 1oFAyWqFaRfdw==
X-Session-ID: u5v0KUe1TMCUIe6ZWR4IgA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqbqKqMlFqJZ+HmdKxvq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id u5v0KUe1TMCUIe6ZWR4IgA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:38:34 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] gfs2: validate log descriptor tag counts during replay
Date: Fri,  4 Dec 2026 15:38:33 +0900
Message-ID: <179636379461.1106205.14894674361180500595@skku.edu>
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
makes replay consume the wrong number of log blocks.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Add equivalent type, nonzero-count, and exact-length checks for revoke
  descriptors, as suggested by Andreas Gruenbacher.
- Keep the metadata and journaled-data checks added in v2 unchanged.

v2: https://lore.kernel.org/all/179632380570.3852104.9882872917590234700@skku.edu/
v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/gfs2/lops.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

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
-- 
2.43.0

