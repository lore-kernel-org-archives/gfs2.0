Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181377;
	b=kh3DddBoLc8OnSWsMP/DPIrXbtFIh8/T6ZQTDMXZ3/mPTQcz1DXsokHU/ZDYO6Iu1jO0
	 pvsDsNdWn95qldQ4s0ro0UwrDjBF7cwfseupcFePdmwkH/fFNkw0wv/FzEBI5HChItbZw
	 Df1pDaQmKcKefzmYAUvwH7SoLu1q1I1FkW+ViziARmGp7TNLQ1orDJaF7TAqax1DKOxzf
	 SHYILHUQmlsBbznaoqIzPzrDEyicrCeUPhqpWN0eH0bg46N5Y1y7f/nf1lCLXGxmnrRXL
	 0HJaTp4kgZdNtTXcYXhARswgYahHXcYxQJwfJ8CJKTT/WY81poOgQ02hM4B4jTKXTIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
	b=LEa7r1df4RLkjBvzu2JXMkv2jHELPv2EfDPqvtryhM93jUTgKsYolGspsHtfsz017in2
	 lToq6U2VOZ2ZRxHX07gnr4mB1tt/Gtteh0UcSJt9JFxEcdPAIIc2PRwpX750G3zECQpmC
	 ldotrgSb8o9CpIVqnNTQBf/Gz6MmHX6bxzfriL6pe6yqdIsOJV/GE5nZh/7OqzW+YmiKx
	 IcToH1jcS5fZgMmF84C4A9beZfnE4erEZy+9C0WO4A3roZiIkgxertzeFAQNJeluvbBbM
	 X/4/Aqw3UIBQPADExey+SYsUskbvcUXpk6KWhacjxUWntAGprhpud87kZUO/Rio2Qgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNmYPUsZ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B696606A687
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 03:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B696606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNmYPUsZ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so94048125e9.3
        for <gfs2@lists.linux.dev>; Tue, 01 Dec 2026 19:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181375; x=1796786175; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
        b=uNmYPUsZqjS2TXJfDEEX8cKLCzkvw80ezQRViTDV+4X8oG8IhKiSZLqdoO3acpND94
         Yn0JXyo+snud7aTbklFHkNdl/3EP30G3MICXXwewFiP8WewCy584jydn0w5ks/MPAwc6
         z4wwNZC8hBXRs4S6on7+bbQDRPLojNlwy9qMqrCiI/SuymBcSo5sTNy9grTWMMLdvU59
         JSvzc/mReadV0jA5EHqJY2QYpx88JE4nm6Wk3TqdYuExTuDMyfSL9wAB1lyHYN2rMV7Z
         a/RM1fTKlA1j1XCw5J3S/3M3bNc+tzdvQwJSnpyMuvLdd1UQa5GZBhqEPc6sNlT8ms+O
         ZptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181375; x=1796786175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RhpodHcFhR4atoBM9YdqyJPojWi5y/TOvm22ym0nfw=;
        b=PTNFTg8SGnB8wXA+zaCCu5pwbjMTLdfr6l2arUAOZe3yw5NirIGd5iZXTbNtQrCCts
         RToYOeJajtbOAJldJs5wD7aDtnQf74pHiUvHa0TrdpzjltuyIuy8DrUG4jYuu7bNA3vM
         FkKUgpLNDBEUGM2eNIbhmanX430ps1H3RdZ9HsXpB9hLEsPPrCbLKCzVa1+RSKEnbJhU
         vPDMdeWtRyhA6bMyUV80YPZXcnV2bAlJzv9pvj8Kxar9Sph9u7V3bw9mwB5alSe+mMK8
         rTttKfefxfY/kMDXEwaFT8Bc92NbLLxwLkmohOzHaeVKzRS4EZ1GKou2VL9RxqQMvu77
         E45A==
X-Forwarded-Encrypted: i=1; AL+hErH6ulG6u8uBRPG5orwX2+xO1BFXBt4WCsaHFLoIyWKT7/PdyY0z59zzNWNCcIqSPIQPr1Hz@lists.linux.dev
X-Gm-Message-State: APuU4Z8szcYZHtBmbwd0cpIE4hJHOqU5bHzMvpqHnZOmGretQy5wyC1P
	68DXZpZ0AjrdltSy7pM+CrywAq9x/by6BLpFACk8Vlr0Q2fR3jVg9IeB
X-Gm-Gg: AZFdTZdBAdCyfGsh5lNfMatiG/1Wvpr1Z4rk10tT80+8J9gSl0EHWAsliBxCRhhwRUT
	u4FQAwr75ozhPmU8YiWvQR404eImxhQonifZ6G2g4LFeAySJaUxlekgRwt5kTg68kEu7Xxb7AEu
	uTEqHSwTu9A8AK/LaJo60/BiiVP0Ii7eocT4Zm1i+aJEgEg/+hs5BHQbI5fiOB8UJ8nKFLXgBYd
	qFFF0NKyL7hegXGEfVeRIdqBjoaVjW3cI9vkOJcCjezAA6I1QLnySImp9lHgqKoxvlQ029W2VLu
	79XHhaEAzl0wTj4W8Nk/WQ/ujaSZ13P62FvIyYiJBEpPFFrAqHKIABj+pFOK5gM/QeU/MBLn+89
	HhhrTP6eVMtDUyJVzkpt7FOyfeSl1WMNNcmqXQo7h8LKI4eieK2xg76QRRS9Ny5HFAQrbd2ZTnr
	xnoiADCg8xV49TzIzMhn72KlY0uIKbFKkLdaFeWKd2IP1njsa9geE101IbR1A6SMdxzcaViuZsK
	KR4Ila237s1gjXdnGIyaTeSZGN8NRZmHvBJc8rJxKhRO1HCsY0Hpt9CCGmsf8Az2Z7qqR2G8IUf
	gndXTmS1jE1Y++TZzd7dxnLjrg/J3qukw0ZE7g==
X-Received: by 2002:a05:600c:4e16:b0:4bb:69b2:d3df with SMTP id 5b1f17b1804b1-4bb88813024mr774135375e9.25.1796181374953;
        Tue, 01 Dec 2026 19:16:14 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:13 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Alexander Aring <aahringo@redhat.com>,
	David Teigland <teigland@redhat.com>,
	gfs2@lists.linux.dev
Subject: [RFC PATCH v2 13/22] dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
Date: Wed,  2 Dec 2026 03:15:16 +0000
Message-ID: <20261202031533.1665444-14-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

Check DLM_MAX_SOCKET_BUFSIZE against PAGE_SIZE_MIN in
dlm_lowcomms_new_msg() so that the message buffer fits in a page for
every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/dlm/lowcomms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/dlm/lowcomms.c b/fs/dlm/lowcomms.c
index 3929b164dc0d..d991a47d8392 100644
--- a/fs/dlm/lowcomms.c
+++ b/fs/dlm/lowcomms.c
@@ -1266,7 +1266,7 @@ struct dlm_msg *dlm_lowcomms_new_msg(int nodeid, int len, char **ppc,
 
 	if (len > DLM_MAX_SOCKET_BUFSIZE ||
 	    len < sizeof(struct dlm_header)) {
-		BUILD_BUG_ON(PAGE_SIZE < DLM_MAX_SOCKET_BUFSIZE);
+		BUILD_BUG_ON(PAGE_SIZE_MIN < DLM_MAX_SOCKET_BUFSIZE);
 		log_print("failed to allocate a buffer of size %d", len);
 		WARN_ON_ONCE(1);
 		return NULL;
