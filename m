Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893705;
	b=RMD5q/1hCUF9tBkYinkm/Sle6bj8GVvb7Qg6G4DwmVi7/TVbLq3ZG37l+eH140bqN9mA
	 JgYiA9qNWAELhDLNjv1KnINwcrfNH8ReItx5cAh/8tBcTSpIxEW3g7/NHLfi1H9al4EEH
	 GaAEiJ/UOL7KcTH6PfqiUMCxfdgzRX1SLEDf3g+6Tvhtc4ALMD2mDBFh7mhJMOl2uFrgm
	 8UKC3Nertnw+i/lIqDD/uUZju92zSX+2ndwo6UZmOI3ZvnX3RergZiGdHjoBiw3YLY7Xd
	 gaGsdOE5zCCBvEEcR6jOgut+gRw5rsDlL0dyVAuXyOix2LoWv6T3O7kayLtzHEI45uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893705;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=i831TeGxcb1k4JdV0rFE+8vekDmwCkg2Wdt9+XJwj5s=;
	b=Jy/KEO4WF5nc0Sl1YkrSRBYTv9GuSHZFyPAgads/1Hz1r6rvs2EXKNImWPbviShYYcjQ
	 +zp1sMPifI2N7f1SEDbXQok4AKzj7M6qI8q8BjVRV1WVOV5nt9is0qvCAJkIE2kxzmTKr
	 H0CBcisdUbtSYfQawmfLekpsjsg6WtrjzTHhtp8F3FO1StK9eYy85ql4Xr4fu1ji4f3pZ
	 +6w5aTa0BUsotYmtr1hHo1KOqo8z2c6kNnib/IhrVV6Se1VYJZxrFQWmEr3fQguyqX+sz
	 +VsuJlJfe9JroyjKiF+nKdVaoV2QgAkwi/uwfmb7uWKYvQX1osK3sZrqXzQ0VcJYd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b="EVMl4/Wk";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2C6606A68D
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 12:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2C6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=EVMl4/Wk
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 730112630;
	Sat, 2 Jan 2027 20:41:32 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] dlm: validate 64-bit request size in compat device_write()
Date: Sat,  2 Jan 2027 12:41:32 +0000
Message-Id: <20270102124132.1392248-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d66b660403a2kunm7b31040ce37ea
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTktOVh9LHR9LS04ZGU1LHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktISk
	5MTlVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=EVMl4/Wk2sEqHMHDkK8N0sDD6ZFpRJNh7gC2YZD5QZgOJP2BVbceH9id/eDTK4mH4S5QlLAInOcbPgLNKwGHRSIzz0D63g2vQNpo7mDMD/7wB6t5j9yGgagAe4OTV1Zrqf+RZqXupICaz9yiMErR4tjJEiO5kdynFFpfNRbKpuA=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=i831TeGxcb1k4JdV0rFE+8vekDmwCkg2Wdt9+XJwj5s=;
	h=date:mime-version:subject:message-id:from;

On 64-bit kernels with CONFIG_COMPAT enabled, device_write() initially
only checks count < sizeof(struct dlm_write_request32) (104 bytes)
before calling memdup_user_nul(buf, count) because kbuf->is64bit is not
yet known.

After copying kbuf from userspace, when kbuf->is64bit is non-zero,
device_write() takes the else branch without verifying that count is at
least sizeof(struct dlm_write_request) (120 bytes). A write of 104 to
119 bytes with is64bit != 0 therefore passes a short kmalloc-128 buffer
as a full 64-bit struct dlm_write_request.

Conversion requests (DLM_LKF_CONVERT) and unlock requests
(DLM_USER_UNLOCK) bypass the namelen > name_payload check added by
commit 953753f8ae9b ("dlm: validate userspace lock resource name
length") and read kbuf->i.lock.lvb (offset 88..120) past the end of
kbuf, triggering a KASAN slab-out-of-bounds read of up to 15 bytes in
dlm_user_convert() or dlm_user_unlock().

Reject requests with kbuf->is64bit != 0 and count < sizeof(*kbuf) with
-EINVAL, matching the !CONFIG_COMPAT entry check while preserving valid
32-bit compat requests.

Fixes: 597d0cae0f99 ("[DLM] dlm: user locks")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Discovered with a customized syzkaller instance on mainline 72b3a0e6557f.
An LLM assistant was used to help draft the fix/changelog; all changes
were manually reviewed and verified in QEMU/KVM by the author
(reproducer available upon request):

  BUG: KASAN: slab-out-of-bounds in dlm_user_convert+0x1fa/0x670 fs/dlm/lock.c:5838
  Read of size 32 at addr ff1100002670c558 by task syz.1.69/1009
  Call Trace:
   <TASK>
   __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
   dlm_user_convert+0x1fa/0x670 fs/dlm/lock.c:5838
   device_user_lock fs/dlm/user.c:278 [inline]
   device_write+0x17db/0x1f90 fs/dlm/user.c:591
   </TASK>
  Allocated by task 1009:
   memdup_user_nul+0x2b/0x110 mm/util.c:303
   device_write+0xc0/0x1f90 fs/dlm/user.c:524
  The buggy address is located 88 bytes inside of
   allocated 107-byte region [ff1100002670c500, ff1100002670c56b)

 fs/dlm/user.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/dlm/user.c b/fs/dlm/user.c
index 0b0a7e1bd109..d7a1541e3979 100644
--- a/fs/dlm/user.c
+++ b/fs/dlm/user.c
@@ -564,6 +564,10 @@ static ssize_t device_write(struct file *file, const char __user *buf,
 		compat_input(kbuf, k32buf, namelen);
 		kfree(k32buf);
 	} else {
+		if (count < sizeof(*kbuf)) {
+			error = -EINVAL;
+			goto out_free;
+		}
 		if (count > sizeof(*kbuf))
 			name_payload = count - sizeof(*kbuf);
 	}
-- 
2.34.1

