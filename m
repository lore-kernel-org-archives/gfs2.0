Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582767;
	b=bpMdVwQlIi7eqcH4J1nzYk7qjjXLi3TuY9vVQwfV7bBzbna8xb22M4ZUXkJNmVmqXFqm
	 E4VfjaZk15xAbBulxaElBwzkRw8byHE7ToEE+s1OTtaeS5H9I825OsxnUoNMdsyRbNZad
	 2zD+JNAEFO2ZhBCeqL7VpR10nN2m0K+NAGizMSbE60EFpAupOmLIVc0+cMizPb2qELxz/
	 Sg8uIr513/uz/mJCwTxUV5dyVLDW1h8wKI9yfrKT3lY535tw9aklCsPChMqMVR88AyNte
	 rA5VbiBMcEoj7K8EVpVHqTMIyAK6bq2ADwUV3efOFgLKVYF12USYY+1pZRvC2sOtHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
	b=CDAN5/ZlZdO/ZzN4MF0q1aRixw4AQOlFm+t1GFsokgsOQnph3WZoU4MXTORExSpzzrr8
	 K31Mkjc4TVAX0al/6yjSO+4vZUkcEddb6KqF+S7wxd+8hz/WMSkWiWjAwB1DgsMpcaRR1
	 rUc9sPUgKZQdx25557FotwWNGFeOUtG/oMvzEb8xbe4AYx51AE8Po26kNKQZf2UUjH2lj
	 Rboh9Ifl+DtJ5XQ+OHVYbRSKcEzu5w8l1QAeuO+ci52haytAw/zKA+xj5sKfOlY+QcvVA
	 SNnfFlzT3b7Y4I/dHHlW/sHAb5Zz1QCp33I4gB4F3zHMhIvU3lXXtHgH21QMPj94vNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVAsQwgN;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD92606A337
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD92606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVAsQwgN
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so742989b3a.1
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 00:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582766; x=1798187566; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=DVAsQwgNwgR69jJivJAP/sy+ILPZ5Ls0fPUKDBhmtcGMjM7IXdXb2cuQfZvOYnWTpn
         1nhhZgyK5jIjYdMcUfzGmYh8YJ3RPysEfB7uySAPu7b2z4MDhw3uYZK4cXhvaNUQT/0n
         M24nAuI2rRSUxv6OBV/tJ9rc/MGiALTfIezQC2cgIuaUfIWbYVxehPnSRfCikVp6mblI
         A5YraG1VP9EyKXXX5TEiQhUkEeLr0XTEeaaJt8ze2wcUWyO+fvzQEkte472SryV13qR+
         6Tavo9bIpbnBvgYDO1caXvUPwBbiSwsZCA1aTvdp3mHtLuDP70V63BxuZVAuo71msmIb
         nx2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582766; x=1798187566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=fNVqAgDQPUBeaTu+lQT/xV0Vwx8MoBvDYUfDy4Bq/zZpTCrSkQWhO1gduGMKDaJlH6
         4eORUtJG0O9BXnBZUUMvoaJJdQdk0kGGlDrQlHd82HET+CpiIsknrZyQQzrKAn7ADYHj
         3utlwA0amFZdp/Wc0Ih4EecGfRreNlpLR2o7uUUBS/LvHvL2xDWoliQrgJHIBfOv5PNr
         J6D+cob+W+CtRVbM3Pzuyz7qoNZTGX+Q+DcvuDvkCavk2MT8tzDSDzVOIXPqZlohLaIK
         /NTyVIpbDehSUhXA40RzIWBaqdlITa3Q4n7wggSnALws0hTb1xMNv4fantPXeiNKLYAu
         R9aw==
X-Forwarded-Encrypted: i=1; AL+hErHvyRlXCxlwY1apzK9/J/7KXu/mKyRwjE9LzvA6HqsCYrOu2dBOh1bAOFb8KCcEq5vGzKwm@lists.linux.dev
X-Gm-Message-State: AB4q+uHl0H7g/7/ACiRGWtvmf3jNRmWiMiAs3k344uIqHiUUsiwdtqRp
	lvlFOyTZkGhpWggMIDSzcdaAI3PfvTUPgQykTiLhL3Wh5ppYK45k1d+S
X-Gm-Gg: AZFdTZf/PhncBemGZVoFdJc3SpNETAg1wCvs+fMZywuGThhEbJ4oE6g45W1XUF8NucF
	rbyZysU6VTb+zmR6KtYSXLMbv1ZYFXq6T5AfXyY4CYffhBWJYhK2AfRRMkdOrxSA+5f7FZ8yCMx
	tdBCqaJ/ldLDBw3IklaB/OPPLle9U1HTF08/Asg0ulHgwWXNMJIZRFWdQBuSO8Z3vHRrKz/HmE5
	K4C02pmDqhpDM2DFPzQ+jBOCgKdJSrc21dhZjy0lbhdf9fHmlE/xu4RM75r0r458WE/mUjt8Uwi
	wfheTccMl6gngzdlbmXpM/LIiFZuXHfW5ShosISjFmmJS8sEO/A18vBOvpqWVuTJ/Y9dNgo9D5G
	CqkzMaNl1tt5Y2Ps4IR1P/p+Iqja81ihgvVfq9DptR3FmiweuAsPgbYPb416uzS8hseMx0JB2dC
	GdfqQx4aYK3ptM8QOVshCF/i+dB04B1tOWp53qWGzd5cULkdPNYRZq5inS+ELx1Y+Sj4hcc2fR8
	ZKUtjLGKTaEEPXXm3aFZ4W3TubQVW/EtxJp2D4+bWZ+MOXzqTM90B6vp+G2MUMKCuIUhDRgB5Kt
	9IUUbsAAml7chBSPA6VejyaXC+rybov5C9qeu36KuTHTPY0Mmqh3heYtanywAC5C
X-Received: by 2002:a05:6a00:4f8e:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f2113266damr3790045b3a.60.1797582766261;
        Fri, 18 Dec 2026 00:32:46 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:45 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 16:32:32 +0800
Message-ID: <20261218083232.251194-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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

When gfs2_inode_lookup() instantiates a new inode with type DT_UNKNOWN,
it reads the on-disk dinode via gfs2_instantiate(), unlocks the inode,
and only then checks whether no_formal_ino matches:

		unlock_new_inode(inode);
	}

	if (no_formal_ino && ip->i_no_formal_ino &&
	    no_formal_ino != ip->i_no_formal_ino) {
		iput(inode);
		return ERR_PTR(-ESTALE);
	}

When a stale lookup (such as an NFS file handle lookup with a cold
glock LVB) hits a block whose on-disk dinode has a different
no_formal_ino and di_nlink != 0, unlocking before checking leaves that
unwanted inode hashed on the LRU after iput().

If this occurs while gfs2_create_inode() is creating a new inode at
that block before insert_inode_locked4(), the cached stale inode causes
-EBUSY retries.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched I_NEW inode is unhashed
before waking any concurrent waiters, while retaining the existing
post-unlock check for already-cached inodes.

Fixes: b8e12e3599ad ("gfs2: gfs2_inode_lookup cleanup")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index b8a06007e62e..bfa30b1fa06a 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *sb, unsigned int type,
 				glock_clear_object(gl, ip);
 				goto fail;
 			}
+			if (no_formal_ino && ip->i_no_formal_ino &&
+			    no_formal_ino != ip->i_no_formal_ino) {
+				error = -ESTALE;
+				glock_clear_object(gl, ip);
+				goto fail;
+			}
 		} else {
 			ip->i_no_formal_ino = no_formal_ino;
 			inode->i_mode = DT2IF(type);
-- 
2.43.0

