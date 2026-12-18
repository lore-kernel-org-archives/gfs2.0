Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572735;
	b=cl9HzxDBgcdPd9RNa0qd/GhfQy+mSm4JzOyRCn/se+vA5GTb50K/wcTxYMXF2f/fWM1b
	 BLoGews6R4t51LaNOxHzFsb1c9eSkfEGTlYxDbC2JDpwYImWbQoT6UUEmOTg/m47kCQMh
	 7kVBXKbXP4d9qeNE+Sk1wdgWJv7km9z+8JG/ASnWDaGBGggpCpytwofb9pb4tAk6u8Rkk
	 iq54NqxkM553i71XEewqfuxH3c7xaCIARZsy+8SSVFvNLLf5x8AK46yTbwgNdvqah/Yqn
	 u/n6G0UB9lw9jvKGGSbj7HOB1g/odSey0L94HUN3nVi3stqrRhwXifFWZyj2bDmqy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
	b=I8lQVhcxbtTcHbj+0QnNIZeSu5qKtkXN54bR/+n/jxuZYqPB/izG2ZMJa1QXmiXmJ2tC
	 xaF1pNvmvI4jM2TV51YrIqPORLBR4zHbeW3PPE9NVm29JqQfTfnLDr0Pkh9Yod860oNTA
	 xAv/EvlceCD/dT8f4CuHr6fqBZNGPcUOix5688sr+YNnTcT3WIOtoKRB9ghyy8m9kym+Y
	 BhBWSjg/TC/2j+d431kezR1V8EzQjO8BZJEYJdz50LUpo9WS2MBzGbLESXrlbMGgbFjy6
	 sjy1pVJPo8zj25pKsEEjU4DvfzSGQV4UOgi3/Z+FT9wjuhbvSK4fXsfKimDu3DpiPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQ43RGX0;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A43C606A33C
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 05:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A43C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQ43RGX0
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so465635a12.0
        for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 21:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572735; x=1798177535; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=tQ43RGX0lPpgjYmvvzwzxqWYHCZQnoT8dvO6PnQZvSOxtafa7etbmT4RZZSo6xzuKK
         AwAmJinOFVPrvZrYyfe7XISM7e9bqdcqF2NUcHDIm8M1qY3NStjk7wC/ZbcKg9g44hWW
         K63qs7Dr60O/O67+vYiR5w1Xozp1ueRLVJzyeEPxZVsiC8HU6asusW7WvNYBkUDxCq10
         IDDqDm7kycmOdfkwD6DnYZMplSV04N2VYKpnJMMFn/awoJ4P36xGMIyUR9m8f6qGhQZ1
         JfZOvlsNLxtrFHSlMAVZL0xqEjN7w4dhz7Rycte08Vq71Zsj46HIDP9RMy5NtOCkdEOK
         +amQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572735; x=1798177535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=do0sWWUCJKXbxAFXnZSLnQckwGNdq8gATjO3kAeeavI=;
        b=ZapvobrK603UZwjm8jv2dCgZU56fRjdn8cPYAY4ss59oMBfumiYXaGJ9SinFAkowki
         f15U+isqfXNxLz3geMhWlOnqVSzhFA8o7qMqwO2x9cwEDtIHC/daWBJ8aTaZ9XgHho9s
         I+yNIrJFWH1jFmR9azNFfH4a2JibHm27Fwd99/fJ7P2CgCLPQHY+CyxL3+lZMlGRNE7V
         R39NRXgQ1VW2Ywp9p/GjPHLeBD16odqY67LWu4buBe6tZvL3fBcIc6Hh2/VCAAH6hs1w
         M1AB7s8OCeCjJbV/AkcOEFXXjFhQxSBvZfCee8+PSgYnD2UlLVEeA+j5LrqKhb1Vdhlf
         wZvg==
X-Forwarded-Encrypted: i=1; AL+hErF7bo+xRmRM9D9udIjBTqWJaIai6Tw07cbKkGKtZx7qs/fbkkhI7iGKw19frwVcvODUaw5L@lists.linux.dev
X-Gm-Message-State: AB4q+uFC7HWCXk1XFMSGVGrUjdb4UebUK3hXR0jTf6xSk++LkvMNFRhs
	r75NK0/TijC9/ZmDMXgrZhOfHHjvBdcxxE8toV8NpSrz9vE63SYBoxBw
X-Gm-Gg: AZFdTZddpZcOMBKGKGNh7D5GXBhkXeJkVCI1XShAbidjBNxaDf4Ao7pLhUnQUwEm+h5
	mwwIGwB2CMBWhgQYKBzFTdBRGfpgS3nTFkrXdcwAwNE6yrvQhcQffnaOo3V+2pWLMgKmmIMbkad
	TkqrTkxv1V0Cdl/Z6TCfM9Sn46DjwUzKiPKlRxoaT7HcdN5oVUk3Z2G2UKT3NH1k198qibq3AMP
	NV6T14Yy4WCVq77wUK1Ih2Hb3Z3NBla4Y+Z40fcL+V+aP0lWibevT0Y73pyRJJmaNb0gEjtYMKa
	GK3U9SCiJJsa8wEgo5dgvON9EYnOjsX3hdJv1L7hdGwaZ39ux10kLgouuwc/Wnv/Iq4+5ZIvCUr
	YV1h1XB1LHEp/tbIx7pDNSRxWA7tbtAjsHeperwFR7doeJ6x91VZC34cRTVz8K1CE5zAnJxu4E/
	1oWKBRr51Uutz3SqagUPOzgrPRCpHZq0N+LnFyt58c935u0dwIIC8hiW4WeZJ/lmU/+3qPTn4UF
	2mNR6BzBB1+heWv2Ln1YNH0kVAK21JGHyajTiQMy7KmVknWyRUiVnDeFfmZLiltyaK+3ZaHIWrQ
	o1kq4RhqQvCCfor66ppwCjhhIi4iKPOhMwAg8SiT5ug69r7oHmKJXvfxMHcmFQ8f
X-Received: by 2002:a05:6372:4582:b0:423:116b:9e70 with SMTP id adf61e73a8af0-429e9d9b5d9mr4440162637.33.1797572734593;
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 13:45:20 +0800
Message-ID: <20261218054520.84792-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218054520.84792-1-r772577952@gmail.com>
References: <20261218054520.84792-1-r772577952@gmail.com>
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

When gfs2_create_inode() allocates a freed block, alloc_dinode() marks
the block GFS2_BLKST_DINODE and drops the resource group glock before
inserting the new inode or overwriting the block.  Because
gfs2_free_di() wipes unflushed journal metadata via gfs2_journal_wipe(),
the block can still hold a stale dinode with di_nlink != 0 on disk.

If a stale lookup (such as an NFS file handle lookup with a cold glock
LVB) races into that window, it unlocks the stale inode and calls
iput().  Since i_nlink != 0, the stale inode stays hashed on the LRU
and forces gfs2_create_inode()'s insert_inode_locked4() into an
infinite -EBUSY retry loop on a healthy filesystem.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched inode is unhashed before
waking any concurrent creator.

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

