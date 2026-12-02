Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171963;
	b=xx7j32U72zrE/c22uZNVjo3lFRJsWt+63H0bSEBo5d9nh3zxRSrMFaVcy6+TubNl7/qc
	 FBDF2c80cJJVN45aPCx8wRruh+KI6bD5ZWqTNIvQyYG+QJO9mNVU2r4rWbFQQwnCoN2qp
	 vhVVWRuPKeYVIYPLX3aQgTlCdwh1YsYm7UAB6pvYigrz5wFhSMjIuSwwsFTgi8Ie1zh7Z
	 Y2Ya8E4r1pkTVKM7sjTYkhdthTKEj4r/g0bWz9i19aqwmXze2ugJxMrC9YnKCGEbPDhiA
	 jNljUYRX5u23+Wt+o3ZyXfbqf6SAVZRd5oGfGKEenK6QP5aC8JdWEHlwNH7Q9M5Z3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
	b=HjrOtn1TvrQFrpp0/FVqHvH3tnsudA4XUGlXCa2UpXv4TvjJMYGzzlLUGvq79gUDqeFC
	 B5Qt71b0OixpPaMSpg0iqbWrseUY4TdyPMqU22Nh+W7brKS1qD8u33K2uy/4qABaMNM5b
	 /bDfP0jkyzylyh8982MZ6rp7TU5OFYtI9dJVt9KUk7AcgtbbUYNhm3JlAiGGiizmjoF3m
	 nkKFi2nye1t8bxrVGPeS/090fbuqRNhRSmeOYJyIFUC28KX02ZRTyZzYBwy7n8km39XHr
	 Vx3EJMYNuM7csQVSpO14DPjPm6fF/oNiPSY6K7lzSNaHwgt8RcTMc0GgCsQb9UuvWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3k+FJt2;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD20606A31A
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 00:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3k+FJt2
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55dc111ae86so47559781cf.1
        for <gfs2@lists.linux.dev>; Tue, 01 Dec 2026 16:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171962; x=1796776762; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=W3k+FJt2q2GymflnfOgB1DcSBXSS8NpOUecumYx0elSFYPwZnmYzwsr9TfopYZNY4J
         JcNcFK67pBMvniSUTXu4SjGzDAm2a1VB4SUqqvBd4RiCiWCu0JEOAT8r2vNYXOnCKPAX
         zGekyKx9Wa2XX7mNweXnOVoapzSw4RLUnC1FmKje4vQqAw2SSAWDdY0ApwwhEfSq+4Kg
         fA2aEup/uJImeRf0LDqhzuquFNc0VgHSqUP3IcUvTiL8rO74XigzxM/0VnnGAkxWY8Hl
         HDPrxgI1XuCOASyb46Iyy9OMkBfX9Wh4ldke0kRE7MFSqLZ5N5Cnyf4K+hLmBin5gCbx
         tgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171962; x=1796776762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=ml//8j9DrkSlh8QysF0JJ0czxiLDnNHDdxq6XlawbRgN0TUAe1rmkhkmK2rvXg1fhF
         +Adn/2a91UtMJeC+vj3EQ1c4DzkgXsdvGEalsv9d501ntx03QxX0j6jlYAaO5sbUAcry
         I63Q6TYpFmqr35HoNuGnBFVe+bCvz2j2WNYsdcP2I0DEGj1K7gUNf+wVzIW5wThquR9Y
         q62XMSw+5jhLr2LZX/rXYBSfLl00obElpj9xQHiFYbE7tRw8qi0KfOaMmC4DRe0HY2eY
         d6c6StYVQ6PIGhsLG/b7bGJslvd/pCoEAMm4MbcOfXz2DGbyooCDDA/tlk1jV1OzzdjZ
         2oGQ==
X-Forwarded-Encrypted: i=1; AL+hErHcii9S5WjMcviuDvKS3dnqzt6rAaAb34sWS/VtrZ/82zw/tHvZWHxughORuUWRK+uAr5ln@lists.linux.dev
X-Gm-Message-State: APuU4Z9nGur3BI4NTSLBCMXCDZQzZ3xdL/HU/pFbvbyiaRSGapMUixSl
	24U3BKGD9JnWepD1+yES+douBjiJNIX9+DHlaspuIicz3MIX+LOZIv9V
X-Gm-Gg: AZFdTZeaRdpX6rgXYc8a8wE+eW6MupP867lVp/J4Nfug8qhhgt2ROlbESG7ZN7nimxH
	U/JQxvRvdBLqn7HUaait8FYfJB0sRGPjzehiBhAEQXB8QAzR0kkysZcQvEjo+pgVSvcIR34gAxv
	iKM2DGBNBgCH1mwj/9xg36fdOPA58m6tplBy+a1ej/Uh/2yYLQHIv9EnkDbTorBbHZAgzqD9T+D
	pfcL/JRsrnQSoZCcZc1atIqz60hOw4aXucvNxRkfIz12jZ0GF2aQF5D4aHSPQlxNbdpMoAgJE0a
	ZBNKDDNFccc4xk5xWOtEPk9J8DLD9S7JX28/CJ7VuNZwlSFSnFHvIhicP1wHGY8nlmcR7jy9ItR
	bzUZbvHBSoGgOIhdqbggTGJj/hFYJ13+x0O3DLZRlILyX9EvvAMChxgAr1FXP68KI1tzajBo394
	PYVicgAVotP9whSfZN2/ntShoolFWnU12azPExl+Om14g1Y7knGgOdnl8qJULR3wib2ZJxAy0r9
	mSUhq6xXm4XZ92dRKcQRMorOJnkS+owGbzk9l0N5DAVqapkFrxP13KCLn3PYaiC6ZWofGv8rg9p
	XOF1hP4yWJ3j8qEaUIB1DvnvhVtfDdvFT7juH/tksz0Xy2ciN3m/u8YtPoCOY6a6Uy47Zqfrphd
	ftHliTLEI7Ag54P897Nz3OaolvxTlMJk97rSddQ==
X-Received: by 2002:ac8:5a53:0:b0:533:8f29:e5fd with SMTP id d75a77b69052e-55d769e8b63mr786426771cf.18.1796171962235;
        Tue, 01 Dec 2026 16:39:22 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm318734531cf.16.2026.12.01.16.39.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:39:21 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Andrew Price <anprice@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] gfs2: Fix the inverted barrier mount option
Date: Tue,  1 Dec 2026 16:39:17 -0800
Message-Id: <20261202003917.75965-1-evanfengff@gmail.com>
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

