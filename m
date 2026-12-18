Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582761;
	b=pbHakwn8mu70YeMlCOY877h1SbjbOOglSfOui5RT/+ZL06iEahC1dYt4buhxzcYCZa+J
	 iLETg4IZIAav7rkcxwoWQkNh727FjaZvj6v0oORcPGJ52wyGCmTwaW0KPQv8j/0NDGDqf
	 VLaQ6CSznTlTMSYU/uXBNJGtYBLj9aKTFxInWO7ow6/R2dC9K5A4+yPyYxo64vmJGTywQ
	 AaimLPIk94kdGUJ07CJV6bvN4VDZ52kUr6t5XTUNqLp8lSVUfj40UH9rGgfLW/WvdbeS5
	 x37pp5ruW6JhZe6V6B1VTk0d+wu4KMtIFIeyQLtT73+x9MRZxlOW1UAEokhbGyHXLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
	b=YVF6ELNZdZvAjb/TWpkngnggoQPxOsClSL8Bt2U7Mpyou08oE2Y2NYD+YO2iOPS7k1aS
	 h0wPKsLDJurXRHmtazYGlRBsMX8UQ/WXQ0OvTtvkY1sIkiRXo3o9+A5IM90d4HDM3Gynv
	 cmZ5ktCcOM2IRcqq1135UXtbKvVoQFyzhihS39DnPk6HL04kxK/Up/5Wjfje17px9EoC5
	 +r7iBX1FqIHxm6czO23SGCspUoiDjxBSEP11KXY1cq3I3hyhIPQiPdV5LNJNWNs1ltZiP
	 13/g3JcpDBqGYcuRZdldSDPhfsUDTZDLR34w9q1tNsFDtBge+prDfv/JwGCD6rVwukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYTg4ptv;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC59C606A32D
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC59C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYTg4ptv
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f156ce1844so852452b3a.1
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 00:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582760; x=1798187560; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
        b=dYTg4ptvPoNNJi9uDpAMkWLDP8gPWPTKYSoKan/8AVkePDBq91E0chXX6pzzRLlAXD
         5ulAHHkGzWZqO6Sa5uYdfaHt42lrsgtp9LU96Z5hcR4eqBJfwfePY8kHHxDdvGTZqknt
         8bQ2HjRe52m87Y6cTRuC9Zd+OIqXfzTpUqhbdIgB3Ym+qTtqNKK0dzPOkJCfSkaLkyIj
         H9wEpHT4Y6m6osNPhSecG4cPY9S1Q7WlvJsyUCAT+NT8mcrGjGya4/+OmSoqYC2Dczny
         tZoUUt/Y5jt+UIkujRXLpO5EzxZEcdWkLNUV/Qq7Lrte7NRYHOeqqje19I3E76WNObiM
         ZtWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582760; x=1798187560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHdlGvw2vo9mPdmBCefVrOXifkKGgxXrTQ+9hCOtfMY=;
        b=Vy7UqZ1kqqAv6h4+/wDG+Gfzyql6uW8JoWw1yARkxex0fLUhQs+/BBhp07jOiHrm93
         5lnWu8JA1Eb5LktfD+UAfZZHS8loDShvwQvh/L8ROoA1dEoenEJXM/gMedeuHSzPaCFE
         vVovuVM+viE8mKmYQYAs/P9frr9cgj6CBJ1AimIy5Jbq0wmXwRHCE4eDcKLU8GJrUMh9
         qQLny+PSuCGvvfTw1NLS5kJZ4idgL0jklh5ZbP8u4WV4kVepZoZPGf4Z8YmMqLW1T4WH
         SIbsJhQV7C/TRunrHUfQikDrUebHUkXVdyH67/okgnriF5dg3lnhLOOq0OnXfGsA/J9t
         DAdw==
X-Forwarded-Encrypted: i=1; AL+hErGI3lAZf/ojlnGBe9UNhFoYYUpFQJlEtK+b9o8oO63H3hvvb25ImWF6z81CZYgQxPT1gN2d@lists.linux.dev
X-Gm-Message-State: AB4q+uGxqvwngaotc3FU9fw4v7r9GMkiM8poCOE82GGp3rKTyn/JZrHE
	ToaavL/as1Tdovl/DNdOLhh7Zgm4d6JhgLgQQaYW0iKWc1+On6PfofLP
X-Gm-Gg: AZFdTZcUr3WoNNlfLGL5puIU7BTbCpmNVQ+6E3g7C3Jco+bNTVCS5Wxmz7RTjh3T7Wp
	0kFlPX6uiGFqtSd4AzXjwxfBxynrQu01ZY8IAFpzO8VhKwgOiQ3RBBqKd+xwy+U4PgrxjjLwOTW
	sTo/67qgcBRsvYgiO/dqSEEsl5ug1324Gx5BkqBuO8HP6qyXRYXCbx5LrqYpmz4T4lfE3AxUPbr
	GPgL8NRe9pNokGh72WoRhNfIUaGtXOl+8exRJhBqKaPrqt3bfpimKk32rQrrMcXB5p4bgBEMFNc
	ixL02ZKRmAvCVO0K7oV6wE11MhIlpjsbYCD/c3A5JtLxC+rrABWulYXv/1qMphzYe51B54GfIuj
	mCcigNmSpJzOpcVp/0bj15D3cfwSYQATYlmYHm1nhgUb15CIdEbVThyzfk8jnYud0zipT6Vw7iZ
	nkdzQqOL2GKjw5AeSLeGRLK/ylOOU01Ws7fwE/BM8zZPxFqy3GowIThrSlR6gnL7XNo1QMoetoT
	szC60h4PRiW+6gY9dW05p69KNpe9NKdbPtPD3paY+KUVCtCKoG7St+9Auh3t8Rr120v7AwoGi04
	9c8x5Le/DQqAnauPs9GpfhJIUhCNJgh7zmWp4kZfzXsTxE7ff3akm4i8twn+0dyV
X-Received: by 2002:a05:6a00:1825:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f210ee75abmr3659600b3a.32.1797582759792;
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v4 0/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 16:32:30 +0800
Message-ID: <20261218083232.251194-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes infinite -EBUSY retries in gfs2_create_inode() on
inode hash collisions:

- Patch 1 checks the inode hash table locklessly with find_inode_rcu()
  inside gfs2_alloc_blocks() before modifying a resource group bitmap,
  catching corrupt bitmaps that mark a live dinode block as
  GFS2_BLKST_FREE without touching the bitmap, and defers
  gfs2_cancel_delete_work(io_gl) and io_gl->gl_no_formal_ino assignment
  until after insert_inode_locked4() succeeds.
- Patch 2 checks no_formal_ino inside gfs2_inode_lookup()'s DT_UNKNOWN
  instantiation path before unlock_new_inode(), so a stale lookup
  discards mismatched I_NEW inodes via iget_failed() instead of leaving
  them hashed on the LRU.

Changes in v4:
- Patch 1: Switch gfs2_inode_in_cache() from find_inode_nowait() to
  lockless find_inode_rcu() under rcu_read_lock(), checking
  !inode_unhashed(inode) with i_state under inode->i_lock to stay safe
  against concurrent iget_failed().
- Patch 2: Narrow the commit message to clarify that it only avoids
  retaining mismatched I_NEW inodes in gfs2_inode_lookup().
- v3: https://lore.kernel.org/lkml/20261218054520.84792-1-r772577952@gmail.com/

Changes in v3:
- Split into a 2-patch series.
- Patch 1: Detect live cached dinodes in gfs2_alloc_blocks() before
  gfs2_alloc_extent() modifies the bitmap, failing via rgrp_error (-EIO)
  instead of checking after allocation.
- Patch 1: Drop ilookup5(), the 5-second timeout, -EBUSY create
  failures, and deferred ip->i_gl assignment in gfs2_create_inode().
- Patch 1: Defer gfs2_cancel_delete_work(io_gl) until after
  insert_inode_locked4() succeeds and add cond_resched() on retry.
- Patch 2: Discard mismatched I_NEW inodes in gfs2_inode_lookup() before
  unlock_new_inode().
- v2: https://lore.kernel.org/lkml/20261217181651.3636178-1-r772577952@gmail.com/

Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Use a boolean retry flag and sample the deadline before each attempt.
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

Jiaming Zhang (2):
  gfs2: avoid infinite retry on inode hash collision in
    gfs2_create_inode
  gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup

 fs/gfs2/inode.c | 16 +++++++++++++---
 fs/gfs2/rgrp.c  | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 48 insertions(+), 4 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

