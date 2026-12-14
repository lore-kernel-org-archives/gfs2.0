Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214543;
	b=hnLxrAvOSsNsonmuNGiJdyP9D1C1S8I1DDj6q9+v/vjwRiKw3NIYzRpIFyMgP33pDq42
	 +8K7QswBTo+ixs36muyceAzRIu2Gt6Txmbm7gSfFzOduLzhcsUUhNKAhPPRtyw7JxC4AY
	 P2glcczT6Jj6r7Y0aVOIDWnPOpQrqy1V3BkUogaifizI22otlYtE66E1It8x8SNMAwWlS
	 xOZy8qhMYUCXd/FPKP6kHc/wrqK84OSuqE8vCcOyXf+Ynfh2es/LmOOErg8V8p5vdTksE
	 c5K2if322ArR5Y7JybK5bv7no64IN3g4/dyq8xn8ZRUrKt7dvYAgcRje1bP/FUzk9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214543;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=+sDPnO2g6CehuwDjgS/Q/rC/NlvV+eFDFtdR9UasBqE=;
	b=OvcOVWHc61TT7kMtJjnogV/22pFKsIaFmZ5DX2kBB+wZAUHpDbqad5WS6icLlXNMkSId
	 MalcMGZjt378Ne5TP8olEtZFPRnuCyorvo+8EzofUGJoUVeNH1X4QmkrlXbkejH+JOvey
	 DEeM1UD3KEHfzDQvCn5t5QlizvVC0lgZl2k98+37pJll6Cvu4CFNnngZ6BuDFc3W5BoNm
	 7s3lBEbaJSg+uXhNVWQDxG+/D/Fhfw1dayZFIoYJv1/bAJ5MYq8m1am8SgTz0p0HAclLV
	 jwS9I/HtRG8qd1pBEX4HgU8YzWB6tDmNt6Oe8vZiuyUas1UzFNaxBcn7FbnKsvZwZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=daHMkBZp;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73295606A327
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 02:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73295606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=daHMkBZp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797214152;
	bh=+sDPnO2g6CehuwDjgS/Q/rC/NlvV+eFDFtdR9UasBqE=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=daHMkBZpHJtOUJXPJEvJgmGsWcRCX3gM+zOWpkyFgUCrYVE4DpBwmLUeWJ2z9tm7T
	 MHByN9eplL/ruttwzPEQyV7wsi2x326zZY8NBTcSWsLjj3DDGtgd0Mh5oH1ORmSw+c
	 DZif9haCJYyWNAwqeatv3DJSlgTxsD23r2Pahuj8=
X-QQ-mid: zesmtpgz5t1797214149tafa021d5
X-QQ-Originating-IP: rE9rLOzvkdrHec+LCkLia9WU7g/LqgBc+1Habb0wUGI=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 10:09:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8427507612536534271
From: xuehaolin@uniontech.com
To: aahringo@redhat.com,
	teigland@redhat.com
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 3/3] dlm: change _dlm_master_lookup() len to unsigned int
Date: Mon, 14 Dec 2026 10:08:49 +0800
Message-Id: <20261214020849.550590-4-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OQhZ3T0tjf0aYNvHv3TBsBkXSaD5ZhIPeeHOpR8FeuaDaAjI+FtRE+/e
	kadrEvdMeBKWoMsuG8zLKDelOSAFm7BRWtsgDXwL/1KZ0fSAQcidT4dLyQ49zgvYMDwOXPU
	ienlB06NjQDdjD3m85t3ktS2OraQeVG/P/F2XWWbUwUOJIkE0J4+AvdhfvUoEbwL8BPE8gd
	8T33y8vngg69gZzn0Y0gaMV7FxqJCtgQHbKVd+NdO0XdIZq3J8mWH2WvdCDErbjYIe3tkgV
	zbV7SxofONSv8JFv5848rzj5nL26oc2myiisDJchnBVlNlIH1rTkiAJEcHMi6q1TkNFDo0l
	ldWqD3FKRwwrFZUddSzbP0/prnO17rv2VJCfyAgJx8ilBJyT6ovuOs3p8KhOms28RuJqEbn
	ky04ZAawuS5lJ5McqZhgXrnX1PipzTWTr4NwTQCiY7YyY9htF5rwbyZzkgJqB2dKC1T7FMc
	PedTeDMyJno6KzrJn0uiCwBcAVdiPRTQITU5+OU2HDiau9h8RxjI6HZrRcLNcKDcInsya83
	cmnumPNBUgs+8ZtRKu50x0mbQj1DlU88cuW04bXAXnpG49+SQbjExEcAu1OeOH6NK0CzkBI
	jciArIDDGpqozx7DxAnEVrWgNaUZ1BCoF+xRNd0E+9TZwMYFdxtuNrjwxsKAqzBTBB+IdD7
	eJT843dIU4gUCmpL8ptBgdAccPVzU55nP/rhAYs5w2/mxyetXqTaBIaBKsQucZcPQmzxP+k
	rmYXQLHJIfi9BwLFS6xWL7gY6mnhjIHzSSrBpSOqGAXquL7aB+W0j3s5outInL250YYY9W/
	Hcgh4IFKljwtPApz2DSRnyVdAQumfA7fRNxuEIeO7dvpsATcluXlpO1Yoiw/ScFWoe6JVYY
	9WDYN6Fv+P8rbz8OYOc9R2Bs/wOZhoosMrS3iNwawiahH6C0x9Ye+V2khEVcgM4EkxKBTew
	UqNMr+5G6F6sRnXcVMKUy7/iJ51fFTchvjTWkArd6cyjYWThGBzObef4Jx5fo2EDWIsFx9i
	taDZGptOIrL7C93GhFs15o4c2r5sFe0w4w7PUxdPsTvwr+7uzbSlHNF/WJxXQ=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

From: xuehaolin <xuehaolin@uniontech.com>

The len parameter of _dlm_master_lookup() is derived from
le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom)
in receive_rcom_lookup().  If a short rcom message bypasses the
midcomms length check, this subtraction produces a negative value
(int), which passes the existing "len > DLM_RESNAME_MAXLEN" signed
comparison and reaches jhash() as an approximately 4 GB unsigned
length, triggering an out-of-bounds read.

Change the len parameter of _dlm_master_lookup() and the public
dlm_master_lookup() wrapper to unsigned int, and update the
declaration in lock.h accordingly.  A negative value cast to
unsigned int becomes a large positive number, which is caught by
the existing "len > DLM_RESNAME_MAXLEN" check without needing an
explicit "len < 0" guard.

Suggested-by: Alexander Aring <aahringo@redhat.com>
Found by an internal automated security research pipeline (static
analysis scan with automated triage and audit).  The fix was drafted
within the same pipeline and is submitted after review by the human
signer.  Reproduction was confirmed on a test VM with a kernel module
demonstrating the out-of-bounds read.

Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
Cc: stable@vger.kernel.org
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
 fs/dlm/lock.c | 4 ++--
 fs/dlm/lock.h | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..544bfcacec27 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -1263,7 +1263,7 @@ static void __dlm_master_lookup(struct dlm_ls *ls, struct dlm_rsb *r, int our_no
  */
 
 static int _dlm_master_lookup(struct dlm_ls *ls, int from_nodeid, const char *name,
-			      int len, unsigned int flags, int *r_nodeid, int *result)
+			      unsigned int len, unsigned int flags, int *r_nodeid, int *result)
 {
 	struct dlm_rsb *r = NULL;
 	uint32_t hash;
@@ -1397,7 +1397,7 @@ static int _dlm_master_lookup(struct dlm_ls *ls, int from_nodeid, const char *na
 }
 
 int dlm_master_lookup(struct dlm_ls *ls, int from_nodeid, const char *name,
-		      int len, unsigned int flags, int *r_nodeid, int *result)
+		      unsigned int len, unsigned int flags, int *r_nodeid, int *result)
 {
 	int rv;
 	rcu_read_lock();
diff --git a/fs/dlm/lock.h b/fs/dlm/lock.h
index c75975937331..7a6bc77e107e 100644
--- a/fs/dlm/lock.h
+++ b/fs/dlm/lock.h
@@ -29,7 +29,7 @@ void dlm_rsb_scan(struct timer_list *timer);
 void resume_scan_timer(struct dlm_ls *ls);
 
 int dlm_master_lookup(struct dlm_ls *ls, int from_nodeid, const char *name,
-		      int len, unsigned int flags, int *r_nodeid, int *result);
+		      unsigned int len, unsigned int flags, int *r_nodeid, int *result);
 
 int dlm_search_rsb_tree(struct rhashtable *rhash, const void *name,
 			unsigned int len, struct dlm_rsb **r_ret);
-- 
2.43.0

