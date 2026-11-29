Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920437;
	b=LN7ioR/YpNDskI6M25gcjv87OT1XQXKgPHaHDIScDND/pBa95lkqxbLpBynQfHwgPzSQ
	 e3KWMlkW/3KoVcU8PhmE5e+Rx3ZC58AdTMhA73HvniNR8yy8BwSthcXstI/ExY69deGzH
	 MOwNPaUTOEBeuub76xPo0U1RpI209GUuQ9bQC37AfsUfsN6Eiiwgp6yUomcOAhHkmWKRj
	 SIoYye7jEXnxxeseiUw3nERHAsdPW2S4Bk0n1/b4/QLb76azI/mIzIdykGFMCMW12lv+l
	 w6/c2Hpyh+Iln8u52l9T3KipIfh7olz7qY5DFcIQsXSguUsDekIGtub1LpdxaYflrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=gjxLeUKQii+de4rhGqRfnQnw95eCprseDubP2B9Y6bU=;
	b=LKOiVoq9aNDBwtKdo5CWlmaMMe7SrhwJzUuMQMHEdPjmlu5znMBGIMASKwlAma6jUGv4
	 c1JVDwQ1q80qjFB/aEZHF4YRM2u4GI0kzdxEdgBsdrHCKismvoGDaDD16tO/Uy2hmTIWx
	 4FVV6lgqbBoXvCklxZuKoQTQ0nA62eHV7HWapSe+nyINkhhiapa4Q1JOCj9bhfoTK4ffp
	 dEdWdNWFmX/nSI6cGXkLGy/NknDV9uW/WzlRPudDFcNCH1erTJ6gbbWGoy1+k6t9Rkigc
	 H/sx+A+pnKnIQ//ENAkID+F7EbF1q+n0f1Hs3H0ft9G52VdG6ewNrKnZzIunG8LqvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iMpAz7H0;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2932606A31C
	for <gfs2@lists.linux.dev>; Sun, 29 Nov 2026 02:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2932606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iMpAz7H0
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2807238a91.2
        for <gfs2@lists.linux.dev>; Sat, 28 Nov 2026 18:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795920436; x=1796525236; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjxLeUKQii+de4rhGqRfnQnw95eCprseDubP2B9Y6bU=;
        b=iMpAz7H0Re58RmGp3o+R8dGszlzzmqU+GlDfjpTvXoZERWKB/pSoVFuvajpMZgAzXi
         b6jpHVsBDJQwpyN64IHcaQ1W3iCxQws8rXRanh4QWPil7t70jKzIqqPqglHXIR4rv0Z5
         YhhnaNjW9gD8o9pYx3Nk0yyepqoXKbmC3yApd8GCArrv2vUqYEwhxPj0Hm1iZ1+vpN4k
         2GLlEagrDX1nx+GQdjzMnxkcetcjhh2XQThIQtsl5uI/Rt4zgYKOVnfcf+WuL8v84j8s
         yWc1QZBfelnZ4box9HyS0G5zf5iIgZZZyoyBApP8jjCSosywg8xRxWN2IszxPFywJFPr
         a0gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920436; x=1796525236;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjxLeUKQii+de4rhGqRfnQnw95eCprseDubP2B9Y6bU=;
        b=O7uXrYKd8YF0TgzaiC7DzLLkpPtmmyd7IPKk1l2DnqSKiylG1vl9zf4ov7Dk4mL+DZ
         QPaHsa2Pe1QvDnNl62vu/3LbQiCseBWKq5ZJdH9kM67rwjVVsTCPZFjbaF7q/k62mdcG
         GvIiZNOIAtHPZOqaQtEtYQ/r+T/U6pzW8HxWfMRHuxfSO/+/A3Eh/uTBRtSSiz9SBAUJ
         Ll2nucw9XuBuE0nWwBxM3HR1Ltlf5x0bnOqLHrruICeZ52diMqstSJ36fCG6a7rEGVaQ
         sPohwMGvXNvUpuSWAcJGpIHwavE1H78NCPzGNRfQD73WDCIeu31vnfN0zaFJg3y6jilQ
         crjw==
X-Gm-Message-State: APuU4Z9WLTKgAMW2/azOz5zy31VoCq+TgRKWDarA0YMEB2zoCKvKsZEJ
	XbEAOyJD74ZLQWpVq3SAqIvekKM8XCY0yPHJnoP8G56HNG1WtQ0LedFqTbuuBMEQdm5uxiR1LRM
	Spql69lWW1N/HaPFILXTyR7+s4ClXQQ==
X-Received: from pjbml3.prod.google.com ([2002:a17:90b:3603:b0:3b4:e149:2f8])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:53ce:b0:3b4:6097:8e86 with SMTP id 98e67ed59e1d1-3b46097927emr23146465a91.44.1795920436117;
 Sat, 28 Nov 2026 18:47:16 -0800 (PST)
Date: Sun, 29 Nov 2026 02:47:15 +0000
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129024715.280149-1-zhenwenliang@google.com>
Subject: [PATCH] gfs2: Fix a lost wakeup in gfs2_clear_glop_pending()
From: Zhenwen Liang <zhenwenliang@google.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev, NeilBrown <neil@brown.name>
Content-Type: text/plain; charset="UTF-8"

gfs2_clear_glop_pending() clears GIF_GLOP_PENDING with
clear_bit_unlock() and then calls wake_up_bit(), which checks for
waiters with a lockless waitqueue_active(). clear_bit_unlock() is a
release operation: it orders earlier accesses before the clear, but it
does not order the clear before the later load of the wait queue head.
The comment on wake_up_bit() requires a full barrier after the bit is
cleared and before wake_up_bit() is called.

The waiter is gfs2_evict_inode(). After glock_clear_object(), it calls
wait_on_bit_io(&ip->i_flags, GIF_GLOP_PENDING, TASK_UNINTERRUPTIBLE),
which adds the task to the wait queue, sets the task state (a full
barrier) and then tests the bit again. The waker can therefore see an
empty wait queue while the waiter still sees the bit set. The wakeup is
then lost, and inode eviction sleeps uninterruptibly with no timeout.
This can happen when gfs2_evict_inode() waits for GIF_GLOP_PENDING while
a glock operation on the inode finishes and calls
gfs2_clear_glop_pending().

We analysed the path in which inode_go_sync() runs for an inode that is
not a regular file and whose glock is clean, so that it goes directly to
gfs2_clear_glop_pending(). The other paths (a dirty glock, and
inode_go_inval()) end in the same function, but we did not model them.

syzbot has reported a hang at the same wait ("INFO: task
kworker/NUM:0H:NUM blocked in I/O wait for more than NUM seconds.",
extid cbe76ae6ba264c7a9bb4). That hang has a different cause: the waker,
inode_go_inval(), is itself blocked in lock_buffer(), so the bit has not
been cleared yet. This patch does not address it.

Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
smp_mb__after_atomic(), then wake_up_bit(): the existing code plus the
missing barrier. The gfs2 glock code already uses this ordering for
GLF_LOCK and GLF_DEMOTE (commit 4928c36536d2 ("gfs2: Do not cancel
internal demote requests") and commit a098f26d3b80 ("gfs2: Get rid of
sd_async_glock_wait")).

The same conversion was proposed by NeilBrown in 2024 as part of a
tree-wide RFC that replaced such open-coded sequences with
clear_and_wake_up_bit(); that patch was dropped from later versions of
the series and was not merged.

The outcome is allowed by the Linux kernel memory model for a litmus
test derived from the code, and by the AArch64 and PPC models for a
litmus test of the same pattern. With smp_mb__after_atomic() added
between the clear and the wait queue load, herd7 forbids it in the
pattern tests (AArch64 and PPC models).

The problem was independently rediscovered, and this patch prepared,
with the help of a formal analysis tool we are developing that uses AI
assistance; I have reviewed the analysis and the patch.

Compile-tested with clang on arm64 and x86-64 with W=1, and checked that
the barrier is emitted between the clear and wake_up_bit() in arm64
object code; not runtime-tested.

Fixes: 4fd1a5795214 ("gfs2: Get rid of flush_delayed_work in gfs2_evict_inode")
Link: https://lore.kernel.org/all/20240819053605.11706-10-neilb@suse.de/
Cc: NeilBrown <neil@brown.name>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 fs/gfs2/glops.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
index 2597e1cf2315..d2f680eb1c2d 100644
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
-- 
2.56.1.839.g22a8290db9-goog

