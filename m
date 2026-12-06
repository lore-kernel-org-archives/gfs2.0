Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559224;
	b=KnIDlGNoyIsfDTIrWsu+IoL6LZYSVgeZRJ6RnTxH3ms9NNOxQtE6JXWLZf9dbeM65ovx
	 3CWG1Ndx8wUwp/DGZYeUvRwYMrmIrNCrkf645+sy8t7m7MfnOxURtlliuvuGgUJveaL70
	 OIp/KvMUMIBWlgJ4m5txs36xE9JXjkc00FB+TtJ/3iuQ1GO8gZ3J3s/TeV4jMh5+c+1xV
	 1UGTw+cBHo48IsRDrogK5bqeKhtV5tpTlo85Rj/9P9en85/wW1fV0t5ld+y+5bVZDIBl2
	 U7OI9TKoybYpCVZeUdaOA1TdvP1v8EvJrRh8fAsdC+6uio0ZxiZP8ddH++isquzjKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
	b=i14SrmGRzhK/HAdmTcbIdpmt6VYx5qK0odZ8/tfqKJDZmIYdvWEkvk7OugDl5KIpnC53
	 NYmEEQ82l/e477wVoyc8Z6IlurEgV+8vRio5K0zDr8QbB84EWbKYMvyVMzKuyaPOhl+Dv
	 DHXcNBN0bbamjx7VnDFZulSYrlux8ekNPCTKqC6i+LcDfHhSf7fkzury2NN47dY7ghnSv
	 H0GUTnEhyERWhmkxWXnV7yHiOnajeRoGA7F2I9yKh+G1z/9G7XAIjMUHnxoyV42IxbjG6
	 rMSEClsiQGH2yxW27KlAwZbHkFeORpgckwuh4UVsumNtsBYRzTcw9mnZwBOQrQqrd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZWo5NNN;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3C0606A31F
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZWo5NNN
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1068210b3a.3
        for <gfs2@lists.linux.dev>; Sun, 06 Dec 2026 04:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559223; x=1797164023; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=bZWo5NNNprtDDygbCX8tJq7nwuXPylOrTVZaO4vEOt/uFW1lWjGh3AQjCBx5aieT4J
         jS2v48XSVzUrh/TePGVd3S/ql6jEmeIVn62f5RyTkE0ca6sGF9tTDHUb8KgKdLMjBUVW
         e87S4mrlUTEfBxXe5xc8LiohBezFl3trQfYuvBk11KKoj6USsqcw9vC0mHQ5Hl4JwJA6
         u3+FMUUt5/TY3pkN+LTNmkbRQQ8OBgEquOYekR46ijjdDp4ptKs3RuZktaYVNyjOWn70
         1sSqq6cKUb+MLyRlZnfESNmlkfd+XDlH0ArWPtFSksDKRYwjEq9bd3pH4786i5rWuWaj
         yPuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559223; x=1797164023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/46iJqBsLYEFeImPrHDgyjYAnvKrNRTyRkOJKCAHHE=;
        b=P+J1a/9QZkVU6ZIASTf7qiA9Wq6xVlrrD8zW6+IhaymzwVI0FR3Ae4SV7dQFHOtgdL
         SPjvl/igTxDv1fRVvQsrcl0HuIzKrUZFMjfXT9A/PjfIHSTP3Yv9Sv3FZJRD7v7R1fNl
         /7LXjklqxCr8NIjPB/BWvAT/zAS0QZNVajArOX/22LjjjStdEyIB5zf3GU2gagYA/ZnB
         SXe3A2tv1l+HUrAdELTT6V9tJAyhm9yuEfWJMxCefYhmoyfQc/4dSEUBu5Qg27HuMUYv
         WJnIwgMqO4qCaUv14GFNitolqd72cyILB8pxe8QXwGP2TLlNiHdoh9WGjt0n1FHxa0mf
         TaTg==
X-Forwarded-Encrypted: i=1; AL+hErGjWf5EKPU1YQDa2Xsogk9p4cLXIdFmQhiGVko51fLOtsGsXqv4KWC5F+3Y1ewqgaF17Y+s@lists.linux.dev
X-Gm-Message-State: AB4q+uFz3fYc6PkS1TB13JDylyKJtOSexuoryZqwt7C3YkLBOhliSax2
	oDSwblRlSfqh2LHt/0Pzq+/0dQCjhP929v4T56U+i8KXgnkzPHwSRMigzgRGPg==
X-Gm-Gg: AZFdTZdkAFHIBPipocLxhuUl2CT/tpmrx9VlxIDxCZMhIMoFavfD+SgU18nj4dqiqJX
	2QvebGAram7PL8rTfK19K9t1YuoeYXi+vKgZ3x1uIwXOPrfmRUk+h+zEsTxgfFn6KDeX+tnlxK2
	VoxWdRdl0MmnDp2kHLWbHekp8NocVdnQSMG425RFFgxPifmY2jft7jZ7Bi/JqJdZrKmFnHLBCJh
	0Yey1nl3aBkNeMcLv1QbkUlVzWZwtugL7RgYjy3THylvTkjbUdcmCQkL8DwU8SuxHK0xYVCQx6W
	P8+zNhc7CdwoWryIoNIpk1TqSqftS72Eibfijq1xNZCVCzzjhdW0IFFgGIPZyz3l5fvH81aM9hp
	qyF9gNkPv6btw4FJEY5wKxX7koG+vf2iXME5vQiY4/fo2nxiqpnE1Hl7gjKMPy60xlnMkw+/Lbr
	+frRu1/ShUNG2QdOOZY1J1PvQuTZrriGFtBe2ru7qMpaheLASuEY95PNFk9GPFvQPW47VOXrnD4
	+uvNR2Bkef5A5oSdQQ6aFnHEsDU84ck5zQnm+p9t6lmcDslwuE8o7wm0ZswDFqmRXFoELdEH1ZK
	MFP1wAXqDiWNjveuCVtzd/K+Ye/En5MDT9k3M6O7mJM=
X-Received: by 2002:a17:90b:6c8:b0:3ac:a203:e092 with SMTP id 98e67ed59e1d1-3b5e054f7ffmr6331935a91.1.1796559223398;
        Sun, 06 Dec 2026 04:13:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm12173781a91.11.2026.12.06.04.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:13:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: validate quota inode mode and jdata flag at mount time
Date: Sun,  6 Dec 2026 20:13:33 +0800
Message-ID: <20261206121333.492868-1-r772577952@gmail.com>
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

GFS2 assigns gfs2_jdata_aops (buffer_head-backed folio->private) to
regular inodes with GFS2_DIF_JDATA set and gfs2_aops (iomap-backed
folio->private, storing struct iomap_folio_state *) otherwise.  The
quota writer gfs2_write_buf_to_page() assumes the hidden "quota" system
inode always uses buffer heads:

	bh = folio_buffers(folio);
	if (!bh)
		bh = create_empty_buffers(folio, bsize, 0);

During mount, init_inodes() looks up sdp->sd_quota_inode without
instantiating it or validating its on-disk mode and flags.  Since
commit 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and
writeback mode"), clearing GFS2_DIF_JDATA on the quota dinode makes
gfs2_set_aops() assign gfs2_aops instead of gfs2_jdata_aops.

During quota sync, gfs2_unstuffer_folio() queues the quota inode on
sd_log_ordered and gfs2_write_buf_to_page() attaches a buffer_head to
folio->private.  When do_sync() flushes the log, gfs2_ordered_write()
enters iomap_writepages() and iomap_clear_range_dirty(), casting that
buffer_head to struct iomap_folio_state and locking &ifs->state_lock.

Treating a buffer_head as a spinlock and dirty bitmap corrupts the
buffer_head and triggers BUG: spinlock bad magic (or a lockdep warning)
in iomap_clear_range_dirty().  Triggering this requires mounting a
crafted GFS2 image with quotas enabled (CAP_SYS_ADMIN) and performing
a quota-tracked write before unmount or quota sync.

Lock sdp->sd_quota_inode shared in init_inodes() so its on-disk mode
and flags are instantiated even when the directory entry carries DT_REG,
verify S_ISREG() and gfs2_is_jdata(), and reject corrupt images at
mount time with -EINVAL.

Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
Closes: https://lore.kernel.org/lkml/CANypQFa2=8_kKc4KpY=tAdaDq+p8TyL-wtEQPEfp2aewCXbTjQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..62375d367cce 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -837,6 +837,7 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 {
 	int error = 0;
 	struct inode *master = d_inode(sdp->sd_master_dir);
+	struct gfs2_holder q_gh;
 
 	if (undo)
 		goto fail_qinode;
@@ -862,6 +863,20 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 		fs_err(sdp, "can't get quota file inode: %d\n", error);
 		goto fail_rindex;
 	}
+	error = gfs2_glock_nq_init(gfs2_inode_glock(sdp->sd_quota_inode),
+				   LM_ST_SHARED, 0, &q_gh);
+	if (error) {
+		fs_err(sdp, "can't lock quota file inode: %d\n", error);
+		goto fail_qinode;
+	}
+	if (!S_ISREG(sdp->sd_quota_inode->i_mode) ||
+	    !gfs2_is_jdata(GFS2_I(sdp->sd_quota_inode))) {
+		fs_err(sdp, "corrupt quota file inode\n");
+		error = -EINVAL;
+	}
+	gfs2_glock_dq_uninit(&q_gh);
+	if (error)
+		goto fail_qinode;
 	/*
 	 * i_rwsem on quota files is special. Since this inode is hidden system
 	 * file, we are safe to define locking ourselves.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

