Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181339;
	b=x5eTB726MFvp2q0VLUoUwaLbmWNX0ayA5Qtyvyp6ZMMqGXnw9ktmiEmTDeRDHvxF5A+R
	 onfzn8syjit+nuQ3q2mdLEmZYRAZJmLy7EFzG6iCUaBf7rgh6X1oPdqK6yc2TG1zCqEkq
	 GXCFdvRpmtY9lPbf1qYnJDdbdl34rZudM1cX3uA6tNS4gXcA+v8pQi4Rl8ur+qrlD7VEa
	 b0oYr9D9G/ccDNFU73sSNrgEEeMf+fx3JZaHLL1lPmaM0GM6tqv+A3azrllIuccnQ+xJq
	 HHhUUVzDUZJfQkNDmlvzoe10jt7UpWKgD9cyhnVahO/Wnvy2nfi56/xTNO/ZTDBZ9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=bnar4xpOvysEJ5ccLhk5UOBU5XUvS+QMXl3BvHSjfvQ1vo/ZnlWFY7fMcgbum48J4+Eu
	 WobeKlfHH55LbQBhvzhy1wmLg0tmz2x3jqwKy5X8jmksNQ+/Et2KYEZ2fURA0HrBDj8ng
	 GcjRUNhFJOji19lwUHISA78JcVZ1VOiKPI3etM2x4TfcyzTN1fyTi38bki68m7RLDVUfM
	 sYAfyEu6LCqkNyXkOU5sR33sL0ywb+qUrECSSgodIU1UN5BTwjsmRnzZrHtGo9SR1FCQR
	 Kry5uV5GGtssT1Huh9OcxdIKtBeTEwlVZPoAFzfOmkijSzgmlSMnubenvNvJxVcFFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBHkgCE3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B38A606A325
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B38A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBHkgCE3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso9681522f8f.1
        for <gfs2@lists.linux.dev>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=NBHkgCE3wIUPNjwiMesFwurXly7Eee2I1bD4DtXmxZu++F8JBF2sAltjUlX6FsRnLO
         9ESrJwqTz2pk8TbbhuKrwDmE6KN1q21djEzbAHkv2ReLR78yVgj2stdz5AEnJJSAHVFc
         F/UDIxpUMbR60oXC6YzkWcghDxmC/bOt7wk3npRv/b3I9B63kivHF0KUTsVqJggdhnZ2
         U8d6OmSikIYJcSxbx7dqNTHbm+dB/g+ei8nDwBNAxmirs95vwvasmtChPGeffVa90d4f
         DgZBb+8STy5o55Ql0iNkm1/2SKgDsr0Cuw7UlT1mNW6qZgyb4ja6HeGrwjW8odnr7phU
         B5yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=BpvIWZItnDHDADYpkxWpOg1u2sKsqWz50UTQqFrPE6Zf05v5sRGCbKMhjFDKHCltWb
         5V7YqrFyNPbV/O4oV121IsXvhG4Io4uFjcudNZSJ4MLBikInad8XChoX+iagpkUUuZhS
         HGxx3VtPl57ezA62Nd9lKjFEH6Funt3etFDaOZ5VwFRQSzu7RgzCBZueCc55jbBiAvHx
         wymBTMicdwNSFo7EtYqsfANI7vk41Ucf1XuvQHzrDzlrPgwox10WTWFpXMrUSoXLdBWm
         p/849OevXan0ObECJzMOTDpR+9hWONwL/OlZ3gNEn0IhENyvucY0PEAXgbNF9CUqtiEj
         L6rg==
X-Forwarded-Encrypted: i=1; AL+hErEr5B2YXXoy/kXq8qyqL/OhKGgA8T+uD6SqFkO8b+o+840gmyfBTIO2RtHMpwwJERCTnUEk@lists.linux.dev
X-Gm-Message-State: APuU4Z/IxTAQIeLi+b4rCZ57i+JInm1mD2Y7wa9PP5KXje2pWlo3YLFb
	K2ErK6Xkt+DSfJowyQM1wcEWxxhMevpZboD32erXodGxlchrNL3FWp4b
X-Gm-Gg: AZFdTZdGMFEa1s7brK6RTStJBLlF/NEitNZnLbXBzEZP6vhpzsKvn2tTNdmhZpeIVUT
	ruIvJphcYXJ1mjY6k5eU4whF4M+n74YXkoU7AtOPmTH6dJp0hCH4+OPF5aGc/mB/fs7ZNR+IuCI
	ZMxHXIHMyJNcBm9nR4gvhv+PBA/hqKwOj+12dL9uzKcowlx3hLwLrV5myXtR9vyhMdGbfib7/Lm
	1yqV1eG1BJAGoO+slMyFV/5y14+dt+5fZxbajYwBUDJeU/O+vF5+LWm7jwcRbRGOdLdNtWlSva5
	rq5d3RW1s5p3EyKBU5TUYp6pnjKGkOwmiD9/PAFOh6ZnOWAZR1E0ydDi9ly2JrFcFlycARR/T9k
	HdE+I/ylIk680sB1XoSbVY/AZ8a9KyA+GQuIuS6tBcUWNlKcr8md/lKe+xoJmmaL9/VzRhty46F
	KaD7O2JyuunOJDYbvlsHrWb6mRBzy2X0L/3v9kICQgT8jUB3kkkNu/QS//IOfaHYPMsT8vVnmzY
	8oI7BTA+4sDjfXXipAN0KdrvbQll/sJRdY3V2S1P08+qoAK4bXtjMIuytfK9pa6vgLMkAfL98Ti
	63kfJdtrebGnxk+1p1z6knZGLMdWey6izV8dWQ==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays

