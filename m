Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171041;
	b=TN40Ta68CCrV8xOM2KVjtYGQWtV1XP64YiaP2kIR4SZzc97Q/R7YZqHL7H64g3/vSKTo
	 1l5Ff2XLBuxJ7YxSHP7QWAy4ZqXzZkug+w83DaJMKt0N1mk68+D1oXa5MUuaRESrf9X1D
	 cXB6+jEu0IVqsMpOSttfu//Wo1celwE/nEJYIggjf3KqHIq1fRfWds++0aIMIh51feG2j
	 OkN+mePj6F3SMgFycJVZy5Kofnfph4PdMzfIp9mKHe2SA+pOFnpQ8vsiSaPxaQqc8N0y6
	 IykrIuDXlRxdV44yOuCmzq1aMN1/XSbNiUaK13c3IRjJZfhXQyPI73KUA7/zQghSMfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
	b=5eFPQi1KX+FNYhuRbf48ARURIfSACDpj8d10c8B1DDHcAxl+6bRfzU9fPgSHiwowjqng
	 Zee9mLiqnx+2fE4sTbMMpGR2NlisgVAwnh4qW1PXEGAMNc3MI8dwT+Dm4xsDP5j7Bwm1S
	 cVoXeTWUuK+D7gdrgiOriAjetNyekSP1CYST1T7+X9ZZbSy7D9KDvd0qF6iBxmHuRLOvF
	 WzkB9wuDVE2J2lGgdvEZ7/1rEuDPQwQ4/En7YHkeKl7JjQqDpn11ZxidRYHuuqCQKsht8
	 eoNuZnat0RYpsjY9FWudQfsd17QE2phu/e+AvlT+6xW9dAoZUsGBjxl0yHbFU9W984g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0ZkjWCi;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE408606A322
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 00:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE408606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0ZkjWCi
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c35262674so90686321cf.0
        for <gfs2@lists.linux.dev>; Tue, 01 Dec 2026 16:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171040; x=1796775840; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=L0ZkjWCi/EGhJBA6jKP72elsFpJORQd17xy7ZfYT0UN2hdgg4b66HobHRX3cjojlbZ
         biAJ75hRCIdycRYGDzmhm2VQCDtoURzFvoo21uXiDYTrosx1hfWgfB50QLji/QVKDpOw
         6hdecLLM2FMLwKYvMlB9tyxYQuTIVMT6jAd7Mlh4h7WyDitehTDgkyE4/5EFYkynRaRp
         NEUKul9Wmp3/lWjl9f7xxV7o+XkfUN01oauEX7fD/GyT1UGUxGg7/9le4VTOj5SlPH2p
         wCjaM0WWDfcetNSaR21AhHR7MtqWbA1hkIp1TN/BUWjLsDIjrDG8lpnq0E3Y7XQvaA9K
         +CBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171040; x=1796775840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=awTi2as5msWqtQOQ0b5ysqijv57KBaPpkLYtaehxWRZeC0Q4LoNI3brDVXdwBfawZe
         5W5kCZB5RE0kfugDSFmy6W0aDRGhuTKT/PMtYdX3T63rvlJtUyQC9NxQBFaoRWz74ouM
         Vjoio5sHZG11lKvxoXLkZBuKbRql121UhgRdwdJSQdaq91SMytJjJJxnEPLp2V9peR6G
         1Z664LNO/eaBhnk82v8qTD/1BG57zq2HzlQ/FfVqBWUeRgIuzJZAI5WDXjLXkYXYbOM2
         vnrnU6bDhAXZUO9h6Oax2IXwCZSUwexVRqDU6oCnHrq3zjBbWr/AC35tH1yhTwCsPHlg
         NG9w==
X-Forwarded-Encrypted: i=1; AL+hErENfH9XjhOsG+YkAdZJqLEkA0uVljahzZX8NHVjISda22ducg0MJ9udj57diVMSgrTm/jGl@lists.linux.dev
X-Gm-Message-State: APuU4Z+Fo0V6o7gX+PVvmIozs5RrKZFbwrCtSt/HZ1ej3q4BjqlSav+w
	cIv3boTsju7gaGCEv18MMOQIgFYxwgE1IWgWC3jrNTML9YWDaDyfr0Mp
X-Gm-Gg: AZFdTZeP45Ucwx3kiSzWAoqbo0uSG4ZadqnnOHv5niQSvt+AtsOWc0EglvSiiLg6jNg
	Y5V70xjPBvWgeosPQ4Luc4WEWyVzozwY8EB931Pd6mpfvg+mx+cHffrs+Qy07gzPsGga8AiaAhV
	GgzDAE/roKT/QnQ9NTpqHJIEBOYVTgd9I3eg0QIurB9wWZbrOKdhP5U3OFmyzj6gpO7xIGmhyTJ
	Jm8qZGQtLqCRFDRGXcCvHmUP2L2LCYoetTII1qDC98ThbcW4SK+EXllvn8s7UpMblKM309Udn42
	L/gb6IbFS+80VnKMv91xwPd4gkOcRUQi+Hw+VLRR4obSozyw6oMy0Zjh8LxJmnpqNPALfczVRBP
	G5+dK7byeYjhfg92FYpdhVQaOHfVy97c4vlg4NzHWXAvoQJqsWRavuxjCekxuR335C8digBeQTf
	ztH383XA3xhYle0zJ3zC4RNtP2m3rbizx4rYRMvwD60o3p1PRTu3Daaw+nTah1H41ky6YX35Cb3
	sqV3M17NxPZZSiWrHuGGu+j4GQ1vMhtzrUDHp8SuNuH4jpqRrnCnky3Ytu9RIAeTkr5pv/YMTlW
	n+4+dMQalrk/bQNIJYqcHY4Vm/Lx/dY8NhpffLeJ3DwHpdBggOMyCB0CVfeedtfVAqVS2jChKxm
	A3VmSje+DrSYR+HTwHrvazOi40a21Cy/iRZI+QA==
X-Received: by 2002:a05:622b:50:20b0:55d:32d1:2566 with SMTP id d75a77b69052e-55d7c1582e8mr500865051cf.22.1796171040020;
        Tue, 01 Dec 2026 16:24:00 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm327084731cf.2.2026.12.01.16.23.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:23:58 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Andrew Price <anprice@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] gfs2: Fix the inverted barrier mount option
Date: Tue,  1 Dec 2026 16:23:54 -0800
Message-Id: <20261202002354.72253-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

For an option that can be negated, result.boolean is true when the
option is given without "no".  So since the conversion to fs_context
"barrier" sets ar_nobarrier and "nobarrier" clears it.  A mount with
-o barrier sends no cache flushes to the disk, and -o nobarrier has no
effect:

  # mount -o barrier /dev/vda /mnt
  # grep /mnt /proc/mounts
  /dev/vda /mnt gfs2 rw,relatime,localflocks,nobarrier,rgrplvb 0 0

Use result.negated.

Fixes: 1f52aa08d12f ("gfs2: Convert gfs2 to fs_context")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU: with -o barrier the disk gets 0 flush requests for 20 fsync() calls before the patch and 80 with it; -o nobarrier and the two remounts are the reverse.
Found and written with the help of an AI coding assistant.

 fs/gfs2/ops_fstype.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..95ac305e99ab 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1526,7 +1526,7 @@ static int gfs2_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		args->ar_errors = result.uint_32;
 		break;
 	case Opt_barrier:
-		args->ar_nobarrier = result.boolean;
+		args->ar_nobarrier = result.negated;
 		break;
 	case Opt_rgrplvb:
 		args->ar_rgrplvb = result.boolean;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

