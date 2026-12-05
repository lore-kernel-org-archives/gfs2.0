Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796487438;
	b=0l6Kh/frLHYnjgqL7D/VovthTf5r7WBDTRx+2oZ0iiGaX+eloDF1cPuPGN/KzgCRp2pS
	 8Ms8H7tDhBWRS7dLEslr4wCKkjjyTQ4l1rM965XtHOgT+/EOV2Sd+a9eh/FCJX93I3ngO
	 pLb7xUh4mW/ukY8Wf2++ppHw8nAXwW35uGd/ZH1ylADxrgYtQB8S1bCwNcF56ieFAJJYd
	 AUDCJLZVPh5OnuYY5UsVxpR3oNrpAykUnvoh84T4NPbt7VT1s+zmFwX44/x/jsgYKOAZn
	 hhQdu+fmKKSxu0EX5vpCoxqbYDJYeShEFZkDeMjmlAnnoNePiXz/9uLgwNECc0/x55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NOC7TSIFH5qBn2ocIq5EtKg9PWd2C2Pu9GtmLfqTyGY=;
	b=psqoqTlSf8ZNmqYga3zq4O/q6uq8VIZKbzk2oe3d16T5LAfcDI6I7DjDjzCSFwcR9RWs
	 q8CtYQKUZ+6jwy++JOwCVGImSPRYPe1eWqCVWBRtrl5vPfCW20jBE+ujK1P0Er2u5L3A3
	 jTtAyGPTWyMaDwrFDCC6kaYN+Oya3/kMTGULTn3lwWDLkA6BbD/24f0KKLbhbSQFhUhwm
	 BPXOa8BTTc7NLBC0RShLirYPCi/YS5i6rVkg+H/7X9JK495I5FEZRuruQwbd8Lguu6nNl
	 8fFKhUBilxkbp81zGwb34K15+n22cx29V6PnJ4k6elgLSF0rjz8mrAQGJpGEeN4zX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsQc47Qw;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32468606A31F
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 16:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32468606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YsQc47Qw
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso1880502a91.1
        for <gfs2@lists.linux.dev>; Sat, 05 Dec 2026 08:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796487437; x=1797092237; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOC7TSIFH5qBn2ocIq5EtKg9PWd2C2Pu9GtmLfqTyGY=;
        b=YsQc47QwQyEXrPYdo0GBzSMd1Vt5GG2podnzMsjbZEwJmid8dZltw5Oq+kUUDEH+n2
         PYlmDYY4XWCYgIfvxKOiMTUOGVSQElaQug5UoT3t1f6PYXeZZW/IyZx4yReyHzobi74M
         NTrz/B4dQTq+yUieIB2aUoLvKcroG7Tu1zjfGim8KH51pFkAxHALs7FDnrSlNIV9KLrv
         x1w++EsZKr0tHPQHylehgnHivSQF/lqqZz97cZ4zLTR3VNipWPLxsTvWd8vAvId2ZuTm
         t5phKp4tv8QvGH50pzAX+BCFjIEbrOTPCOIgfqwbXZx6bYFhMrFKg4KzWJtGJXNYFYYx
         iuBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796487437; x=1797092237;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NOC7TSIFH5qBn2ocIq5EtKg9PWd2C2Pu9GtmLfqTyGY=;
        b=eXfmLYeeGDZ4h1Y3wHOlVt+TK769muw4/F8irb2545LSH8iZxxL6e3hgpgjTOVRx9w
         Q/ec7olEWPiB9OORLv732xxeFChPsaNNGuS8MJG580do1uRl8gYF4kO04/0BV+0QHFPG
         9ktsMxZAu/z6JfERC8w+iqHgMAy4CbsdRZSy3jPC9cvFi8Wyfis9e/MUawruzUJfv7xx
         bILmPRKRex6rP3RRsmRw3fFBTm5QsFTNqnN3qjVYJo6YG4AjgybNPZomLfKxL6P2Z5IZ
         dgMslZ3QR7lzMXB5+onmjN4+TpUGVZ+AQVDtxMJ/4dbO62FYjjv7mHtAmJEpXLS/4BKm
         Z5ag==
X-Forwarded-Encrypted: i=1; AL+hErG6tBgL8DREbVGgsKG2knyPaUioFWvRvX3YO6x/TzqB/Pfan6kvowyPi4GwLc+HC2YHZksV@lists.linux.dev
X-Gm-Message-State: AB4q+uEfWaKqeMG+oWmqhOhcqk4XuAUo2YPWoqVnfLLf9WLfP51NFdBl
	eMrlOnIXcnzMvQ2XPGEDx8Nlf1wEhX2J+WvPsqJf53Xy68LlJEf2zuDzBu2cuKWpABaqtjbKzaA
	Ux6nQAr7w7yH8a/+p+L2tikmoX6qPDA==
X-Received: from pjbpc3.prod.google.com ([2002:a17:90b:3b83:b0:3b4:17f0:1798])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:17d1:b0:3b4:a7b8:7d97 with SMTP id 98e67ed59e1d1-3b5e0567a99mr5238300a91.9.1796487437264;
 Sat, 05 Dec 2026 08:17:17 -0800 (PST)
Date: Sat,  5 Dec 2026 16:17:15 +0000
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205161715.4003263-1-zhenwenliang@google.com>
Subject: [PATCH] gfs2: order the log space release before the waiter check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: Bob Peterson <rpeterso@redhat.com>
Content-Type: text/plain; charset="UTF-8"

gfs2_log_release() adds the released blocks to sd_log_blks_free and
then wakes sd_log_waitq only if sd_log_blks_needed is non-zero. The
atomic_add() is unordered, so on weakly ordered CPUs the read of
sd_log_blks_needed can pass it. A reserver in __gfs2_log_reserve()
that has just added itself to sd_log_blks_needed can then re-check
sd_log_blks_free, still see the old value and sleep, while the
releaser sees no waiter: a reserver can sleep with no one to wake it.

This needs a single waiting reserver, and x86 is not affected. Add
smp_mb__after_atomic() after the add.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 5ae8fff8d031 ("gfs2: Clean up gfs2_log_reserve")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
Compile-tested only (arm64, W=1). smp_mb__after_atomic() emits no code
on x86, so only weakly ordered architectures pay for the barrier.
A related lost wakeup in gfs2_clear_glop_pending() was posted at
https://lore.kernel.org/all/20261129024715.280149-1-zhenwenliang@google.com/

 fs/gfs2/log.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
index b55daf1..1cd8a4b 100644
--- a/fs/gfs2/log.c
+++ b/fs/gfs2/log.c
@@ -466,6 +466,8 @@ void gfs2_log_release_revokes(struct gfs2_sbd *sdp, unsigned int revokes)
 void gfs2_log_release(struct gfs2_sbd *sdp, unsigned int blks)
 {
 	atomic_add(blks, &sdp->sd_log_blks_free);
+	/* Pairs with prepare_to_wait_event() in __gfs2_log_reserve() */
+	smp_mb__after_atomic();
 	trace_gfs2_log_blocks(sdp, blks);
 	gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
 			atomic_read(&sdp->sd_log_blks_free) <=
