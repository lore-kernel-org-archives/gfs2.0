Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572729;
	b=kIhjsG4FqdvYV7M9X+UsO9hCFbpOwLKK4cMKCD2sH/KGVly54yiLfYMRRWMZv4PuWoC/
	 YnbtkeWQlQmt764CKChSod6+MqgkOEcLXPuNwgzks4ZmSvtx3+KC55JPXwcVNf3UvvcA8
	 OLfFgldQWfCAOnswxa3t16YYSZZY8gVC4fJl4YjTpeFZxnMhOGJJFeqzQ5jORxWDCLJMR
	 94HZ28I3eSHsKr52D5FQwdHsxqRJpp5TLu5PyxK6LzZcrKwHWZDGYrmK7vKHcS3oINUtk
	 3FRd467WmErdEZy0Bnb5kofJwVl6ycCkcasGe+UHZ6l738/6Z0buncqWRw6KHN6nlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
	b=pOnedMoZbxeTXec1u5Zu3MMQ3E20c6gy20wv49LspKsS9vBUIp66XuNWU3iaxGT2Efol
	 q2GlBz6UocGj4bnMnE4ONUXOIumlHAO0BBJQJ4+5CBf8t88J0bkMSwSwz4foyybt9zvJ9
	 bLT4IlYI9Q9FmjJZJHfc9D4TWuR/O2hLE0zxncJ7G9HeyaqV/+zVAuJhO1S8FqO6rwdMe
	 2XkxBhPaEqJbnd28micPqINm4AywDZl79hC/FuN37h9jC5HPY86Z56mgsiftrhKQglWCm
	 YDABGRsXV9qiNQE9ue7/mNZiX6FnWV156GAQ0o/MbUKoiZk08mGe5L1LVVRk9LBtzpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyYmterC;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EF6606A32C
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 05:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EF6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyYmterC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so858078a12.3
        for <gfs2@lists.linux.dev>; Thu, 17 Dec 2026 21:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572728; x=1798177528; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
        b=VyYmterCUiQMe6/WQtKj4PCQGbfgfLEY3QuqftZ7/mY9LYljiT0Ab/H7wLtsYv93AX
         lkoVa0Ka7sHbNxWY6q6+6T1n5pyvud0BSWZ4b0Rt8IOrpq0xlvT2YbudzN0+H/dVE4WV
         H61x7F4a9JlVRE5kp2HUk5mnYSytYQSUdsBNdnzy42AKBAasrl0PJNb1pxTDJcZ/Nq6t
         CApMO7mR2oAZePcBuKAbRW1RICtCxTZIGRzHi/AdZ7U0PoQW6nnfmmcjzQZHIZvMnWW/
         z1rTrHBfnaEdfY8mypadlVxsfIbC30ykVEe0G8EDx14hWaUDpcuzIQF98x3PuqC0UWQO
         s2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572728; x=1798177528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=We5Cl+6c7ZamFdfsqDY8Cz+Pk7X0wqXuK5gY3q8eNBU=;
        b=w4X4heEfdC3+B1v03038lvTTb+NDQR7+u2mV7HRwK/Qh5oP4fg5jnYGUowL3TkfjhS
         JivrzSbH+tkBCsAJcsYB1f3cLNVnuCnE3G6CMdOe7IXuArmBcxr9QXxlfXRHAzGtGgVA
         Gzcimw/l9IgKYG5HplhaMNf71EUH058TVVg4Cc7HEpUyzgP5/2xG7FVChTuZVvisAUhn
         5mxNajlLnmYPz5y6+Lg/W3wdwbu+gHTyZM6xlYKp58hQYy0TeJ16XSyUASQtfBTa8edj
         t39VBTONoZWzU7pFDkoF6dnQmYO9O+M8f8hWQIXrG0DCB/UlmzF2DfgRpicIQAET5Q1i
         2M9g==
X-Forwarded-Encrypted: i=1; AL+hErEsXrW1OHqRyjAho0+9rZXZpCRGBZhO4Z4C1oBahHR7C1ycHz3B7+oH5EktxAkwJ4/AUQf4@lists.linux.dev
X-Gm-Message-State: AB4q+uFRSFMtoMRg++bha0929Cy42TyS668jMRLuyzYoCBPvTPzcbxLH
	TJdvJqHyYFtP8QpvYL7Dho3Og8DVTIP+SOxYXSP0t+85/a8zztQ2db5s
X-Gm-Gg: AZFdTZfMPGQ/TBMrNkxdFVNvz5NC0Kaw91aV65pI+fAXmF26AGImFWYQqQvaL1aWyqE
	+OpBCZ/uwGPLzwlaQcluAnO+2P9fh5k5KR+VwJUMoWWMyGpjq6cXT8gWXGpMJ97kE3fyMXEQ80m
	PYph/qjzRc/Hye2QP7Iq1jXCCYzlBfYrY4jrBGo9mKp0crQ3jIvzOSOivQVagNaJi8bh4gzeKhx
	f0blTMq2JeX/5yzeBHc3NKc4hs/hD0abFmPV8oYdINtnKpQckkXDbMzhYjwVoHnzLBUS/o3j24P
	3jL5muTHQY45RtdiyK3NIpNBg7P2iEXmnySZaHFVz4Tn/hbrJgPKORZYTmfa3GdaREmJNGh0CRG
	ECfP2+lB1VomktJmFlnnUk6JbnO7zC/HNk4AM0SE68p1dMxSa97OIBDSV/hW4XNxZSGFZuM+Ivs
	FBqyT8nyTq/Pe9BSf+yvSbfnFJr0TSku6dbK27qAREriRtzy0OYuOJ/oD9Gux6wzCAdu8DBb661
	WGzeE3czwfZ+B2nmAFtb6QkR2VGzcphooZF0uvBlaXJV4JMQ0m8kD3dbpQm0cvX2WzyDdJ9/Vhd
	rMaHk4Q1SoRzJ+pGU+1PoZ/8o7hYrd0fPkJ4bBt+isRY7UqV45LjFquLdPNI4TQ=
X-Received: by 2002:a05:6a21:e083:b0:423:7f9a:cfd6 with SMTP id adf61e73a8af0-429e8c9ca78mr4496848637.17.1797572727837;
        Thu, 17 Dec 2026 21:45:27 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b2f9sm7813076a12.23.2026.12.17.21.45.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:45:27 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>
Subject: [PATCH v3 0/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 13:45:18 +0800
Message-ID: <20261218054520.84792-1-r772577952@gmail.com>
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

- Patch 1 checks the inode hash table with find_inode_nowait() inside
  gfs2_alloc_blocks() before modifying a resource group bitmap, catching
  corrupt bitmaps that mark a live dinode block as GFS2_BLKST_FREE
  without touching the bitmap, and defers gfs2_cancel_delete_work(io_gl)
  and io_gl->gl_no_formal_ino assignment until after
  insert_inode_locked4() succeeds.
- Patch 2 checks no_formal_ino inside gfs2_inode_lookup()'s DT_UNKNOWN
  instantiation path before unlock_new_inode(), so a stale lookup (such
  as NFS file handle lookup) discards mismatched I_NEW inodes via
  iget_failed() instead of leaving stale inodes on the LRU.

Changes in v3:
- Split into a 2-patch series.
- Patch 1: Detect live cached dinodes in gfs2_alloc_blocks() via
  find_inode_nowait() before gfs2_alloc_extent() modifies the bitmap,
  failing via rgrp_error (-EIO) instead of checking after allocation.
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
 fs/gfs2/rgrp.c  | 35 ++++++++++++++++++++++++++++++++++-
 2 files changed, 47 insertions(+), 4 deletions(-)


base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

