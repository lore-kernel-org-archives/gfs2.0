Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856708;
	b=wsJUeGA9wMh25ra84WY0IxQb8uQO7tOECE1f5AK4sZPh3A3QlOMFDH3Wd/f01DO/9S9/
	 Yrf0bSn5ARwF6qBY95IgtfDHwxYiTEyspyOqdLq7Q3/dltYSBQ1fmJ9igDhkZBwrkeESk
	 hqpYu+lKnenKjN+J+D6aqwd4HLQ8rkCgmS432EWJ6/FV3KscMqryL27mz6u1uQy5RQkol
	 Js1QmabOvdGi0Tb+rmnzcXTGmyGjsj1TvbG7M0rZNE4+5n9uxIjVg5IEi5ZEy/iaQDC6N
	 Fkyu+ZCMMwd9tFV/DTbavMxb+fEG8C+/oVrRLqId8MImmMM9XLa9ExngZBXasoQYzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856708;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=8Y9tSs2T0lk1Wjwg7maoEaJQgYGTuzoUVrAZpyOqKAI=;
	b=4ZFIviRg+wHmhJHakbUnmc15kMeTIrqwtEqyZ4XTsYtjvZXatE9jqTZ625wdOEF+1wyC
	 TG5D861ssWUp33c+iMRUz5N/lpz5FW2q5YEJoXiy3Vm3Jzb1j9dJ+Iop/O03gh+Qif8CY
	 saBm+rd1pQxjRHku3GEeM4cALBiveECQ9GXiat1GI7JaP9naskcQfr5JBfImq1PSctsAZ
	 cnZY/31yohSI5TCYiLpnMRilXl7WMr1S3fEyGdLO8pqhYepjYL0ggLYubsHegv3mVCXLG
	 h8gEsM97NW0GeLXotmnBV4gx5kl8PtA+A6iV7y3pR6JDISUl/vlNRc4FAyxhFavxr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC5A606A686
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 12:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC5A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowABXukO8HSlrch6HAA--.6070S3;
	Mon, 21 Dec 2026 20:38:23 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH] gfs2: pair clear_and_wake_up_bit() with test_bit_acquire()
 for HIF_WAIT
Date: Mon, 21 Dec 2026 12:37:33 +0000
Message-ID: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowABXukO8HSlrch6HAA--.6070S3
X-Coremail-Antispam: 1UD129KBjvJXoW7tw43KrWDGrW7KrWUJw48Crg_yoW8Xw45pa
	yrAF1I9a4DGFyDXr4S93yFv34fKa95tas7GrWvkw1UWFW5tr10yrs5KanrGws8tan7Grs0
	93W3t3y3GF9rtFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr
	1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7I
	U5yqcUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

gfs2_holder_wake() clears HIF_WAIT with clear_bit() +
smp_mb__after_atomic() + wake_up_bit() (fs/gfs2/glock.c:327-332),
while gfs2_glock_poll() checks HIF_WAIT with a plain relaxed
test_bit() (fs/gfs2/glock.c:1542-1545).

Callers such as gfs2_upgrade_iopen_glock() (fs/gfs2/super.c:1252,
1257) poll gfs2_glock_poll(gh) and then inspect HIF_HOLDER
(super.c:1267) and gfs2_glock_holder_ready(gh) (super.c:1273).
On weakly ordered architectures (e.g. arm64/riscv/powerpc), the
relaxed test_bit() in gfs2_glock_poll() does not provide an acquire
barrier to order subsequent reads after observing HIF_WAIT cleared.

Use clear_and_wake_up_bit() in gfs2_holder_wake() and pair it with
test_bit_acquire() in gfs2_glock_poll().

Not build- or runtime-tested on a live GFS2 cluster (patch context
verified against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -326,9 +326,7 @@
 
 static void gfs2_holder_wake(struct gfs2_holder *gh)
 {
-	clear_bit(HIF_WAIT, &gh->gh_iflags);
-	smp_mb__after_atomic();
-	wake_up_bit(&gh->gh_iflags, HIF_WAIT);
+	clear_and_wake_up_bit(HIF_WAIT, &gh->gh_iflags);
 }
 
 /**
@@ -1541,7 +1539,7 @@
 
 int gfs2_glock_poll(struct gfs2_holder *gh)
 {
-	return test_bit(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
+	return test_bit_acquire(HIF_WAIT, &gh->gh_iflags) ? 0 : 1;
 }
 
 static void __gfs2_glock_dq(struct gfs2_holder *gh)

