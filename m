Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893830;
	b=M9aTIHpk5xD7VigJsKXKePkpyb/9+puHhgc7mFUXAJenZfZxMxQooqU5CCcI7JXaaQmJ
	 FzvbZjiQXwOwszaORTYSr3rKQHrb/lIt02qLougGDy4uetSUhPL/ouGhqNk45oBnKpVRL
	 He66yGjKlROC1KIkHd81KZB6tWvYlsuWWVbQ/2c/mmTQb3qagXSE3qBK6HcX/7B5GdKf6
	 blT3UrsZfaAwzFyul9RNr1LbvcValCMdTXECs8TOHz7hGrkImIRINiNwKgNTgsocCCiy0
	 e26f4PCnCxLaJop+lr3qCKjqYn2w8XSu3YNIj8EBABcd84Cc5JHDja0rpb7PSXhHkzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893830;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fq6nMMH3DwjTcXTa/xfz2IFJcc+ktlGL3mSygdbAs8M=;
	b=rywG1YVFhA/T+tnpktxyZ5Yyh0n3LcECQcNW/ZIK7WbyhzRK3NNN8JhQsn7ASjCPXCkn
	 wjBAkjeihtVrlqyeHbjwtlh7So2PoksNMpkVzsV3a86rS40fm3wvQ2RF8vfBRpVNMBWbX
	 YIwoF+/PEIRsVb17m/Gg/iQ1sehAYTuRCx6L1wpJuRkYMvgjZgyjl1n+b5b9YQJbmeQwi
	 b+jcp0oXrcnDXWdzYXGtPXk+fA4vIO24C7R47KXfJDQcYwkqqQcsbsy/C9Tlc1AlSKZMQ
	 sRjgn21Ni5fL8V7TNw7svy2hmYyfjRe1m3faJeneYW7qODKXEpeNo8kDR8TGeClwceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=AR0HU6Dd;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB23606A685
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB23606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=AR0HU6Dd
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 730112441;
	Sat, 2 Jan 2027 20:43:45 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH v2] dlm: replace WARN_ON_ONCE with ratelimited error log in dlm_get_cb
Date: Sat,  2 Jan 2027 12:43:44 +0000
Message-Id: <20270102124345.1393578-1-ptilopsis@cuc.edu.cn>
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
X-HM-Tid: 0aa2d66d6d6203a2kunm145b0eafe390b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGhhMVkJPHxhCTkoYQhlNSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=AR0HU6DdyGitMkZj5xAW/eTebejq1X6YQxt/8s7Ai+reM1N3wZNCOJI11UYzUnKg046ExFw7X9XdK3w9Mn+RWvlSmmAUco1h2gac50zOTWc9paAuvXojFt2L+UAb8/09zvswMDgjskj6OitgKQtmEXd7pdGnGhU8KzHh3/FcWF0=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=fq6nMMH3DwjTcXTa/xfz2IFJcc+ktlGL3mSygdbAs8M=;
	h=date:mime-version:subject:message-id:from;

dlm_get_cb() allocates a dlm_callback object via dlm_allocate_cb(),
which calls kmem_cache_alloc(cb_cache, GFP_ATOMIC) because callers hold
spinlocks (such as proc->asts_spin or ls->ls_cb_lock).

Under transient atomic memory pressure or failslab fault injection,
kmem_cache_alloc(..., GFP_ATOMIC) can legitimately return NULL, and
triggering WARN_ON_ONCE(!*cb) on an allocation failure violates kernel
conventions and panics systems running with panic_on_warn=1. At the same
time, dlm_add_cb() and dlm_user_add_ast() return void and drop the
callback when dlm_get_cb() fails, so failing completely silently would
hide a lost AST/BAST diagnostic if a waiter later stalls.

Replace WARN_ON_ONCE(!*cb) in dlm_get_cb() with log_print_ratelimited()
before returning -ENOMEM.

Fixes: 61bed0baa4db ("fs: dlm: use a non-static queue for callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Changes in v2:
- Emit a ratelimited KERN_ERR message via log_print_ratelimited() instead
  of silently dropping failed AST/BAST callback allocations, since
  dlm_add_cb() and dlm_user_add_ast() cannot recover from -ENOMEM.
- Clarify the commit message regarding caller handling and GFP_ATOMIC
  allocators in fs/dlm, and cite 61bed0baa4db in Fixes.
- Link to v1: https://lore.kernel.org/r/20270101130116.904206-1-ptilopsis@cuc.edu.cn

Discovered with a customized syzkaller instance (failslab) on mainline
72b3a0e6557f. An LLM assistant was used to help minimize the standalone
C reproducer and draft the fix/changelog; all changes were manually
reviewed and verified in QEMU/KVM by the author (reproducer available
upon request).

 fs/dlm/ast.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/dlm/ast.c b/fs/dlm/ast.c
index 7dd38e15bd25..dca19530e6eb 100644
--- a/fs/dlm/ast.c
+++ b/fs/dlm/ast.c
@@ -126,8 +126,11 @@ int dlm_get_cb(struct dlm_lkb *lkb, uint32_t flags, int mode,
 	struct dlm_ls *ls = rsb->res_ls;
 
 	*cb = dlm_allocate_cb();
-	if (WARN_ON_ONCE(!*cb))
+	if (!*cb) {
+		log_print_ratelimited("%s: failed to allocate callback for lkb %x flags %x",
+				      ls->ls_name, lkb->lkb_id, flags);
 		return -ENOMEM;
+	}
 
 	/* for tracing */
 	(*cb)->lkb_id = lkb->lkb_id;
-- 
2.34.1

