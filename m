Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302688;
	b=G6Qoyx1CgdazM3uLg+9QPmdL9wgEXKr3U4M2zlrtKUo2kDUf5Sgjou8W4fax222PUPDb
	 gS5rEag3W6gB7v0Ih8mCzFvxXQytl3VsxN06/Xb445Zodj1J2Pdo2VpJ53rNDg59XRDXx
	 HLC0e9MLipEkPw/MJuOOKiThrlYtGunfv6u6qtuQQVfRRhLKQftcQYOaZea+GtIh20hBf
	 N+OvP3u+oVIR04b7nElwVkF5rr42YwqxFZW75hmdTTWT7Okm/UlE6lfOpOj2NlI4Cb12u
	 VG56b3FqmuRniIkCOMHzbojkRkXJXD3kY9CSHTbzQPM1xy7BrMEDKXxoZpZmwFGhkdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PaUZzsPdsi56dWtn1tlxw9qZU6CEp5NvvZJIeDxPKwk=;
	b=v/a7dIro3IqvOKtRI/o289/eKz1HnghMKocdCD8qSZ2KZOS1SvYLJpot55CaucnsHTeR
	 XHzDTtToKqPHn2MIu/Sxyw09rq+DaDINRbwNch17rCe3EALhcbcQ4mAxtqGBr39u5x/ok
	 93g2vnnflPwvvwxGcRS1TKmd15+6BYpE2PBadRebLS74IzG4LvKSFZlobRcbLvOxIv4hs
	 v8EFQ9qa7lnlw9lOfg3z3evHKuKx6mnO73+wRrH3651lg/5IW5qOOZOGzpJqhmyoSsUe2
	 e/HjKnPvZY9AAEDI8rU8FltgnFfILKwElytOdxo4NmRiswkqTr2CeCBxhI1XLdhLylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="IBa/Wrc/";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA52C606A31D
	for <gfs2@lists.linux.dev>; Tue, 15 Dec 2026 02:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA52C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IBa/Wrc/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1694555e9.1
        for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 18:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797302686; x=1797907486; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaUZzsPdsi56dWtn1tlxw9qZU6CEp5NvvZJIeDxPKwk=;
        b=IBa/Wrc/0THjcXNCWm2ICYfMa03hfQt8T1T1VBeX0TEx9VDULgT8U7h9h6jmlDXH7h
         59y3fGi4qdb13k0JDgYSEaS83E1r0CzJPRQ5GVpoyWhHxU00rEC2M7rSIKTQgMVhYeER
         U3xlShB1fWQYMgsjAO6OqnaTShmrCaagUC5IMn2etnR6MwYJZNvT6fsAn4Zk7HetQ/P2
         GCAGn+QI0dAteS5G+IJCwrZW0kGbKjLt/NkVaOjJNzrQOvC6PYaIt+9wgsKkwR+GI9gB
         14V6NXPrOg5kCRkKlx62eQMGyRNiN6yFialte4IyntmlwDPCO5f7SCGFVEZPoEnudfwt
         hreQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302686; x=1797907486;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaUZzsPdsi56dWtn1tlxw9qZU6CEp5NvvZJIeDxPKwk=;
        b=CqJ9jCuVyFBBakCui9zSFJRjfki8qHjxJ3LKga09TnzO+kW7qkAn9/agatfBGXdl6K
         iCjQ7c4vf3Jo3r7UZEknmcwNJ7AuEsGYzDSPojg1R4UF8aUtnXkhd4qSSruNpfZ+6JVu
         qdkprm0cyN8rIOYa5tSNYh/x0onlvstfzBfRGGqZo2mklqI6f/fUmET7vOHhZ4PY44UA
         //omJ/KefdstLYLO/+qdU+/XyxjE2dxDBoE7NXOg63VY+mzzsBm1Uo+j01tmMs24Sp+r
         OWS37SIU5n6xPuZbHxig7+Cgw16sDRc+r37uGvMmcL5nwwOlhue1JOYywpGJlLjYuvxc
         NlkA==
X-Gm-Message-State: APuU4Z9R2e0tHs6PvBnKZV0fyJKfIUh4DGnYDsF/w0Yz6DUUs7NIRjYD
	2Nx0zgNOXD+VI8bcAdiWU8MzhiM9ML/clyWaJhqhZr7AkGZAlnji2xnOe6zbFOYJVIvEK0wtQc0
	9Mq7npJgidg==
X-Gm-Gg: AZFdTZcUJ/mQeCGdWXxpG18E54kSZ5B2cbyWo1esO8XgAYvtc4oLaV1Q7PyMZ7+5lH4
	d6tADrmqpogEnrh5xuq5CCj4/yzXo+OOqTuwCTKORZRIDyilSshRZ6Uqws3OrhZQyQ45FNqcFHu
	vFNambqjo27XvTuo+LHtgo6JW/1JnWHMz7fYI1/sEXyIKGWlDZtEEDePiUOW62HoQ4bcNk37Qlu
	pbzLIy1in4B+21/S4u0QvlLkFx9j/84p1kukcvl32TO5tm+G3IMMCpT4bf2kYZpUD/kG/zF3JGV
	86FOxSiijU7W32jwRvDkQYJgH9yfU04JfOzS52jHG0WOIQT8p8pDWiqmf4UCdtXmT8K2raArpmf
	oRchmX/Vh7EI647RHD49Ky56fYPMJ85NOi5HBNgBgHa/ehJi6CIm6CfOa2k8Odm0syKEGPDMkfS
	hpk3J6la0h3MbEVvwiVgPLl8mjK5U3bxXuqfL15l2/3t1tjd9Ntl78T7SdbouWY2DD6zas0/khZ
	yV4XHc2mOKwL9e9zMQbFac1m+eS0Szk5cqwFnrtFUN8I8C1EDPhtsZ6yGXZ82fiwoJ2ypyIEp8l
	MYHDO7CFhYHJctiiT/LwAczlXYPk6hxGfFU=
X-Received: by 2002:a05:600c:c16a:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd8c058b2dmr9902155e9.0.1797302686071;
        Mon, 14 Dec 2026 18:44:46 -0800 (PST)
Received: from mbp.lan ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm1085805c88.11.2026.12.14.18.44.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 18:44:45 -0800 (PST)
From: Su Yue <glass.su@suse.com>
To: gfs2@lists.linux.dev
Cc: l@damenly.org,
	anprice@redhat.com,
	Su Yue <glass.su@suse.com>
Subject: [PATCH] gfs2-utils: fix build on arm64 with Linux 7.3 uapi headers
Date: Tue, 15 Dec 2026 10:44:38 +0800
Message-ID: <20261215024438.74287-1-glass.su@suse.com>
X-Mailer: git-send-email 2.54.0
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

Building on arm64 fails with the kernel uapi headers from Linux 7.3:

  In file included from /usr/include/bits/sigcontext.h:30,
                   from /usr/include/signal.h:301,
                   from journal.c:16:
  /usr/include/asm/sigcontext.h:81:9: error: unknown type name __u128
     81 |         __u128 vregs[32];

Since kernel commit d4bf9e08d412 ("arm64: uapi: Use __u128 instead of
__uint128_t in UAPI headers"), merged in v7.3-rc1, arm64 asm/sigcontext.h
and asm/ptrace.h use __u128, which is defined in the system linux/types.h,
instead of the compiler builtin __uint128_t.
Since gfs2/include is in the include path, our linux/types.h shadows the
system one, so __u128 is never defined. x86_64 builds fine because
its uapi headers do not use __u128.

Provide the same __s128/__u128 definitions as the system linux/types.h.

Signed-off-by: Su Yue <glass.su@suse.com>
---
 gfs2/include/linux/types.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/gfs2/include/linux/types.h b/gfs2/include/linux/types.h
index 46ef54ba087a..ed07065f8771 100644
--- a/gfs2/include/linux/types.h
+++ b/gfs2/include/linux/types.h
@@ -7,6 +7,15 @@
 
 #include <stdint.h>
 
+/*
+ * Since we shadow the system linux/types.h, provide the 128-bit types that
+ * newer uapi headers rely on (e.g. arm64 asm/sigcontext.h uses __u128).
+ */
+#ifdef __SIZEOF_INT128__
+typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
+typedef unsigned __int128 __u128 __attribute__((aligned(16)));
+#endif
+
 #ifdef __CHECKER__
 #define __bitwise__ __attribute__((bitwise))
 #define __force__ __attribute__((force))
-- 
2.56.1

