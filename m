Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908256;
	b=2/iShabrIxRRg3W83GaxwOJPsoMjYsKT/ghkIoo3CmZXRhTqgGd1tywYopcYxGJrGO8M
	 Ojzgc2NCnRXJjB1/ynYNgqZ8SSq2TQTHgLum93QvXL1kPAZ/KPe4tVhmQABPhBRnFB7RF
	 BD75lv3ZEZ5GIJ9euTfnTJ9irZjwE5X/9rn3U7f5/mrhiLImCcO63pTHvznjeaemL42o4
	 hPjrnGb0xMPTSN/+ZNfzcsP5Pme+8h41fSVTpHDInowK8uxsvUPzwxgbokhxsYtUjfL0b
	 q+XIWRKZFA+nlMjbI3WOdbRee6fTpM+uxWGqMchOM7BEvmQDKsd0Vi/jlArKtzDzToQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908256;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7rgdefqBk3osbUz1JoERrohVfJDZA+1AScmgtkqr1h8=;
	b=BMkxCQsS0UVHfm9dj2aYKzaYlB9GjXMhvplfZswLvyGLrtu4aAdSdz6OuCw0u/06kNWj
	 U4zc7NCql6ll7Rill5Db50sGhpYMxpFfz3inS41r/q81+Sf1dx1/1OVtzNd1ykrkG84TN
	 NVSNG7AFBE9BKMQky18Fb9FGiMO++jzaKHD6dyh8FZ3QcV8bl4lf/n40okuN5e6hnNg98
	 zGInchL2UZWKo4B6BPstZ+EGlY4Dy03Cy9eZ2HkWgEtmo/+uUwPbrW88kKG9K+BO6AAxT
	 XjTlO2v7EXk2t+iPoD7wnBJ00E0fYplL6P8P1dvpDCnDkfJPdOS2oyZnzauHq5A4+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE61B606A336
	for <gfs2@lists.linux.dev>; Tue, 22 Dec 2026 02:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE61B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S4;
	Tue, 22 Dec 2026 10:57:31 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v2] gfs2: use clear_and_wake_up_bit() in gfs2_clear_glop_pending()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806011.1290947.11915082894303818708@otcaix.iscas.ac.cn>
In-Reply-To: <sashiko-outbox-280949@kernel.org>
References: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn> <sashiko-outbox-280949@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S4
X-Coremail-Antispam: 1UD129KBjvJXoW7Xw1UJryxKF18Wr1UXFy5Arb_yoW8JF15p3
	yxKF1Fgrs8J3srZay8Gr4xWw1UGwn5Kw4kC395C3ZrJr45JrWxt3WfKr4qkw45JFZxWFWj
	va1DJwsxZayUXFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE14
	v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU4UUUUUUU
	U
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

gfs2_clear_glop_pending() calls clear_bit_unlock() followed immediately
by wake_up_bit() without a full memory barrier between clearing
GIF_GLOP_PENDING and checking the waitqueue. On weakly ordered
architectures, the waitqueue_active() load inside wake_up_bit() can
reorder before the bit clear and cause a missed wakeup.

Use clear_and_wake_up_bit() instead of open-coding the barrier and
wake_up_bit() sequence.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on a GFS2 cluster.

Fixes: 4fd1a5795214 ("gfs2: Get rid of flush_delayed_work in gfs2_evict_inode")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Use clear_and_wake_up_bit() instead of smp_mb__after_atomic().
- Add Fixes tag and use full author name Yang Wang.

diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
index 2597e1cf2..d2f680eb1 100644
--- a/fs/gfs2/glops.c
+++ b/fs/gfs2/glops.c
@@ -273,8 +273,7 @@ static void gfs2_clear_glop_pending(struct gfs2_inode *ip)
 	if (!ip)
 		return;
 
-	clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
-	wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
+	clear_and_wake_up_bit(GIF_GLOP_PENDING, &ip->i_flags);
 }
 
 /**

