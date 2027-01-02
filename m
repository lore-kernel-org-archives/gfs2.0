Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893784;
	b=gZH93qY2Ex9jp6D5ImX9Do63JCCGOXH4DvOFw80apLsKZHiHiwu+rRCvJ7dErxTSgoNj
	 by0oI/doSZWx4I2/sN6QtX/MRhP0r6TDK6OxF4606C9ytyZffJoklvV/UJaAJ+G+aHUdJ
	 WMquH0u2pNHBTzgquLaCeu5GLoJPqCFKHyM5ez6LdkziiJXyxoxJLPCs+KpDcPQpa0cFt
	 7T6a+qekfmU8RrYzW6lmkfhafikE06Af3Fe7Ktu3NLY4VqMGUpKH5txbMJwL13edLhvDn
	 nABeGdV78y3BV3XPon1MLR7igOAb8MecoHSLO2jcp0S7LevnD+zUETgRONpFrz9sSXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893784;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=HAckC6e8slNaazXGl0s/OBlFU6LZw1t7qNb+sDQzvLg=;
	b=GGoYwiW2+nmhDjBO6YEMOStqeZUMDP+PuGBUnmmM9ztOVxkahPig1qDTxUuvBahCjB4/
	 wiYxk6+4EC3tnme36IJVWxIoEpneEQVvJSs9CBhOeRhiHlYVLoz0+FkZeqIU1qdKUD3JA
	 PZi3ReGHRYqw15UYAAF49R9aXua4yxIPve4FcKOCp5HzrQp/wcLG3NtjvgRyhyvgh9xWg
	 tGfbRxSrwfgeofszNmHlIJxyL1zElnUDV8397etkwbJg0YEcgfNWm3QkobMgQi9ms5rhU
	 T6x8wTRM4kJ4toH6d91lliBs8f82X2GuQpDks2KPXOAXjc4ngSwBxFbWWJRO+Dtw7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b="Z/tUYJ5K";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3AE606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 12:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3AE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Z/tUYJ5K
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 730114a4c;
	Sat, 2 Jan 2027 20:42:59 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH v2] dlm: validate target nodeid membership in dlm_user_purge
Date: Sat,  2 Jan 2027 12:42:59 +0000
Message-Id: <20270102124259.1392968-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d66cbb1803a2kunmf4d35d86e389b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUpNVh0eTxkYH09MSRpMHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Z/tUYJ5K8+yI+apT8vXwZGriyaE7prk2nttJQ6zU6qloSef7llC5klEbvDow4g1Oc8gw//FnVuYXsTHeVDSiDhw2J5jM/V05W3nxNE+8Tcz1Mi+SQQT3UiWGzDvwlNpQohPnZetoJ5f04kCkcYiVe+3M/qm1es0+hnmPMTxOed0=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=HAckC6e8slNaazXGl0s/OBlFU6LZw1t7qNb+sDQzvLg=;
	h=date:mime-version:subject:message-id:from;

When userspace issues a DLM_USER_PURGE command on a lockspace device
with a non-zero nodeid different from dlm_our_nodeid(), dlm_user_purge()
immediately calls send_purge() without holding dlm_lock_recovery(ls) or
checking whether nodeid is a valid member of the lockspace.

Passing an arbitrary unconfigured nodeid from userspace reaches
dlm_midcomms_get_mhandle(), where nodeid2node() returns NULL and hits
WARN_ON_ONCE(!node) (panicking under panic_on_warn=1). Sending the
remote purge outside dlm_lock_recovery(ls) also lacks synchronization
with concurrent lockspace member recovery and teardown.

Hold dlm_lock_recovery(ls) across both branches of dlm_user_purge() and
verify dlm_is_member(ls, nodeid) before calling send_purge(), returning
-EINVAL for non-member nodes. Also hold ls->ls_in_recovery for write in
release_lockspace() after stopping dlm_recoverd while clearing
ls->ls_nodes and shutting down midcomms, so an open lockspace file
descriptor running dlm_user_purge() cannot race with member teardown
before remove_lockspace() drains ls->ls_count.

Fixes: 8499137d4ef1 ("[DLM] add orphan purging code (1/2)")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Changes in v2:
- Drop the signed `nodeid < 0` check so valid unsigned 32-bit nodeids
  >= 0x80000000 parsed via configfs kstrtouint() are not rejected;
  dlm_is_member() already rejects unconfigured nodeids of any sign.
- Hold down_write(&ls->ls_in_recovery) around dlm_clear_members() and
  dlm_midcomms_shutdown() in release_lockspace() after dlm_recoverd_stop()
  so concurrent dlm_user_purge() on an open fd cannot race with member
  list or midcomms teardown.
- Link to v1: https://lore.kernel.org/r/20270101125200.903293-1-ptilopsis@cuc.edu.cn

Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM by the author (reproducer available upon request).

 fs/dlm/lock.c      | 9 ++++++---
 fs/dlm/lockspace.c | 2 ++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..dddefc2a4dcf 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -6270,16 +6270,19 @@ int dlm_user_purge(struct dlm_ls *ls, struct dlm_user_proc *proc,
 {
 	int error = 0;
 
+	dlm_lock_recovery(ls);
 	if (nodeid && (nodeid != dlm_our_nodeid())) {
-		error = send_purge(ls, nodeid, pid);
+		if (!dlm_is_member(ls, nodeid))
+			error = -EINVAL;
+		else
+			error = send_purge(ls, nodeid, pid);
 	} else {
-		dlm_lock_recovery(ls);
 		if (pid == current->pid)
 			purge_proc_locks(ls, proc);
 		else
 			do_purge(ls, nodeid, pid);
-		dlm_unlock_recovery(ls);
 	}
+	dlm_unlock_recovery(ls);
 	return error;
 }
 
diff --git a/fs/dlm/lockspace.c b/fs/dlm/lockspace.c
index a9c98b4f378f..71c5a204d3f3 100644
--- a/fs/dlm/lockspace.c
+++ b/fs/dlm/lockspace.c
@@ -742,6 +742,7 @@ static int release_lockspace(struct dlm_ls *ls, unsigned int release_option)
 
 	dlm_recoverd_stop(ls);
 
+	down_write(&ls->ls_in_recovery);
 	/* clear the LSFL_RUNNING flag to fast up
 	 * time_shutdown_sync(), we don't care anymore
 	 */
@@ -752,6 +753,7 @@ static int release_lockspace(struct dlm_ls *ls, unsigned int release_option)
 		dlm_clear_members(ls);
 		dlm_midcomms_shutdown();
 	}
+	up_write(&ls->ls_in_recovery);
 
 	dlm_callback_stop(ls);
 
-- 
2.34.1

