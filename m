Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395794;
	b=mI/cQ0G8CiH/DIMAOGFYD/Yri43WifOL3YFCwC4fASAv008WvTwlnwdCwkfR9c0xssSO
	 LPqNMeAX9EUGTL7lI0ysL/AoQ8CfulpdXwarA81qWAAOGxtFh75sNM6HSQHxcr+cFZYPp
	 USjkqAAyYKaQiEOoRqe9CmndXyEmlhY8byrTGSr+IdNXtl5uTqjgiEUfHByvPpi+d80t3
	 rg+NPwjQN8zYMkXhWmscicDfeU9F4AyXmof+WuH4MjdGEuSBXiRUe2y8hUQCzXVTXQQq7
	 RC9q6YMUyv/SUehRSWe9LOq2RsMApNdZIEj7W7G2OS+lZL/DEh7Mc0MH/aAYkpanSPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JDcRE5Y0raLpqlAte4+42ySHylquU79XdIZU2Xm3XTA=;
	b=Y42Y4nIeBeYca6GX8YckU+fDn6VluNKytE/poBLaOQlGjTW7E9F7uB3gp7n/MqD+GL7O
	 8Y9x10+hd41O+HGl+uztSNFBN+oIvQUYBz7ZNS5sPUkf4ogmIqDjbDXhDRQp6LZGW6vMt
	 ErKRjjI5jyB1N/AdxGkFuimrr0d2TvjedDpNuNwMNGnXTSyn7cTuyjV04ynpJVqTysGLb
	 k5rftruODKxf4WdyR9rBHZRhWQW6z04NKXNoPy6dbaNYId1c1f9e4FcfCMj+0ZP2W9uxE
	 K8wTcqV3sZEoQSE5SjTdCh6AuObWwU+/elwQbgDSYjQeYPMwgxO+/L/EuMbddjxGgKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lm4Vzv9b;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15895606A331
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 04:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15895606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lm4Vzv9b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=JD
	cRE5Y0raLpqlAte4+42ySHylquU79XdIZU2Xm3XTA=; b=lm4Vzv9bB8+vJgh2/e
	UHZ6K7Bh6+HV5Fp7jJMMI89B1RBqF1BW+XwrVec/6r/j7K1CKYGk+YVHc9nSauU1
	lpDjMmtrpA5y8tZCwZQWFvzy9kZw5HMyTxuSRGovPNAY0nJgPp/c+VPNx+CWZIWb
	Au34tml0yNYk9E0mbCIu4Xt6U=
Received: from DESKTOP-8BCJEBG (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDn70VLFSJrs1_3MA--.39181S2;
	Wed, 16 Dec 2026 12:36:28 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire()
Date: Wed, 16 Dec 2026 12:36:29 +0800
Message-ID: <20261216043629.1484-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.55.0.windows.2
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
X-CM-TRANSID:PigvCgDn70VLFSJrs1_3MA--.39181S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4Uuw45uFy5JFWxJw1kKrg_yoW8AF1rp3
	WfKFsrtFWDGry0v3yvv3ySvFsYga15CF1UtrZYkwnrZFs8JrySkry3tF9rJan0y393uFW8
	Za1ayrZ3JrZ0qw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jsNVkUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0Qy7qWsiFUwAuAAA3n

From: Yi Lu <amatri@whu.edu.cn>

fast_to_acquire() is an unlocked first-pass heuristic in
gfs2_inplace_reserve() that checks whether a resource group glock is
cached and uncontended before acquiring it via gfs2_glock_nq_init().

While list_empty(&gl->gl_holders) and test_bit() already use marked
accesses, gl->gl_state is a 2-bit bitfield protected by
gl->gl_lockref.lock and cannot be wrapped in READ_ONCE(). Reading it
without gl_lockref.lock while another CPU updates the glock state word
triggers a KCSAN data-race report.

Wrap the unlocked gl->gl_state check in data_race(), as an occasional
stale heuristic read only causes the first pass to skip or try the
resource group before gfs2_glock_nq_init() serializes properly.

Fixes: 0e27c18c30f6 ("GFS2: Set of distributed preferences for rgrps")
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 fs/gfs2/rgrp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
index 3ac751e..a9db0de 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -2023,7 +2023,9 @@ static inline int fast_to_acquire(struct gfs2_rgrpd *rgd)
 {
 	struct gfs2_glock *gl = rgd->rd_gl;
 
-	if (gl->gl_state != LM_ST_UNLOCKED && list_empty(&gl->gl_holders) &&
+	/* Lockless heuristic; gfs2_glock_nq_init() serializes acquisition. */
+	if (data_race(gl->gl_state != LM_ST_UNLOCKED) &&
+	    list_empty(&gl->gl_holders) &&
 	    !test_bit(GLF_DEMOTE_IN_PROGRESS, &gl->gl_flags) &&
 	    !test_bit(GLF_DEMOTE, &gl->gl_flags))
 		return 1;
-- 
2.55.0.windows.2

