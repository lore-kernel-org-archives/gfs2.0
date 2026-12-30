Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617377;
	b=d2036GTScxyhjVTPQeEXev2TBViVG9kLj9UAHzV27NHZmQkXvJO+OYL1CHrscUcZ1ScS
	 oqqgCS82pC+UZFETVLVSDsDh6OAfPEKqRyWiCp2thyzPaV3lEeu+2NCe+q6krqF0OGYXL
	 0TicJZVQY/kv8wIjWQSXPseBRuxt/N8qkuoG+uMLMehKuwk5O+TFB1qZU4f02+F+E/XPO
	 iiksivarYFlmejksXGRrGCgmXcmNqQC9QBFerS6Egoww/8Whlxf3gTPkKZNFRx7FCZDbI
	 eBtM7M36c089WaN5OnIV6TLX/JNmnKgXsaRIAg74fyjujfRarQLrrPHPUctghDbIdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
	b=RDY8RMfZ8ErEhSyyaygSrUvvLPmdsaGR+x39G7SZnZiKgP74vjwm74G3iGNFWvH8byLt
	 biU5jkFUwZvjtMv3pkJ0zFc79/gGUN1SNxCJ/1dxOy4K86Udhh2qMLY9tXrsqcmdUQGk/
	 5XBrtkTFLTBu/SF8cQHX2P7jZW2vmeP3SflnNVsW8PtDzilCWOQEGGseJfwgF2AdQDF0k
	 uf4Due341czeNuDfQgJu/u6A1Fk9Nuj0RjIvVVFdnBFgYjYE4oR7ush19BpkaG7yqtQGS
	 blABw51ZZL9VPShoVUen/CFVVUvzNmiKoLX5b2dtzmANde+7r9XBozpysDus+t4x1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFJ8Rwzt;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3985606A68F
	for <gfs2@lists.linux.dev>; Wed, 30 Dec 2026 07:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3985606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFJ8Rwzt
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso2547859a91.1
        for <gfs2@lists.linux.dev>; Tue, 29 Dec 2026 23:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617376; x=1799222176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=VFJ8RwztPn/hz4K59efXlMa6IP9B59CoCSBXqOM+E6ZHuYIjUcjuA7/7nyXgHqr8kf
         oZgiAu8OzYDV5xfB+2rtyNkZTT8R4aTtNM4Gm/3ealLgT6zHKcnSONhRPARsx4J2YIK0
         u3dLCjyNJChpnoexjNGmlDoKl2mzkayix0VmPA6gvYQZzSUXNpSNqx4m1nAfq6t89u6p
         UJEelGjawScXfVp+5lUcH/+G+ghhDU9DCqo+NVdTEBIdR3DOXjaR2/gc9mivWYeO3W5Y
         Z8UVQ5fB0kIWfFDggAWRJB/akOt+1h1kkuYJsxtTFlfuCVPMDj7ZkXbLvUFPcu73UJf4
         jP9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617376; x=1799222176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtQOJkj1Ov59MTUOgonclLI9zPpbsUhrRJBGfRItj40=;
        b=vg9AIUU/J1PpRzDjAcN2UBpaLx9qPSll+DLrHYOaiUNu6VUARs5HMfMPzhLAX6R/AP
         e0XXOQ9lkYzdn0tOSZ+DhopGlSCXqUXlwym9kgTvo5aBr7+sgrOC64mKPwGlQfQcsC64
         o1fV+eGuInkRxX4RwB5QUaNFBgGaNXwzlM7GbJAsLLQGOnc4EN7J9M7dwPntuZcDl+lW
         IoVe2VZ9a2ZapR4JSBy1iDC5KK2SjFrID2NNdPr95OV7Tz1cHIV7l827wpOHYanoyl7b
         cWz/Od/7riA92dZqbrO+pFlWgwhXlXMz76SA1N3jRUf6EDf372RXkpnuUnDYldMknkQk
         PCyw==
X-Gm-Message-State: AB4q+uEJsZZOi0OKw5B9rOVbioR8TP0zQ8hQf7CooTneemtJoakjSdDA
	HOPO6TCrg5EPCxMk8OIXZX/qJV4bTY1nHL8z9hoZLIqnnrXyRFFnYw1+
X-Gm-Gg: AZFdTZc+JUNWE7srF1MosNwPQxFxqiuit9o9h114/4PJ1qfYBdbL91HP3GNVYW/VJW/
	uNykmhoptIBT1shvzFQeDH8c7igEl0Ko0onkrTWlzpu8VfYV005mN75FHjIMo/TNlwP3z1L7/B9
	cud9uLeYtLHzKB4v2DoABm19lCIXdez6aFTkeTt+OxJrPFFp29eFPP3j4l7ZlJR/ijIX+8fd4vK
	dpkq6/BzHSyTfb9WaUztuywXfM43XjFgu+Mg0hrpWItlDn3zoj+/bJnyulmoujt8lx+dF9um6ud
	x1bUxmB1frzXzclH1J9Bzm0v4Av6h0OqfFTRKKzEyU/AbpvJoAzMbWfK6CLy/uG6bomdcKtaGcs
	SERAc6ifYNp4Cz86uEZU45+brljjBe+swKRK534U67Lx0/QZzpm7Zd/X2JGGBYANYDinHCm19lg
	LIDXPlNcnFdEw1b+gP4XNwzKjM4VlY+Q0VkBNc9+amhQ66Y/1px9+hmwZsLx3GWiWnKMipmEb51
	5T2y3bhLUqSTmaBZTOyi6ESnwG5iIlSqRREL//Is1ZiCfv9WUIWN42hrHixo9GpkIJOCP80Kw5I
	1kXiZ9A2ghPF6gr1QjJ3BOL0w6W1jctlReT0QLxxKNTpnxWYvi1C1cuLtug=
X-Received: by 2002:a17:90b:384d:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3bbbbbce3d8mr19386316a91.63.1798617375705;
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm52549369a91.5.2026.12.29.23.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:56:15 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix double put in the glockfd iterator
Date: Wed, 30 Dec 2026 15:56:06 +0800
Message-Id: <20261230075606.274038-1-xyangxi5@gmail.com>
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

seq_read_iter() can stop filling its buffer with the glockfd iterator
already pointing at the next file. gfs2_glockfd_seq_stop() drops the
file and task references but leaves both pointers in the iterator.

On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
nonzero position. seq_read_iter() still calls ->stop(), dropping
the same references a second time. This can lead to a use-after-free.

Clear i->file and i->task after dropping their references.

Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index 21b71fe286b7..44bd37c5be8c 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 {
 	struct gfs2_glockfd_iter *i = seq->private;
 
-	if (i->file)
+	if (i->file) {
 		fput(i->file);
-	if (i->task)
+		i->file = NULL;
+	}
+	if (i->task) {
 		put_task_struct(i->task);
+		i->task = NULL;
+	}
 }
 
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
-- 
2.34.1

