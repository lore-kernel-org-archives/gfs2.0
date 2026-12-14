Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214187;
	b=YFYUhTrJhn/ssIyVcEhbuUsnp8QFg60wsgtsnKLkaYZqyK9nq7mMd+R7kxei5z3onOrr
	 OLagpAtE9xyyK1F3vq8gTjuL425j3bkjiaBHfoergg73aAwH/Zpys9xw+/zAzp521yvAx
	 Gk5HG/hJ74TLbMAWL14pLjOaut5TMvytc5n3WwtXPKWbGFIu2vSQpydX3yRK3WIw09zqz
	 Xg1myYdQglHTCM+hpjZeKl2w6Gh1COs9MjpFuQuAZVtv2kFrK1ZpUetFHDAwHyQ1oGYXK
	 KMBTxxlweUzJZkWz7rzD7BTS6JlIW59oeByBIUAcnWWn0OnOSqoUjBiHF4h7Tx/zXxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214187;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=rc8ZbedNpnOi/HeuxzPtY+I9mi4tR/gTHH6TWPTldcc=;
	b=KyQHWPLwcZWCe9sLM5txJFud684Nqcx/BgeAR+fW10MzRIRGwmTB8S1k1BWOr6TP0Gpu
	 0X3wYqBUC+giLeBh/bgy0TOmuEnKQ3ORPYm2vM6DA36/clbiST5SmDi1pTi6Q8E/eny5v
	 8zHHesXVvrxP4PLN3M8WPi0LSq9FFRlADM/7BmKZcwCubHPG26KEvHfzP/TKx6Tlx2JxR
	 NBUb/WF7yz9w8/1O51w9ktX0ueVlFyfg15f42xSKZ4HibRwC3orsS3gTjYFoCPtvumdMj
	 I0pe3j4aAMvZWa9ks8qT1Dt6JT+EM3f3zLBPN7wp8LICVcBoKg5W0RbxaCuLUCvsEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jXIlyEF5;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BCF606A31D
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 02:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=jXIlyEF5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797214143;
	bh=rc8ZbedNpnOi/HeuxzPtY+I9mi4tR/gTHH6TWPTldcc=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=jXIlyEF5IUn47vup6DHbQGu4MbrmWcXi5zyAg9ZxMOhgJL8Hsen1rImEpQ6zC5EF/
	 UAZC2Q7B2sgj46tzKntNQzfdBhzvEF3yKMPcBNdgnbuiJYWU68z4IWjEqJ/6vWvApn
	 EAPS3J6U8YIOMzXGE2grHV+9xqoayg3qXiKH6WZI=
X-QQ-mid: zesmtpgz5t1797214140tae7a712d
X-QQ-Originating-IP: 8HebFSTwoJ5iU+fB8M8JCE6J6lcCgvBqqC+5py0hdmU=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 10:08:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8521189209347121563
From: xuehaolin@uniontech.com
To: aahringo@redhat.com,
	teigland@redhat.com
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/3] dlm: restore rcom length check in midcomms receive path
Date: Mon, 14 Dec 2026 10:08:47 +0800
Message-Id: <20261214020849.550590-2-xuehaolin@uniontech.com>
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
X-QQ-XMAILINFO: NRqh+gkd4iF1Ef4FsU/R30+fXJQkL1/G4OFahSJkS/HFX9qvuVBkQpLD
	twM+B1YBLpReqQoSxYOIq/9sj1bgJyatvVt1a8YrkoN4afIp+4pAP1aTLae0XNnKczT3ESS
	vFAweFpBGnWOeZ9fBSTjopQGFxPetIJWIUYwBrp+u01A5/61907y63Y2HdeJGN2n/PfVg1H
	bRCwn5XvAQmezu102r5JqHgvjUXAVRrL98vuQ/uTcEodiaUVaiNPZfMtM8PTrs0erUGYRz5
	F9hJcezrh2LkLzzO22kyuZiKyu2R/c5ZFX60vfO0f0jeiaT2yAhJ2qMj8f6rQ3Qs89D+qIQ
	84KbWWf8HhG9wfghHwu4IPfeJPbVjvKuqVLk55TDrgcJXBiP2jTjEZdfoIuuRlYv8RWW+hw
	9YZ3+GIQVRljuYpRu9Xce1wxwueVvfyYc4BQFyzQcBkQ4SGBET/I5Wsn3JAmCxeIGEaMvzO
	0UxtaOosfscjEZn6YbBjeaj0hczPF7JREJU7shEaOStwMUUhsfvlurbmvgzNDLFcQ8t+NHz
	YOPrs/y5JIrmiANK+NNOKImhQpjQ1xERXIo6ojO58ha9w01j/urp3jvommRQjiI/S8/mzaX
	BfZ9CNW5a2hm9sEBSYQqUR9KlZ4VBhozIcnvZKCD7NhSTHY/1uRjNWs4Ze5QdTuimSOeZOs
	zYDH3bLExpbgDd+KiILq26mkM7kNukWTUKjKV3QiR7jvVEu2ve8VBiv90bCSznDRSOEoqdW
	Lj5YNHEfQNC+NF5zkAclJ7KqOr1BgHm3AgR/+ZqGXU1rQaHd+BkY1t5o8RH+sQUzUXoMGPx
	jBcUT66wvsfacEG1ItLdrTt79HWdMU+WN2PRyFKp41VfGSB+McjY54MuNeX67SW1laKg+2+
	WoKOFf3ZTv2jC0F4Okr7t6yX4qhAPCw5awKeofLKBx3YoCCXVvx9wLOdOm7bQGukFpIdu+h
	4+1c14ADY+VApb57CB3aTSvymnSiySCyfQS3OjE5HxTe32gI96Ityki4fMnGuFmE4UQGeC1
	zbhid+kUkPUKoNWhpdQ3I6abzGteuTgPXVYNCwaCQjdLiEJZBk
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

From: xuehaolin <xuehaolin@uniontech.com>

The dlm_validate_incoming_buffer() in midcomms.c only checks that
received messages are at least sizeof(struct dlm_header) (16 bytes).
It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
(48 bytes) minimum.

Commit 63e711b08160 ("fs: dlm: create midcomms nodes when configure")
restructured the midcomms receive path.  The DLM_MSG cases in both
dlm_midcomms_receive_buffer_3_1() and dlm_midcomms_receive_buffer_3_2()
retained their message size checks, but the DLM_RCOM cases lost the
sizeof(struct dlm_rcom) check, leaving only a stale "length already
checked" comment.

Without this check, short rcom messages reach dlm_receive_buffer() and
the recovery layer, where fields beyond the validated 16-byte header
are read.  In the lockspace not-ready path, dlm_send_ls_not_ready()
reads rc_id and rc_seq past the packet and echoes them back to the
peer.  In receive_rcom_lookup() / receive_rcom_names(), the payload
length calculation produces a negative value, which can trigger an
out-of-bounds read via jhash (CWE-125, remote DoS).

Restore the sizeof(struct dlm_rcom) length check in the DLM_RCOM case
of dlm_midcomms_receive_buffer_3_1() and add it to the DLM_RCOM case
of dlm_midcomms_receive_buffer_3_2(), replacing the stale comment.

Found by an internal automated security research pipeline (static
analysis scan with automated triage and audit).  The fix was drafted
within the same pipeline and is submitted after review by the human
signer.  Reproduction was confirmed on a test VM with a kernel module
demonstrating the out-of-bounds read.

Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")
Cc: stable@vger.kernel.org
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
 fs/dlm/midcomms.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/midcomms.c b/fs/dlm/midcomms.c
index 045431524494..bc52c43b0700 100644
--- a/fs/dlm/midcomms.c
+++ b/fs/dlm/midcomms.c
@@ -700,9 +700,13 @@ static void dlm_midcomms_receive_buffer_3_2(const union dlm_packet *p, int nodei
 		/* these rcom message we use to determine version.
 		 * they have their own retransmission handling and
 		 * are the first messages of dlm.
-		 *
-		 * length already checked.
 		 */
+		if (msglen < sizeof(struct dlm_rcom)) {
+			log_print("rcom msg too small: %u, will skip this message from node %d",
+				  msglen, nodeid);
+			goto out;
+		}
+
 		switch (p->rcom.rc_type) {
 		case cpu_to_le32(DLM_RCOM_NAMES):
 			fallthrough;
@@ -815,7 +819,12 @@ static void dlm_midcomms_receive_buffer_3_1(const union dlm_packet *p, int nodei
 
 	switch (p->header.h_cmd) {
 	case DLM_RCOM:
-		/* length already checked */
+		if (msglen < sizeof(struct dlm_rcom)) {
+			log_print("rcom msg too small: %u, will skip this message from node %d",
+				  msglen, nodeid);
+			return;
+		}
+
 		break;
 	case DLM_MSG:
 		if (msglen < sizeof(struct dlm_message)) {
-- 
2.43.0

