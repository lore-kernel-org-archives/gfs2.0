Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640532;
	b=F6crayM8ZXJx571H7uDtHuzWET8uocNfny3zuKrO0y4+8LGNJE83TvH94dQI/YlsaKhe
	 hBnw8MFfeHj7kPDre8BfLtqSexmFEzV7ZA8fyhyJpyh7JVyGxz5ez5c9VP4AqCdlB4q0Y
	 7GIWx9cknnOOhAIDAahcehH7yGlMW8joXriNHTvc5vAwsZLH5gEL6NmCWMr+VDb/Fl/ow
	 it3vtutf3Rfvl1INQN+OvAlfjcuP7n2ZAdIdkuzqnx26VcFTXcejJH3TB4pgZahMmBFFH
	 EJJTR8PJpkoR2z2/oXZlmZ9pBvJmPGlFZrWGIsOCVBc5GYO4yQku5SQ/FWjR1Z6/l7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
	b=e6epCtsBdzI4OC78Xh/QUGN0z8USV60qJp5tDL+lWwnlptVAHUHGGnSrPFz/M99cEcFR
	 OxQh31yHTwUHgDMhmokhrFZNXDlPeEva88Z2teTg+rRv3ONvonnPI04Fv+CkHgOlqUTgN
	 kKaNBiIp3gWHQMF6x+xkwfw3xjZkqOS68Y12V+bDJtWm1lpMy7ijPihkYpc/gKScUFF4E
	 4D/tLItvXTeLAIYaBJrKYrjGEBkRvFhvmznYJR4AcQ8TsBxAuDjSf2uCDIilqHEZICFzN
	 LgTgL+RZQIhV7wObOtjUndJkrlnfqYbm93v+qYxLBOdfrcNlP66+1P8aQ1BO8NNxfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnRubbhd;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFF3606A335
	for <gfs2@lists.linux.dev>; Wed, 30 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFF3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnRubbhd
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc751eddf25so5291446a12.3
        for <gfs2@lists.linux.dev>; Wed, 30 Dec 2026 06:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640531; x=1799245331; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=BnRubbhdmVuWC+u4+yVxMjSKHHa6XB8y4Fw3oTzYkt5Lc1ZBl8soX0B+5iyNLFMfIB
         ZgREg+/3cZu7j9R0Asdbs+bt+TkcXPtAILm6nkIhE8MvNWCnpSQNJO882kNEVheeEUy2
         to0t3Tj0+qq6slr67DjoNs0wqVvXttRClyzza4ZLqklgrFvYJ8zxG71aVmJbpa0HxuvA
         NpqzZTZvhHPuw7A27ZiXHPIpr2FstEt/4vNWgxkcqcYwD8u3qRrAbg7idMpj5GvbphFm
         NvP2/UWPx1QXxzOa8SPBYv2slryuxV4JOP+kzpideQfYiwGIp9EDpvI1KSeSK7d4phjE
         mQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640531; x=1799245331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWFBQluyrt0RbSleAkwI2PdOhKJDnzd5hxaAlXZVUw4=;
        b=SHHU0N/j8EC9G9QBcKMukaYu1u4BD8wl/e9BuykaGBG/odQXrZxzFllOpK5EscPOYX
         HcoSscAszvY81+hUnN926J0AKmHW/yLzJ03i5ZZbK3WQBZHZfROaaBsxK7oPO/aMH9Cl
         ntJBaCsV4Sqdn38jwNmKIpzd10WPBUV49f/ds24Orz8U1dQylbA/QONDwd8ALNaVwMGu
         HiblPoCPjCKn95PFu6FFZDealMg4LZYOxbtF879cX58AiVSdghaTfsV/jiPsOYBpehlU
         X4fInmeoygxiDa7TzK/IYncuClxfCvuaGkBY63+U7QOdJF5YUxAIJqwJO/mZrYOTYcmv
         7L/g==
X-Gm-Message-State: AB4q+uFChMV5VhJVJkwv7Lq/YJAYkE8zr3HubD1xcoIu6Pzbck+Y13DJ
	3nmO41WQZzdUuO18rHEo+PlmahAW4oliIXTcLDh75RiezRqnQEvcQdPw
X-Gm-Gg: AZFdTZcOie6e9ORpLJeDPzc2LxxrLUgdkxj75y4JB7dHxejcYTZPCgHGx2spj9/bjMy
	mE6Sz0sni0rnBUVpJgeGc+t+EWPgTf+Sda7lyJ4NWqSmKm4MD5+R6L8A6oMQW0NqbJsJ0yCVK59
	Tcm6ORWjz2w3qgdBfkHb42KGLNeTCPkokeZj8NHoyHCvMBPqO7ssV9Du1B2iO1V6W4Szyhhf9vP
	S+ypafFphCtts0aqxCbSo5aSIbDoVAX0TGThsV2I3t9ZkyxDc0ivFF7LN0o1iddKjrCxjsIsJe4
	CIdilGX2U6V/fllp1CTMgiGKJuhoD9iFSuhW6VLM+UCoXnr1tMgVIywd4Nk8yq/tXOdy8JXhHt7
	uMySRiZ2yEi8yNWpMxAzOLxHdv3VPJ1IuDhhibq8FDedYR1UPVMlZuVfs3Z9KCrbOcn13IqYjYU
	UbCr40ziKbaeTp0ca5niGXiCiXCpHrFYpsfYAp9bzMaZGeuRlvVIBwvhaSEJY9PVXrYRMCZ5tL3
	IsLqQh/d5emEtnuFy647yVf5rkQg1C/26nQAC3UZVNQeot6xdBOKZ/YpQ3wRespJ1yKIYESNWJq
	CuKu7B8/BcBU3RZ1LimznPTomYq6Xd7tvYqUYzKgVilATDUxD0yZcINJQkM=
X-Received: by 2002:a05:6a21:8a84:b0:42e:7dd0:12d2 with SMTP id adf61e73a8af0-430daddbcccmr29855529637.8.1798640530817;
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bfeacbf6sm361103a12.24.2026.12.30.06.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:22:10 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] gfs2: Fix invalid private_data access in glockfd
Date: Wed, 30 Dec 2026 22:22:05 +0800
Message-Id: <20261230142205.647388-1-xyangxi5@gmail.com>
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

gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
including O_PATH files, FIFOs, and device nodes. For those files,
file->private_data is NULL or does not point to a struct gfs2_file,
which can cause an oops in gfs2_glockfd_seq_show_flock():

  BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
  Read of size 8 at addr 0000000000000098 by task repro/73
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   kasan_report+0xe4/0x120
   gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
   seq_read_iter+0x29d/0x790
   seq_read+0x20a/0x280
   full_proxy_read+0x9e/0xd0
   vfs_read+0x141/0x570
   ksys_read+0xd2/0x170
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Check file->f_op before accessing file->private_data in
gfs2_glockfd_seq_show_flock().

Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 fs/gfs2/glock.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
index d22a088..eb44110 100644
--- a/fs/gfs2/glock.c
+++ b/fs/gfs2/glock.c
@@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
 static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
 					struct gfs2_glockfd_iter *i)
 {
-	struct gfs2_file *fp = i->file->private_data;
-	struct gfs2_holder *fl_gh = &fp->f_fl_gh;
+	struct gfs2_file *fp;
+	struct gfs2_holder *fl_gh;
 	struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
 
+	if (i->file->f_op != &gfs2_file_fops &&
+	    i->file->f_op != &gfs2_dir_fops)
+		return;
+
+	fp = i->file->private_data;
+	fl_gh = &fp->f_fl_gh;
+
 	if (!READ_ONCE(fl_gh->gh_gl))
 		return;
 
-- 
2.34.1


