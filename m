Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060511;
	b=VbJoz121JAdUKanGXvWTHIyFlayZmIgaLh8vgwn4oK70XsQVZrb/Owobq0pFxYpFY/bA
	 fWUJ8T4foS2acZfpqqPRhTTC+Ccf7OJ2Xr0/bIM5SwOi1UC16ERZVSHW1ttQkisfa1kq9
	 I6zhHU0TYNEOC/o0FyLYXH5VnFy/66IX85qDdTtBoujgcB7/7Os/7/kwVtjI0z9qKbMHm
	 FB8I/BG9srdw88b2kBxk9whzVXZ8CMloA0oBvbA8CD8CbwT/n/CG9IrzsS04jSHiy0uzt
	 d4fPaDTHbR8hLU2EM85cS+hH1I8jQB4pNoTKc3Ap/pTjfZmZmmyLIqyalApnWjqihaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
	b=i8gf6Kh8bacxScc8czkEB9Q81XrmKudY121BFXuPbwA91LPabCd/0fcJ1lgfvhgSABrg
	 HQXA6Q9oy3tw7mMI7dRUyTA8rbuEay8s6yJkZheNbANd/7qgnkYV8oEmkGJlpDr467lr9
	 5vtOz8oZE+PzLEY9D7PK9pzw41hAtTtVFX2DFLSl1zZgOOnJAQwJGKAmWxdq/AaAcaZuO
	 D+9oUP7jtXDZjozVc3J4IdGkZ0It5Va1KUfjRifADwmKMAGA3Sr0kdN0cincHI7PhK/mZ
	 OZidrAsCnk4DsA6YdCndNg6FpOsJHLAH5hCwABe3wfBe05LMUpPFqGK5UCdx9GWSY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCF+qdBr;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D5E606A327
	for <gfs2@lists.linux.dev>; Mon, 30 Nov 2026 17:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCF+qdBr
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5669081b3a.1
        for <gfs2@lists.linux.dev>; Mon, 30 Nov 2026 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060509; x=1796665309; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
        b=CCF+qdBrnTqx1/M8JYl6J2A3Qbz5NOm5ty69GCpfOB7w7OKH5va7f1NL48xJmJl91V
         Spd0gd7paEM4EbDr1zObWPeXELbbiQbtlmVevYGrjikH73GD6z/9G4gL/vdq4L58gDnk
         Rft9sjFQMyWE4LmJn50llLMjckdEt+Qnfb0AASzgoJb34D+wzJtcEp7iul3uUvl5FvVW
         9Owyt0FBhqK0xBNOBXXxzoSwYIzQNnoYipoTeCIwtxHvu6jo/yByVW2pWP550DYixXT/
         BQAPyvp0YKe9tjEee2Zn733rywlGe/FulhHN4OBwVee92ARmHwOGQipfmv0QM0AiozFe
         6GRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060509; x=1796665309;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f6h62TE+23AsrhhG79hNJOuY0MhEwQSnuEDAUDvbTpw=;
        b=Gm6rtYLh8j6quJFu8Kxbga9YKjCDbX9hxUCOHVfVK7Q1iqLxYtRyHFyN5KZ58s9ujk
         vOPvT4YVDg6SVHOjtnyjISU+fqwDHCTmZOU8L7VO5LYiYboW8nFfgUjehsE9LUTT0Qqj
         9YLXlxaQcuw5boL2rbvkWu7mIh9LJF2ufARCOfjoPenGPe5lXP6aTOyIAifQwXf4sdrT
         2GOArI/2+mdR4hDUaAUZ0ohBHMfZEawkb4iZngTDiFe8dgc+VP+H94k9gr9WBDc0z2vM
         JfJNXqfTGMnQcGwDVEXf9gbQPqQsWKJda3oP13+vcTsIbD7zdGdQe5j7s/fUP+EmscWn
         Cpxw==
X-Gm-Message-State: APuU4Z8lfeW7SIx+EnCxvrEHPjwgLrhfHLtgUTWXSR3CPSFOZMctCNo/
	TSrvmI4jc4RENBq/9zi23IY9q+ZSa8BBn4Aey+AgFWBl8dpp/auxQsY2
X-Gm-Gg: AZFdTZdlgwqLNmww4qX9dwpqupw0C0SNsNUftnp2kkmbi37jQO5knUJVLPXU4OdOSF/
	7ccTRXO0/GNZaKAEvVRUnyGlOKnKNem6WzZOocGZx5L3nAuYG2nFTpS1lco9tbRqKu6oT58OqI3
	EaQjOLsVyvqc0aRBMdxvbxGIS56HT2FazMpgiHXgDEwsZ/+X7i8yuw18G+YVRXhgFkQZ+tpGgml
	gtxj1K3bTWBRNq1rk0/Msxmu+mghbP1oSVAYCkFFSM6Hgnw4piXmwVL4KMDmSaSLyW82YJDKsJF
	VCmLYeCv48rVMfQpsrVQJi3VS5Ryf1Qa3QM5PyfHTUKhHGJkHZWK2tgzzVBEc1VxXDoT/P7yOW0
	7jmpvESOyxfulBDNkys97Zz9E+XRRcThoUrQ47jAx9dmGjKeMFZ9YiTTKHEeAO176GP8I8A4STf
	sskBkJtiVMgfWYeyscN0wDeCKVyjn4vnsWWqKYHeNhtfBnfQye0foMXFmV3948rCtiXOr7iJfdo
	a82g7RDGLGzOAy8Toy1JJ18cUo2ju+m76E1D+Kw0yW4K4Fecpcfv9978Gemmi9ZMlCI28EGIuDI
	QCdmFbI4XA/eJDHdn08nrbG9xTcLbwsg0RWHQ479MOT0
X-Received: by 2002:a05:6a20:c70e:b0:3f1:456d:c018 with SMTP id adf61e73a8af0-4014b56458dmr35112680637.17.1796060508829;
        Mon, 30 Nov 2026 09:41:48 -0800 (PST)
Received: from localhost.localdomain ([61.255.248.240])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d03adafsm18846484a12.23.2026.11.30.09.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:41:48 -0800 (PST)
From: Song jeonghak <thdwjdgkr123@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Song jeonghak <thdwjdgkr123@gmail.com>,
	syzbot+70f4e455dee59ab40c80@syzkaller.appspotmail.com,
	Zheng Zheng <fengaojigui88@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: stop the slow statfs walk after one pass over the rgrps
Date: Tue,  1 Dec 2026 02:39:35 +0900
Message-ID: <20261130173935.226991-1-thdwjdgkr123@gmail.com>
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

gfs2_statfs_slow() stops queueing glock requests once
gfs2_rgrpd_get_next() returns NULL. Since the resource groups were
moved into an rbtree, gfs2_rgrpd_get_next() wraps around to the first
resource group instead, so with two or more of them the walk can
request the first resource group's glock again while still holding it:

  gfs2: fsid=vda.0: original: statfs_by_dentry+0x8a/0xe0
  gfs2: fsid=vda.0: new: statfs_by_dentry+0x8a/0xe0
  kernel BUG at fs/gfs2/glock.c:1490!

This path is used when mounting with statfs_quantum=0 or after setting
tune/statfs_slow in sysfs.

Remember the first resource group and stop when the walk returns to it,
as set_rgrp_preferences() already does.

Tested in QEMU with lock_nolock filesystems: before the change, one
statfs() after mounting with statfs_quantum=0 hit the BUG with 2, 9 and
63 resource groups and did not return with 64, 65 and 96; after it,
statfs() returns the same values as with the default mount.

Claude (Anthropic) was used to help with code analysis, testing and
review. The fix was written by the submitter.

Fixes: 7c9ca621137c ("GFS2: Use rbtree for resource groups and clean up bitmap buffer ref count scheme")
Reported-by: syzbot+70f4e455dee59ab40c80@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=70f4e455dee59ab40c80
Reported-by: Zheng Zheng <fengaojigui88@gmail.com>
Closes: https://lore.kernel.org/all/CAO-4RZ2nS7ToE6rJxbTJM7CXHVY84YL4zqysFZA7=UzYg3SB0g@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
---
Testing details: next-20261126 with lockdep in QEMU, lock_nolock
filesystems made with mkfs.gfs2 3.5.1 (-r 32), statfs() after mount.

                                        before         after
  2 rgrps, statfs_quantum=0             BUG (3 of 3)   ok (3 of 3)
  9 rgrps, statfs_quantum=0             BUG (3 of 3)   ok (3 of 3)
  9 rgrps, tune/statfs_slow=1           BUG (3 of 3)   ok (3 of 3)
  9 rgrps, remount,statfs_quantum=0     BUG            ok
  63 rgrps, statfs_quantum=0            BUG            ok
  64, 65 and 96 rgrps, statfs_quantum=0 no return      ok
                                        in ~78 s
  1 rgrp (rindex edited by hand)        ok             ok
  default mount                         ok             ok

The BUG stops at 63 resource groups: with 64 or more, the first pass
fills all 64 holder slots, and the first holder is released just
before the walk requests it again, so statfs() keeps going instead.

After the change, the values from the slow path match those from the
default mount, also after creating and deleting files and writing
40 MiB. No lockdep or other warnings were seen. Not tested with
lock_dlm.

Zheng, your report mentions that the reproducer depends on earlier
state; on next-20261126 a mount with statfs_quantum=0 (or writing 1 to
tune/statfs_slow) followed by one statfs() was enough.

 fs/gfs2/super.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 77a1f0a28e04..f1f687c43a99 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -884,6 +884,7 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 {
 	struct gfs2_rgrpd *rgd_next;
 	struct gfs2_holder *gha, *gh;
+	struct gfs2_rgrpd *rgd_first;
 	unsigned int slots = 64;
 	unsigned int x;
 	int done;
@@ -897,6 +898,7 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 		gfs2_holder_mark_uninitialized(gha + x);
 
 	rgd_next = gfs2_rgrpd_get_first(sdp);
+	rgd_first = rgd_next;
 
 	for (;;) {
 		done = 1;
@@ -928,6 +930,9 @@ static int gfs2_statfs_slow(struct gfs2_sbd *sdp, struct gfs2_statfs_change_host
 							   GL_ASYNC,
 							   gh);
 				rgd_next = gfs2_rgrpd_get_next(rgd_next);
+				/* gfs2_rgrpd_get_next() wraps around */
+				if (rgd_next == rgd_first)
+					rgd_next = NULL;
 				done = 0;
 			}
 
-- 
2.43.0

