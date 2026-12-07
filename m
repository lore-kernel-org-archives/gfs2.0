Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609362;
	b=tveFZJ5Psle7VRfggP/O9pz2lRo5w+9L5jYSCqjC+J8F7LgK6cjtWjCQ3wEpJ54HIlit
	 hFY4arrabvQ1A7GE+0KF6IeAPNlC0V7DrKzwoseMei592PaCtmU65WBGae0Djs3yYjTtL
	 /w3g4aLJaaq7SsPxK5WEwK2uq3hJ6BAleFzi2RgJOovdhf7pHb4l1PX+qyhw4wuY1HtCz
	 mhiagiPeqRLTKcyZxItfRyb+Yh7PgGJBkqSuBmRYRSVXJsv+szXk6vwhQ+YpEj7WKUq9P
	 mEBsGXNO/SUNEaX/xTemdAZY1TvAnAwT5vUDGw5G6DczCqjlw83ldPjJRJXqrpseRZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609362;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=925EvjJ1Xin6SHZ0KfsviRDWtLVOeDAZDRVcCI1xrP0=;
	b=3d0ApovZiYXaSYYOF6PE2u88FOjx+9yPUqjBxf2iqPZq5AhCwaIzGVDxW7eH0pIbKbLT
	 5K+cv5gfdqrqGD/CgnKxAsZbLd3UM4WxX3a0iSXSFIE5Fe5g0gxrcUMkqES9rGiz9ggoz
	 lMUqJHXGMbp1Y80SsetE0zhTZ7bfgPR9hh+31VniK+PCzfVDtsYxck30a9XVOr8dUIfBL
	 /aPxeP8SY6bZHxeCevQL87BX8+oUENzDZeLS7oFEEY9phLJGZ1/EjbIpxzK/UGor3bSmx
	 k/O3JF+N2ijPcuRGEnXqxuH/Ru7rFi2MnRc/g1HUsNHYtARMDDh96g4zVizOmILgnrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HnS6Rpkd;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647E1606A681
	for <gfs2@lists.linux.dev>; Mon,  7 Dec 2026 02:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647E1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=HnS6Rpkd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796609166;
	bh=925EvjJ1Xin6SHZ0KfsviRDWtLVOeDAZDRVcCI1xrP0=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=HnS6Rpkd1P1+8jCMV/J3fBvFrB8s7EoKsrbu6uZS4yHMc0hNkOpCOORMWeprN4m4h
	 UR5mW3KSeHBM0Oq3pGD3JPxzz5KSLCKUol2igPMlTW7oIfTdTqDCqbUtQHdDsWC760
	 gtY1QbJvqpGEJVs0nvVvpyZJpH6EtJGrPePHbYZw=
X-QQ-mid: esmtpsz18t1796609054t2a453f7f
X-QQ-Originating-IP: cFrFs3GbkD4fP/fHOk6BhuJ82tD5vnjxxgT8PmDzkF0=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 10:04:11 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4420668697731237456
EX-QQ-RecipientCnt: 6
From: xuehaolin@uniontech.com
To: aahringo@redhat.com,
	teigland@redhat.com
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	xuehaolin <xuehaolin@uniontech.com>
Subject: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Mon,  7 Dec 2026 10:04:09 +0800
Message-Id: <20261207020409.1423117-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MIGBBOK2RQC48W3b349eeHhY7SiOY9hxdVs8gZUXhvo9guBWZyStwpbC
	ZxsOMYZn4z3ggrNaqW90q5NWILLJBz0rhqmH85JvmUQNRfrZTLiGu4WU//VCb0Lm3Tvo9nZ
	HkULcAijGcU5sNNBDksMpTJjXYAIUIZPxUPTrpyiJ7AULjI/dO8aYQGv3xzJzBFI+2GmTsP
	hKjwjU71fBpn8jP5hM3dPApmQ3s3QDckGcxHTPuxc/UYnDQU1zQEhSwPgNtesTR7ZM3x2vC
	h2AuEXGdJg3yAZcvPc50Su1LsXQYPbo16BBmIGrSeeaiMHnfACdvkZwDWESTl2b27nYHgnc
	YFV+VZE6N/LPR54F3xZYsWiaYS86JwwBJc6uo/1VntnioMCQAhCQSLxsQMvxNOHMoFKkUSi
	nXq1ee20lgXHoWhd6ivhWUHyUrnsdFs6R7We2H5QQI4Yg6kzN1DgsppFKlGkF6ObkO/rkp/
	f+sD86hM+n5t07JaIIV5i6Y1Fa/Yl5CO3hSgMDO/q/7VUfYJOa6E0JgfkdPWfwTqtUesjn3
	jGYOY3uNEKcG/Q6Sds8JdLUWC476dtW4fhMY6vS15aL3PBeJds2XfXTT810EMuC6XqYIge1
	zhWx4un+ltLgZKMwiBd8uArojkif4FMmmjpNB+gsvtqOJyiFvCEATUV0pi399/tyZwr0xex
	bpmSjWjOmNtBca/3vmkug6NhvcJNn7EDOShwk87XkekCC/19gpprftqcIs980bLBS6dFGqn
	xGxhDGnHbIbZq3jEfMTr90b3CQVlKJYbfddJn4bDVkIqNx4TN32FsKfCpAQRgOEM/DQ7Oqu
	4aN4Y+akxfbC1O9MZ1hXENMpyyP+BVM8mJNKvKh0cx8FTggFWVKSAUlHSTkxhVe8iSX80Ui
	QturGezpRBoR1CgSfZ1kBJWEArXIAjb1HkpAQ4fYKmaLNruZYvAHtRplQ3g40s72iKRvMbx
	N+HrXkfiigL/rxFg5xROfA1ugvv5tQo0hMQS24cw5I6LPfLrQMm8zowTMdKQbPy/fZDqJ6U
	JjIknm+krqRASsE0xKtzILRFaVY7BjBlqn+qeIGA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

From: xuehaolin <xuehaolin@uniontech.com>

The dlm_validate_incoming_buffer() in midcomms.c only checks that
received messages are at least sizeof(struct dlm_header) (16 bytes).
It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
(48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKUP
or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
length calculation in receive_rcom_lookup() / receive_rcom_names():

  len = le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom);

to produce a negative value (16 - 48 = -32).  In the LOOKUP path, the
negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
evaluates to false, allowing the negative length to reach
jhash(name, len, 0); promoted to unsigned for jhash it becomes
approximately 4 GB, triggering an out-of-bounds read and kernel
oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
check misroutes it — a logic bug rather than an out-of-bounds access.

Fix this by restoring the sizeof(struct dlm_rcom) length check in
dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
DLM_MSG case validates its message size, but the DLM_RCOM cases lost
this check when the midcomms receive path was restructured, leaving
only a stale "length already checked" comment.  Without it, short rcom
messages reach dlm_receive_buffer() and the recovery layer, where
fields beyond the validated header are read and, in the lockspace
not-ready path, echoed back to the peer.  Additionally, guard the
entry of dlm_receive_rcom() with the same check as defense-in-depth
covering all rcom entry paths, using a rejection log that references
only the validated header fields, and harden _dlm_master_lookup() in
lock.c by adding a "len < 0" guard to the existing bounds check, in
case other call paths bypass the rcom dispatch validation.

Found by an internal automated security research pipeline (static
analysis scan with automated triage and audit).  The fix was drafted
within the same pipeline and is submitted after review by the human
signer.  Reproduction was confirmed on a test VM with a kernel module
demonstrating the out-of-bounds read.

Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
Resent to gfs2@lists.linux.dev (previous submissions were not delivered
due to not being subscribed).

 fs/dlm/lock.c     |  2 +-
 fs/dlm/midcomms.c | 15 ++++++++++++---
 fs/dlm/rcom.c     |  6 ++++++
 3 files changed, 19 insertions(+), 4 deletions(-)

Changes in v3:
 - also restore the sizeof(struct dlm_rcom) check in the DLM_RCOM case
   of dlm_midcomms_receive_buffer_3_2(): 63e711b08160 dropped the check
   for both protocol versions, and a short 3.2 rcom message reaches the
   same stale-commented rc_type read; it can also reach the lockspace
   not-ready path in dlm_send_ls_not_ready(), which reads rc_id/rc_seq
   past the packet and echoes them back to the peer
 - drop the stale "length already checked" comment it replaced

Changes in v2:
 - restore the sizeof(struct dlm_rcom) length check in
   dlm_midcomms_receive_buffer_3_1(); the DLM_MSG case kept its check
   when the midcomms receive path was restructured, the DLM_RCOM case
   lost it, leaving a stale "length already checked" comment
 - stop dereferencing rc->rc_type in the short-message rejection path
   of dlm_receive_rcom(); the guard now logs the validated h_length
   only, since rc_type sits beyond the 16 bytes that
   dlm_validate_incoming_buffer() guarantees
 - point Fixes at 63e711b08160, the commit that dropped the midcomms
   length check, instead of the original DLM import

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..56ec68e28f93 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -1270,7 +1270,7 @@ static int _dlm_master_lookup(struct dlm_ls *ls, int from_nodeid, const char *na
 	int our_nodeid = dlm_our_nodeid();
 	int dir_nodeid, error;
 
-	if (len > DLM_RESNAME_MAXLEN)
+	if (len < 0 || len > DLM_RESNAME_MAXLEN)
 		return -EINVAL;
 
 	if (from_nodeid == our_nodeid) {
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
diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a6303a..fe23b92a3faf 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -586,6 +586,12 @@ void dlm_receive_rcom(struct dlm_ls *ls, const struct dlm_rcom *rc, int nodeid)
 	uint32_t status;
 	uint64_t seq;
 
+	if (le16_to_cpu(rc->rc_header.h_length) < sizeof(struct dlm_rcom)) {
+		log_error(ls, "rcom message from %d is too short (%u bytes)",
+			  nodeid, le16_to_cpu(rc->rc_header.h_length));
+		return;
+	}
+
 	switch (rc->rc_type) {
 	case cpu_to_le32(DLM_RCOM_STATUS_REPLY):
 		reply = 1;
-- 
2.43.0

