Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827486;
	b=MBQisIx5g4CARy9cPsvAm8B0dmW+sMZnPiF7il1AwugKi/0MBqp6zWKb11VzKVKE52F9
	 HoL8/TCzYrw7ZX2Jy+HGYYA0Fgw5uEwDT4chMIsr71/miuQRJ09zFnyub1263mQqmoqLN
	 G6dy29NKE7sW23AqCoo7EZBr1jsIbryQOQprlJoBUKjJ7VmyCil7kytgGe03JT3YzLuwg
	 Sk5S29sFYFy5S1qvFgyZ/XxUFkGfWcltlZkfR02MqDBYIf+LVosM9n0P7Lv+WMMTR8+Z2
	 Ab06nolUUyio4iLtdBrWOlgoghJHRSAs3PDNFpMSEoUCrGv+Jb5+FKS4pBLNEPhNkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
	b=i7Cyf7MQ7cKahatRWOQ55GmW9sR3y3QT7DKdnPrP0StDygpefgsmrPxnhF4YfvRe2eDr
	 ENkBNBEq3dY4ofgusaEiAL5lNRziPQGEIL84eLf7WTw2iZRDzb1fKQGJNg+Oat0cemZYn
	 T2CmvIS4Gg6zKR4lxp7ytrnWpxpjZeqtkqhwfqY+lgRzs63zerYQMSa1/kbVlmSrrAp4t
	 bIgDG4aSAL6h18aCd1dvU+3XBvPnmmLZ7Zk7KBpKTBmqNb4M9pcPNsP6nxgePDYKjEtba
	 WDp2oYx9qrGILBIyG547xhec+DUyjvZYKySCNdVbRwCTMrqLgVi+nPl3SvgP0xNn1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNmrPihC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB675606A697
	for <gfs2@lists.linux.dev>; Fri,  1 Jan 2027 18:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB675606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNmrPihC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so8918755e9.3
        for <gfs2@lists.linux.dev>; Fri, 01 Jan 2027 10:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827483; x=1799432283; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
        b=fNmrPihCSsGhDcKJg7hsNF4vH/UZOAGO4fUTvBhVbCMYSEK5PypnIyALsd2YRzOLQK
         iodv/Pj5uvvdRPjSdLpGrz185Qj3DubDIRMbtBfl6rugL6QYfGEAeEKst93aOs88gqn6
         n5tGTL3r07k6TDF0XvTl1DXpYGaJPEu0ToypY2SgRbChuIfSUux9bGUBxFCBWa3jzNsp
         TthyAzAtlbmBNpQyYHoK8aP64GB+DsOAhgDAuuWYsaAQRvZtMg9T5cdK3AzO9RcgZ1N4
         EfWapiXz/ZbCZiaYHEtazzP2CRpZhss1rb4+auAIR/KZo13hz0WL4csmivNUC7omFqlY
         6ytg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827483; x=1799432283;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lB0jN/B113r9EovEcf43NdJws12fwJ8WnAeSVo+3rKg=;
        b=engKCjvYhhQJxyfyJUV1DKCvj1FwujVN1PMm1Cwo9JnXYUEe+mQ3zH0c0F8TOgmOdQ
         41SmjTZ+Ff1dbzY1lczJQVZMASbebUiAUk2TdDrPgxbpyPyjZYKxjQ8kUqeWPwhhnIKn
         hveD2jXNp898qge1VvV1QpQp0+K7upDBu1DJKAwGtKg2tKRASlz2huQMbp82SWvw7fUb
         o6DPeQtNteUiujvhoXoTScowpDihftAdMIRMMxDrXzAh7wWpYs0T+DIdD8okm/PvP4vG
         qRRxf3Up7qM6rLKJmJ/oe09b0u6YK5Ms5wfgQHy8Yw/Uio3kMF2LwVWdLVW0xDyrGN9V
         PQ+g==
X-Gm-Message-State: AB4q+uElDBM9CIdtm/tXM4GFmqEbY8+0soTiH2EiWjBakXHkkQracHZn
	z+b4dhrDun+VyPlSegsTwVe7tBUIsVP8cNUgpYpIls9LcrBfH4SETmPL
X-Gm-Gg: AZFdTZcNXC9g/CZwEOM7JD9ArtMRlDizqV9ZKG53IJeSG+o7qugRHVTNJjM0Odg/36a
	yLpGk8Cx+aNqv/X3V4DkwF2rTpmynyFWjUgjWHXKDeakZMkv3uhKzu9BEEidTWXa37SM0ddSH38
	vP3GCzeoZhZd51xXaMQRz6ofzjjzrHaLqi4LNYylJE1uGDQwmPPpA3L3F0nwSgc28o2Iu/pdp7T
	9Oi/blptL1Cjp9wuHGobKYf7ow7+lgkaaasz5TllCkDjmah0NWsUcf1qpK1nIj1FGHXaYaC8YJm
	8BIrRO05KhYM6ViDStQefR8otz1C555jkx8TmqMD47nHxTqbX/8kGDZlgJ6C5Mls6+Z3cELf9wi
	Y64wFsg/zqtXfz7mavrBrXFraCf9hSj6k1xD8aBr9GI5s2/mLP1vpnbGyR7cH1h9B3nw+iBAwCL
	2wznVpt0i1HJk95I+A2IYQsR7C3w2+Y7eZf2NqBXn7tFin4rdt7wJB0BiMcEJPf0pFFRqxvnE0f
	f0DpnHMSmdlmeHubrmUYYWYX671UxLJKyeYcKIbeFku3MNQDzQ7Cam10YseH3K7hl4nPG3dRO2r
	diDkQQg5ipSdd+ogF4Kkq6GBBJ+FfFJqrmVK7yZt/JDgqqlJstSwrOgv3QC2Gkk=
X-Received: by 2002:a05:600c:c107:b0:4bd:c0ee:2035 with SMTP id 5b1f17b1804b1-4bdcf8bdd54mr391546795e9.30.1798827483196;
        Fri, 01 Jan 2027 10:18:03 -0800 (PST)
Received: from ADRIAN-PC.lan ([171.22.87.31])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm845248955e9.1.2027.01.01.10.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:18:02 -0800 (PST)
From: =?UTF-8?q?Adri=C3=A1n=20Garc=C3=ADa=20Casado?= <adriangarciacasado42@gmail.com>
To: agruenba@redhat.com
Cc: gfs2@lists.linux.dev,
	cucdylandeng@gmail.com,
	aisec@cuc.edu.cn,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Adri=C3=A1n=20Garc=C3=ADa=20Casado?= <adriangarciacasado42@gmail.com>
Subject: [PATCH] gfs2: check buffer status after waiting in gfs2_meta_ra()
Date: Fri,  1 Jan 2027 19:17:55 +0100
Message-ID: <20270101181755.515322-1-adriangarciacasado42@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224080916.3325498-1-cucdylandeng@gmail.com>
References: <20261224080916.3325498-1-cucdylandeng@gmail.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gfs2_meta_ra() waits for the first buffer in the extent via
wait_on_buffer(first_bh) and returns it unconditionally without
checking whether the read succeeded or whether the filesystem has
been withdrawn.

After a failed read I/O (such as reading past end of device on a
loop device), callers receive a non-uptodate buffer_head containing
stale or uninitialized data. In gfs2_quota_init(), this leads to
mark_buffer_dirty() being called on a non-uptodate buffer (triggering
WARN_ON_ONCE(!buffer_uptodate(bh)) in fs/buffer.c) and stale quota
entries triggering the !qd->qd_change assertion in gfs2_qd_dispose().

Check gfs2_withdrawn(sdp) before reading and replace
wait_on_buffer(first_bh) with gfs2_meta_wait(sdp, first_bh),
matching gfs2_meta_read()'s error handling (calling gfs2_io_error_bh()
only when a transaction is active and TR_TOUCHED). On failure, drop
the buffer reference with brelse() and return NULL.

gfs2_quota_init() already sets error = -EIO and checks if (!bh).
Update the other two callers to handle a NULL return properly:
- gfs2_dir_read_data(): set error = -EIO and jump to fail to avoid
  dereferencing a NULL bh in gfs2_metatype_check().
- gfs2_replay_read_block(): return -EIO when !*bh (and return 0
  otherwise); all callers already propagate non-zero errors.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/gfs2/20261224080916.3325498-1-cucdylandeng@gmail.com/
Signed-off-by: Adrián García Casado <adriangarciacasado42@gmail.com>
---
Notes:
- Build-tested with W=1 on x86_64 defconfig (CONFIG_GFS2_FS=m); no new
  warnings in meta_io.o, dir.o or recovery.o.
- scripts/checkpatch.pl --strict reports 0 errors, 0 warnings, 0 checks.
- C=1 (sparse) was skipped by scripts/checker-valid.sh because Debian
  13's sparse 0.6.4-5 lacks support for __typeof_unqual__.
- Not runtime-tested against the syzkaller/loop0 reproducer.

 fs/gfs2/dir.c      |  4 ++++
 fs/gfs2/meta_io.c  | 10 ++++++++--
 fs/gfs2/recovery.c |  4 +++-
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
index 89a52b07a..553b33dcc 100644
--- a/fs/gfs2/dir.c
+++ b/fs/gfs2/dir.c
@@ -305,6 +305,10 @@ static int gfs2_dir_read_data(struct gfs2_inode *ip, __be64 *buf,
 				goto fail;
 			BUG_ON(extlen < 1);
 			bh = gfs2_meta_ra(gl, dblock, extlen);
+			if (!bh) {
+				error = -EIO;
+				goto fail;
+			}
 		} else {
 			error = gfs2_meta_read(gl, dblock, DIO_WAIT, 0, &bh);
 			if (error)
diff --git a/fs/gfs2/meta_io.c b/fs/gfs2/meta_io.c
index 63591a4be..faa6a2d13 100644
--- a/fs/gfs2/meta_io.c
+++ b/fs/gfs2/meta_io.c
@@ -473,7 +473,7 @@ int gfs2_meta_buffer(struct gfs2_inode *ip, u32 mtype, u64 num,
  * @dblock: the starting disk block
  * @extlen: the number of blocks in the extent
  *
- * returns: the first buffer in the extent
+ * returns: the first buffer in the extent, or NULL on error
  */
 
 struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
@@ -485,6 +485,9 @@ struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
 
 	BUG_ON(!extlen);
 
+	if (gfs2_withdrawn(sdp))
+		return NULL;
+
 	if (max_ra < 1)
 		max_ra = 1;
 	if (extlen > max_ra)
@@ -510,7 +513,10 @@ struct buffer_head *gfs2_meta_ra(struct gfs2_glock *gl, u64 dblock, u32 extlen)
 			goto out;
 	}
 
-	wait_on_buffer(first_bh);
+	if (unlikely(gfs2_meta_wait(sdp, first_bh))) {
+		brelse(first_bh);
+		return NULL;
+	}
 out:
 	return first_bh;
 }
diff --git a/fs/gfs2/recovery.c b/fs/gfs2/recovery.c
index 84db5bb7d..e9bba4b7f 100644
--- a/fs/gfs2/recovery.c
+++ b/fs/gfs2/recovery.c
@@ -49,8 +49,10 @@ int gfs2_replay_read_block(struct gfs2_jdesc *jd, unsigned int blk,
 	}
 
 	*bh = gfs2_meta_ra(gl, dblock, extlen);
+	if (!*bh)
+		return -EIO;
 
-	return error;
+	return 0;
 }
 
 int gfs2_revoke_add(struct gfs2_jdesc *jd, u64 blkno, unsigned int where)
-- 
2.47.3

