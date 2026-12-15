Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322653;
	b=3pVsqeok5gG/uInaeIFWzRMJErSZkSeeRuGa8nHhsJMYXw7kKoQxXJdQrBSzuH125sSY
	 5jLlQEfjISW4Eo6bCviDEoVsPFd2qMN53Awqbzuz+rrFwQgGz9QtRnmaP+0z9W9wcsPIi
	 nQDgHGnqMFM2WT8XCrsiobfh8OybvvvvMGPI7Z2XaeIWhI7ybuObg2pr3lRbLIFl3ReCs
	 UiVkok+ze+LFfIQ+PNbSd2W+ygnw22STS8EWnempp8SCeUJYEz5J7cjVw7StmO5cRVi2Z
	 N0vKibrGhpyqGTS4T1d4ObuA62QrU00j5WOKf/N0il1sLAxhC0rbwHG19YhrdrpBnaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322653;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=skQQaTujBMMTPMQkCnM6bdU6NnnJwbrVffYQ5gmPeiA=;
	b=h46QdZQkigjMjyV9RUDfplESqj8fBqo76BVBR7FDwBQYRj6SelD+Kin/Im3SRYI49tSa
	 +Ei0wG+gE4ZPo9mrrgtbDm+cz1f3/U2et36YHsjCYEy6btn1SNEVtMbKZIBF1mqfyuccp
	 AukBwpw81EEYtczXLE+yUSodpDEmUeXXPSvqeSQosuR36auZh+TZk06hDQCxA01TNe4Vo
	 4bi72+ELpHN1N1g4OjvYcQMNs0J1kTM3FhE1tElqRbBF4pBRBbq7EitKASeBzOOAQna8B
	 JChjAaGyWUZq9MVkAx31avxJlM2jpQVfeL0XapxYOwSeJ2dovvn92vCupa3Wz2hDH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=NDdA8fky;
	arc=none smtp.remote-ip=93.77.172.64
Received: from forward100e.mail.yandex.net (forward100e.mail.yandex.net [93.77.172.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1F5606A31D
	for <gfs2@lists.linux.dev>; Tue, 15 Dec 2026 08:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=NDdA8fky
Received: from mail-nwsmtp-smtp-production-main-61 (mail-nwsmtp-smtp-production-main-61.yp-c.yandex.net)
	by forward100e.mail.yandex.net (postfix) with ESMTPS id F39ECC0060;
	Tue, 15 Dec 2026 11:17:20 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-61 with ESMTPSA id IHTLpRDZxSw0-9KP0s8nf;
	Tue, 15 Dec 2026 11:17:20 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797322640; bh=skQQaTujBMMTPMQkCnM6bdU6NnnJwbrVffYQ5gmPeiA=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=NDdA8fky6hOTmml3yUT7t1NxZblH+q3Abchw2TME5qOeGVjPBfy0+pdNeTaA29ypn
	 eqK3NFe5GtQ6+UtUcQzGkRT6dvGhCXk22ab5i2eDHd5FlwLDW2xp3EDKgcfXBy0Qes
	 gRwpWSWQXv/LNRWFEZWHx2TVK4YRNJPtPEQnznqE=
Authentication-Results: mail-nwsmtp-smtp-production-main-61; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	lvc-project@linuxtesting.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] gfs2: fix memory leak triggered by fsconfig()
Date: Tue, 15 Dec 2026 11:17:17 +0300
Message-ID: <20261215081717.1779893-1-dmantipov@yandex.ru>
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

Local fuzzing of 6.12.120 has reported the following memory leak:

unreferenced object 0xffff888110830000 (size 8192):
  comm "syz.0.17", pid 10391, jiffies 4294968487
  hex dump (first 32 bytes):
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 0):
    kmemleak_alloc_recursive include/linux/kmemleak.h:43 [inline]
    slab_post_alloc_hook mm/slub.c:4186 [inline]
    slab_alloc_node mm/slub.c:4231 [inline]
    __do_kmalloc_node mm/slub.c:4365 [inline]
    __kmalloc_noprof+0x1e1/0x3e0 mm/slub.c:4378
    kmalloc_noprof include/linux/slab.h:920 [inline]
    kzalloc_noprof include/linux/slab.h:1151 [inline]
    gfs2_quota_init+0x20d/0x1360 fs/gfs2/quota.c:1426
    gfs2_make_fs_rw+0x2ee/0x430 fs/gfs2/super.c:159
    gfs2_reconfigure+0x5bf/0xaf0 fs/gfs2/ops_fstype.c:1599
    reconfigure_super+0x22a/0x8c0 fs/super.c:1085
    vfs_cmd_reconfigure fs/fsopen.c:271 [inline]
    vfs_fsconfig_locked+0x16d/0x330 fs/fsopen.c:300
    __do_sys_fsconfig fs/fsopen.c:481 [inline]
    __se_sys_fsconfig+0x64b/0x740 fs/fsopen.c:353
    do_syscall_x64 arch/x86/entry/common.c:47 [inline]
    do_syscall_64+0xbe/0x1a0 arch/x86/entry/common.c:78
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

On a read-only filesystem, the reproducer basically does:

fd = fspick(AT_FDCWD, [mount point], (FSPICK_SYMLINK_NOFOLLOW |
                                      FSPICK_NO_AUTOMOUNT |
                                      FSPICK_EMPTY_PATH));
fsconfig(fd, FSCONFIG_CMD_RECONFIGURE, NULL, NULL, 0);

Tracing this down to gfs2_reconfigure(), sb->s_flags has SB_RDONLY
bit set but fc->sb_flags hasn't. So each call to fsconfig() issues
gfs2_make_fs_rw(), where gfs2_quota_init() allocates new quota
bitmap, blindly overwriting an old one if any. To avoid this, tweak
gfs2_reconfigure() to perform read-only status change only if it
was actually requested via passed context in 'fc_flags_mask', just
following the same logic in reconfigure_super().

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 fs/gfs2/ops_fstype.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..baf9b0c52782 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1588,7 +1588,8 @@ static int gfs2_reconfigure(struct fs_context *fc)
 	if (oldargs->ar_spectator)
 		fc->sb_flags |= SB_RDONLY;
 
-	if ((sb->s_flags ^ fc->sb_flags) & SB_RDONLY) {
+	if ((fc->sb_flags_mask & SB_RDONLY) &&
+	    ((sb->s_flags ^ fc->sb_flags) & SB_RDONLY)) {
 		if (fc->sb_flags & SB_RDONLY) {
 			gfs2_make_fs_ro(sdp);
 		} else {
-- 
2.56.1

