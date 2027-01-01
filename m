Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807928;
	b=1L1jWGOKtK7Mol0p7ooUAILew06FMiRyHw7wGHhkx1frsDmNdJlyjKX/S/pc8JnU+9N8
	 7CEuG4t4c840SgSI89/QV4LjzNhm3tWrLbboYppBK/neF1QgaMO5epzOl29l2fEVskNTY
	 nXkM+7I+bpzdQ7U0VqvhnhlLZdNVsFVFmzv/WZWHue7veNJGgV3xSCgJN34GJQNwDMOu4
	 53cwTCCPscW2JyNoKSAFwe+YxLIIpoK3M0txktA0wQWSAIHuJENPF4m4/qk2rdpNf9SyP
	 z1zh5Lnmo6dUgGFoDY7T8Wx8Hac5ag1p1U6eL57UWDzo/FAS752Xz1IbTuADVF1hGLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807928;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Qy2VhhLsy2RJ/eybnEqja9QTRAS3UWYBIeJbZXjrywI=;
	b=FXaZifMiLJA1/9wKZfIMB7QrbPz3BqGqwpC4kAQ4hJfKZnADSKukWEWFkrL/bxcT3XHi
	 5A1BEUQjhZ5YKOMlmLyucoIDLDeWWiuYbxanM1z1Qz6awCu6ezlH/hPrRS2hzA/Vr5Ouj
	 6sFGpnLyA49pwR4GCF3PkCvPNcwPZCMRkksZQ/Lc5d+GA20QRPEn351ZvjvqZuJ2cWLrh
	 NALFGw9B9+F0mp2s7wXNoisr5JnM5b8Lo6k/eP4+X48uAU84WN9DRk2apmivf70LWbirj
	 h22/Ff0ic9a067orP7dF/Rs+HEDAipdUQOFM8tuGAhoaVXCEypbuM6DI11uJeOdmzSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q6IGA2uo;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB61606A31F
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 12:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=Q6IGA2uo
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f381149;
	Fri, 1 Jan 2027 20:52:00 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: validate target nodeid membership in dlm_user_purge
Date: Fri,  1 Jan 2027 12:52:00 +0000
Message-Id: <20270101125200.903293-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d14e9fd803a2kunmd26638f8aec4b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGk8dVkwZHUwZGB5DGkJIH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MTlVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Q6IGA2uoIyjmD8CNYUEdH0qyEAycUQKSoZUqdlka8N8DRnn1Qx9lO7Aevr0eAsNqT0AoVSitaJP0OnvUAoh/wt/YB4+cvyqiE6WrudQZFvIY+15a83tTU8DDWdN+mQxgriDqi/2Qr89CxsDk4L5Y+ItGINHjIYllHr+g7vycblI=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=Qy2VhhLsy2RJ/eybnEqja9QTRAS3UWYBIeJbZXjrywI=;
	h=date:mime-version:subject:message-id:from;

When userspace issues a DLM_USER_PURGE command on a lockspace device
with a non-zero nodeid different from dlm_our_nodeid(), dlm_user_purge()
immediately calls send_purge() without holding dlm_lock_recovery(ls) or
checking whether nodeid is a valid member of the lockspace.

Passing an arbitrary unconfigured nodeid from userspace reaches
dlm_midcomms_get_mhandle(), where nodeid2node() returns NULL and hits
WARN_ON_ONCE(!node) (panicking under panic_on_warn=1). Sending the
remote purge outside dlm_lock_recovery(ls) also lacks synchronization
with concurrent lockspace member recovery.

Reject negative nodeids up front, hold dlm_lock_recovery(ls) across both
branches of dlm_user_purge(), and verify dlm_is_member(ls, nodeid)
before calling send_purge(), returning -EINVAL for non-member nodes.

Fixes: 8499137d4ef1 ("[DLM] add orphan purging code (1/2)")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help minimize the standalone C reproducer
and draft the fix/changelog; all changes were manually reviewed and
verified in QEMU/KVM by the author (reproducer available upon request):

  WARNING: fs/dlm/midcomms.c:1013 at dlm_midcomms_get_mhandle+0x4be/0x680
  Call Trace:
   <TASK>
   dlm_user_purge+0x5f5/0xc70
   device_write+0x138f/0x1f90
   vfs_write+0x2b1/0x1140
   ksys_write+0x121/0x240
   do_syscall_64+0x126/0x700
   </TASK>

 fs/dlm/lock.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
index c715e171bab7..a945f043e1a3 100644
--- a/fs/dlm/lock.c
+++ b/fs/dlm/lock.c
@@ -6270,16 +6270,22 @@ int dlm_user_purge(struct dlm_ls *ls, struct dlm_user_proc *proc,
 {
 	int error = 0;
 
+	if (nodeid < 0)
+		return -EINVAL;
+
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
 
-- 
2.34.1
