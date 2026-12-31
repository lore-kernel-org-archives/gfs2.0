Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743917;
	b=KzjPQFSr4CLrilU4GQTUEAhDZtkl6FE45PNlxPvwKwytqinx8ENW/UCXKmLkIOofbo1U
	 r5j2MrVIX99QBwyc0zS70v6HbfEgvpYXAsp0H0pfSt8Ra25uLmWfKrjJ4YFmJrK31qtgw
	 xN8szTT+W0b7+X+wfml983NZmw0iiTOZ26A/GqFYuryvv0Xvf9ca4PkBW3fZdNSKD/UKh
	 FyA6vrtEbniHGDPKMXMlt4bUretm8VBEoDuUPzyjb3yjIYtDATY/fnMQ81fAuo2ym+QVw
	 6Zf8yVmckSje1wGHv20FtbT2Nxja7Q/zY9jIvRnLkW2DCybzX07K02aaB5uM1PAcq3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743917;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vJPMNkb8PsCvsBNt89e479HUL9gAhkdEf+9VxCtPAI=;
	b=A/HM3ePrGdThmg/uMfVoywsYPZnT6tJ70WpszJz+UAIaq4LvPfD/3l9HojTq16TFA2ga
	 b9JFQfLR/Jiv3L+FlT/DrgrKfQc7z8c3zatBkLe3UbpsLAnfjaK8MgghBQj8+nrPY/oGa
	 Z+PMsixzv+W+hlnTjApW/citSS0HSN9133Fya+xN4iqGje6FElasT88xHK9dembjSkeh/
	 ILEgVv3wD8xhFlrtV2rMP2QUGZ6cgYCMZxQIsWGe6hskVmgzagF/zLZVpas4I2LyLjhZU
	 3/VM9Ov7L7gbibpf9Sdag26gdKfooyn4jUun8bF5CU2prewSimlwgBj7ZFJBNJkTntw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dntV2dY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23554606A31F;
	Thu, 31 Dec 2026 19:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dntV2dY7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798743916;
	b=3MSh9K+gHSfLkXGogxE3lpm9jYjPfk67Ln5YdtCKMnwDxI/N74YSURXfyoivplHwNs7n
	 gDaPQ7hQh4a3a3Nmigjc3DD9UyfaO8QPY8eI5MxRoQo8/Dkw/f3uy4J7+ZBhaVnx6pQGc
	 tt7zDJ+N1hVLGqgp+puKfii6tIuWGuwm+x8N9KnRG5Melu80KnCYz4KxC2knOlMaocDcR
	 jINoYeTA6PNdRv6CJp0d6ZkJOndayHMU1A02vNKodTP8QgFR5Rm8NVVexcFvBcSj6tkCQ
	 CdnWuU9EDHg8exUQ0iKMGh+MVoNS4zfjj4TwitQVGWqXiTyo6zT/TaGPdR6rpxbUmVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798743916;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/vJPMNkb8PsCvsBNt89e479HUL9gAhkdEf+9VxCtPAI=;
	b=cR0ylNa48mC63OZL68yfe6aW1SDpFQjEXzh80uj/nLobo86EYbBizl05ATr0E74E2XlL
	 kkJeiMScJcsuJQmeJ+toCdwAcBdfs/jq44rmhKnfokaj3BOzNar6JTmcAQrIpo6fvG7Hr
	 iEuVuE0B/jhv988lhb4CJXWqDMFhNBKoROVIgCjhdYjcjBI5p92gBzAP0pbXgNdcswbO0
	 UGFkhLpgpcuWhJs2TTWKY9s60IZbuVMgENAlx6+XNQtVnPEQXck5stRriYvr5fRYB74EC
	 adlEVU+ilHWQun5y9CZhWy/ftDyOisyFwCox5PfXb/AGuxaXU2HkplGs/sMWwMYDnbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 683ED1F000C4;
	Thu, 31 Dec 2026 19:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743916;
	bh=/vJPMNkb8PsCvsBNt89e479HUL9gAhkdEf+9VxCtPAI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dntV2dY7ACzd6belhS7OsHFMG3A8CKltG2g/0kTAJTUQMKFw0At+AM3AqGspPEk0k
	 8XHwIAZO/zT0Q37q2EdFb/tKkZky6YSEEpdfjLl1V6f0p1h5oS28UoOUnUk+brdRRH
	 UEx9UgCDeOzWCXLnG6nH37FrCm2+3XoQ97zXqSwWnhb2aTMQQvL9+lVCe0/L78UDqp
	 yV4i93mCUr9IN/ZhApuTSxSUzy/m70JHdoSfY4AD6fFtcRWuDFiNtm0xc8jpSj5RHf
	 i/LEkimfUbxtbOL5nOYuCHjMMxS1Qab3phii0tmPdLGRF/Lkp4RBxJmZKnMRgdXoZw
	 CZK7uPhTKigEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDCB054E52;
	Thu, 31 Dec 2026 19:05:15 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 31 Dec 2026 19:05:11 +0000
Subject: [PATCH] dlm: validate lock status in recovery messages
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-dlm-rcom-status-v1-1-84b4f433963a@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQ6DMAxA0asgr2uJpAyCq6AuTDBgxKQ4VJUQd
 ydtl2/x/wnKXlihTk7w/BaVbY0wjwTcSOvAKF002NQWxj4NdvOC3m0LaqBwKDqinLOKWi5ziNX
 uuZfP79i8/tajndiF7wau6waOWwpHcwAAAA==
X-Change-ID: 20261231-dlm-rcom-status-caa5e49abe75
To: Alexander Aring <aahringo@redhat.com>, 
 David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798743915; l=2192;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=AKuyMJQc11DopDVeNmkgweh/pVzrNDHKG8ML8O97Kxo=;
 b=91vKdV9KIG5c1g2g0gPweCECrdeU08dCEnxWXTjhioX7p7oFFAZVfzFdagci5pHsto1V9a2G9
 JFJ7n/OGTZMBAN74MiRrTZtC/Mn7EjMeHXs79PzIuA+OgvvLrBhTnW8
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

dlm_recover_master_copy() passes rl_status from a received recovery
message to add_lkb() without checking it. add_lkb() handles only the
waiting, granted and convert states. Any other value reaches
DLM_ASSERT(0), which calls panic().

Commit 7bf1aca6d626 ("dlm: validate lock modes in recovery messages")
added checks for the lock modes in the same message. Check the status in
the same place and return -EINVAL if it is not one of the three states.

The bug was found, and the fix and this text were written, with AI
assistance (Claude). The fix was tested in a VM.

Fixes: e7fd41792fc0 ("[DLM] The core of the DLM for GFS2/CLVM")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested in a VM on mainline f69035c81d74 with a mounted GFS2. A message
with an invalid status panics the unpatched kernel. With the patch it is
refused with -EINVAL and the node keeps running. A message with a valid
status works as before. Not tested with a real corosync and dlm_controld
cluster.

"dlm: fix out-of-bounds read triggered by short rcom messages" v4 [1]
checks the length of these messages, not the status. The two do not
overlap.

[1] https://lore.kernel.org/r/20261214020849.550590-1-xuehaolin@uniontech.com
---
 fs/dlm/lock.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index 934afc93464f..02c87becc4e0 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -5560,6 +5560,12 @@ static int receive_rcom_lock_args(struct dlm_ls *ls, struct dlm_lkb *lkb,
 	    rl->rl_grmode < DLM_LOCK_IV || rl->rl_grmode > DLM_LOCK_EX)
 		return -EINVAL;
 
+	/* add_lkb() panics on a status that has no queue */
+	if (rl->rl_status != DLM_LKSTS_WAITING &&
+	    rl->rl_status != DLM_LKSTS_GRANTED &&
+	    rl->rl_status != DLM_LKSTS_CONVERT)
+		return -EINVAL;
+
 	lkb->lkb_nodeid = le32_to_cpu(rc->rc_header.h_nodeid);
 	lkb->lkb_ownpid = le32_to_cpu(rl->rl_ownpid);
 	lkb->lkb_remid = le32_to_cpu(rl->rl_lkid);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-dlm-rcom-status-caa5e49abe75

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


