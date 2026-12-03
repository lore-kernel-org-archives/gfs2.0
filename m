Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316367;
	b=L0WlSmDQy9whLzqFk5zyb0sSvdbkqKqAVVBYtfsC0L/YiosU+horL3CYSxvjH4ugTe9k
	 lxtfN0VVjlDnBnNdPxkkWiBsXvAD6+qHqZAEfkMvwJXKprBGP09d3Kc6pgUWHHqhSdNU3
	 RDGcr0LKgbNjv3PhcZwQib8T0re6gBehJXg5gIf+GP2JjTUJVL10mVW8Eum4ZGkRTTR6G
	 87plvmanYqJKLckXlgqXl9/sXf4t+L+U/whOfqiHiiOiV3dU3FahSH8nDWFWsm4FOmQBH
	 UIZSZpXi74+eUijOAaKX9xTp4T8nda5uRZ7Lujbt0YWu0EKa40Z0hId2nX4RCH0A+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316367;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PZfCedQcPVNuoRxf3VrTdNTlA03LDBkAU51OzIG9x9g=;
	b=fhX/7cut5BcfhiIX8KJzigVjf7RsKlsTSJR21+GyLPkUpMS4oZLrMeNCbkT52s53Pe6w
	 cofDDCjZHf1tgIGqUCiQp/ONrHdkBXv06/eq1HMnn9BmYkMN9FuPPp4xDrBESZkunD6Di
	 DFZbXWcqoqpnnKafasu35m9JUPAWfzmjzhXrKls+hFWZ8DfJhnsl0VKk5xKXN6ydG0lNr
	 vPBS+w24ZkHOhBRHsNcQ1WifZWDQNTe/ebE0zZ27zHNNXcHs0yDDz0LeFgaOiG8dSgY6a
	 zv5+fymOBuhNYXR+Nmd+kjMDcN9Ytk6pqxoM+o67ELo8dd8u7wK3chCDFCncOcezS1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=LwCnM8Ov;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="pJ/pm8Qt";
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41478606A32D
	for <gfs2@lists.linux.dev>; Thu,  3 Dec 2026 16:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41478606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=LwCnM8Ov;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=pJ/pm8Qt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316364;
	bh=PDai9fgI0d4DoAbC4YfCTCiPD4vJZAJjMhT4kMlFTa4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=LwCnM8Ovu6fMdtUdyTbTbR4g68bToCJ7e5h9n2+7Rl9BsyHZke5aXsAzOood3TUsc
	 ni60Nf83ziaeG1e3xsDQBC3uoTkErXLIrD9/rheqjIzZSeRIgYwwfdtmbMsJ8IpYa8
	 ElTnOyZ0vp9mOFzhELIygBWLBulD6w17WxAESbFaSC2I7jvtsdebf0uqUzfvbyX0dN
	 6tYCEcJZdpSb+3QqhKHKbtpdcDYL0QLqUXEbD6sFqEuUt3Eh0FEof9u9yC2fMVjjXJ
	 OWrnDT/PKEvwhOsoFmYLaO1W6E0Q4PFh5ctSgiDOA2xag/hmJont4RzRYAgS5iHc2n
	 aF2qwNX5qsHiQ==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id JewUBtb4SQ6eEX8SrfRzAw
  for <gfs2@lists.linux.dev>;
  Thu, 03 Dec 2026 16:46:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316364; bh=PDai9fgI0d4DoAbC4YfCTCiPD4vJZAJjMhT4kMlFTa4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=pJ/pm8QtADTehQy9J4oOgMY/hkZ9lCOOOwVBmVLLaS0Eg3WMVnNo5xBU03utRy0F9
	 7UAF7os7/XvRpD4sVmqrSf8hhVxHCmyQpmq6GGxESQF8r6yZ3oqIZuAQZcw1bdOtIE
	 pVwCcTD6qmWwsQbIqJpQFqu3d3QoXAh3F2ZRsLcM/CkVKmua/oZL+cGgVsBlvI5XqN
	 8FuqOq9nofqXgyvqYeHr0iyACa39GXxtIXBCiZDx3SG9vIuOLUnc1wOeNpvgd3yE2v
	 3cl/9Rtev/rwcUAJcl51wij1ylqRP9TzgdJG3FRyubrYUvcNTzCBa8vav6hoVEKEFd
	 Nf89TTXwhh2Jg==
X-Session-ID: uoAvzpeNTuepRI4ZA3qA6w
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Idn/KoMlFqJZ+HmdFovq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id uoAvzpeNTuepRI4ZA3qA6w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:46:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gfs2: validate log descriptor tag counts during replay
Date: Fri,  4 Dec 2026 01:46:03 +0900
Message-ID: <179620509057.2012504.1338760759852960966@skku.edu>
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

Journal replay trusts ld_data1 as the number of metadata or
journaled-data tags stored after a log descriptor. A corrupt journal can
advertise more tags than fit in the descriptor block, making the replay
scanners read beyond the buffer.

Check the format-specific tag capacity and require ld_length to account
for exactly the descriptor and its payload blocks. Reject malformed
descriptors before scanning their tags.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducers mount crafted GFS2 images with a dirty journal whose
single-block metadata or JDATA descriptor claims 8192 tags. Mounting the
images and replaying their journals requires root in the initial namespace.

The decoded JDATA trace is:

  BUG: KASAN: use-after-free in databuf_lo_scan_elements (fs/gfs2/lops.c:1019)
  Workqueue: gfs2_recovery gfs2_recover_func
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   databuf_lo_scan_elements (fs/gfs2/lops.c:1019)
   gfs2_recover_func.cold (fs/gfs2/lops.h:72 fs/gfs2/recovery.c:241 fs/gfs2/recovery.c:510)
   process_one_work (kernel/workqueue.c:3497)

The decoded metadata trace is:

  BUG: KASAN: use-after-free in buf_lo_scan_elements (fs/gfs2/lops.c:795)
  Workqueue: gfs2_recovery gfs2_recover_func
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   buf_lo_scan_elements (fs/gfs2/lops.c:795)
   gfs2_recover_func.cold (fs/gfs2/lops.h:72 fs/gfs2/recovery.c:241 fs/gfs2/recovery.c:510)
   process_one_work (kernel/workqueue.c:3497)

The patch was tested on v7.4-rc5 and rebased onto GFS2 commit
2e177e272b59 ("gfs2: fix withdraw after SDF_JOURNAL_LIVE clearing").

 fs/gfs2/lops.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 657edd406dd1..57220afac091 100644
--- a/fs/gfs2/lops.c
+++ b/fs/gfs2/lops.c
@@ -792,6 +792,9 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 
 	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
 		return 0;
+	if (blks > buf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
 
 	gfs2_replay_incr_blk(jd, &start);
 
@@ -1000,6 +1003,7 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 				    __be64 *ptr, int pass)
 {
 	struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
+	struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
 	unsigned int blks = be32_to_cpu(ld->ld_data1);
 	struct buffer_head *bh_log, *bh_ip;
 	u64 blkno;
@@ -1008,6 +1012,9 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 
 	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
 		return 0;
+	if (blks > databuf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
 
 	gfs2_replay_incr_blk(jd, &start);
 	for (; blks; gfs2_replay_incr_blk(jd, &start), blks--) {
-- 
2.43.0

