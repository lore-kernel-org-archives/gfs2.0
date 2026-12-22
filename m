Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908256;
	b=K30MaKvmRThnQMCgC7SFhBMWcOVllz0NQljJ52L74GNBTMXMFMu9jS+TqygglZpD0Fox
	 eWc0lEr4bWbrbWgueivKMuoj3XrS0CIDleUjJKLEfQLOKooSsjH6Y6qB0MavfQ603vwHd
	 Cr2wO9LRs5o34u+xPXWhkPL5LRr6vez6+8wz+kOx8EWsvAVKRIRcnpkQBS6x/kLrh/MHZ
	 DlEdP87x5G3JhU5iEN+MMCt7lVSuQL8AuU3aN4nl3mb+AXyqNhAVt5kXKK3PxS4DmBkvd
	 1hkqXRYZfA/uO72lgKBIFLIq0F7oqd7LZ3BIEjqea0zR6mKTmfwgovOJOllA78sS9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908256;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Ca8qLSsSLZIMCPsGOCmQpQZST89Th2tenNGoRmaMXQQ=;
	b=i4vpajn89iEkyRhRbmdnsySb129wEsOEsXqWFC78ZS26EezV7IYS8FKK7zR9WGIm8hbK
	 jRcusyTXQX5eqCFQUh/oJPMeA2/OEjEErWThLSdsSyvPlWd2qoP8oowhOrIVblPQZKgFq
	 QSRFchAA7ejob+9xVvz/B5yRnqTUT8YNBDZ8fqcZbgpIz50di8zNNZkBwBGBDFGvYUvx8
	 mbMXVu0ej4PN0xJvKwJetxxWP327iX20oNfkiVw7LQXY7/5B75j3Kp/dmlXAGWHjV2TBJ
	 MObQ8HM5Jw+hKBAsLqABgljDLMt7+s26D5ELu8icsVwrq8uYnzE7PvqSrvQZ7SLu/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEC1606A31A
	for <gfs2@lists.linux.dev>; Tue, 22 Dec 2026 02:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEC1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S3;
	Tue, 22 Dec 2026 10:57:30 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: [PATCH v2] gfs2: pair clear_and_wake_up_bit() with test_bit_acquire()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806011.1290947.16853237642610163805@otcaix.iscas.ac.cn>
In-Reply-To: <sashiko-outbox-281642@kernel.org>
References: <179785665395.729657.2275395529584538916@otcaix.iscas.ac.cn> <sashiko-outbox-281642@kernel.org>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S3
X-Coremail-Antispam: 1UD129KBjvJXoW7KrW3CFW7Zw18JrW5GF1Utrb_yoW8Xw43p3
	yUAFyj93WDtFWDXrWSq3yFv34xKan3tFykGryvk34UXa45tFy0yrs5GanrGan8Jan7Krs0
	93ZIq3y3GF9rtFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE14
	v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bOdb8UUUUU
	=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

gfs2_holder_wake() clears HIF_WAIT using clear_bit(),
smp_mb__after_atomic(), and wake_up_bit(), while gfs2_glock_poll()
checks HIF_WAIT with a plain relaxed test_bit(). Callers such as
gfs2_upgrade_iopen_glock() poll gfs2_glock_poll() and then inspect
HIF_HOLDER and gfs2_glock_holder_ready().

On weakly ordered architectures, the relaxed test_bit() in
gfs2_glock_poll() does not provide an acquire barrier to order
subsequent reads after observing HIF_WAIT cleared.

Use clear_and_wake_up_bit() in gfs2_holder_wake() and pair it with
test_bit_acquire() in gfs2_glock_poll().

Found by static analysis and manual code review. Not triggered at
runtime and not tested on a GFS2 cluster.

Fixes: 6802e3400ff4 ("[GFS2] Clean up the glock core")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Add Fixes tag and remove hard-coded source line numbers.
- Use full author name Yang Wang.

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

