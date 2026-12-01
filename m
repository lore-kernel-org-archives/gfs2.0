Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107629;
	b=iRo/v4WG3T8QzHmxn6LkPaT9i2GHdqot7fNGdSR5w5LgpoPtZYfaV44i5dm1XI7BiDXE
	 14x1FmX0a2GHo/F3uo3IQxvbF+v9MYSepeeDRPTFa3AXNSJu1h2LAVZvZTP+QqNCVcu9Y
	 EsdSl1OMJex67BTrkV+e6rtIx+d2iFEQbHb83OYtxGDyXMzEEQCpTb2nY8PxGGe8wpDeI
	 2GOBpYoP56Zl8Ods09OXYfMsr8RLpvX+tBom8gURNygk9YVF//OnDHKuiMn9og+yteXtP
	 4+YknHSqc10mlG6n/BoFZe8k2YBBQogV4Z3AU/loQutZD+KyBGsIMNfZKedLQv4ShBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107629;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ifL/A3LXXi9Ddu0sl3SuAylnVjZi+0X11rPbIvJ+iQI=;
	b=aVwrl9qUrX9Al43jlHaiL9ftxNlb7PYOpXWO1uCy6L8OXZUDbQzmoop+hVSvw53GOn3a
	 AM49NkGSZq1qiKyMJaOjynp2pDDmglpEaRzsG5Nr8eYqvaRj3MaqFKlpdwUfONn0pr/bd
	 XyeUzCOTXsT9x4x2+0cVeHpmD0b6TQt96UvQGPJw2A60zBmREW45yHh9jP0TQcoRWWa+n
	 FCat/ikHnT0ShA9qu6Yrm2z7idOMqQCSzvsXL6qXaVXcoHvjMn3JWjNU9H7eRnp4OtmGt
	 XqgJfJ8rr0nBf1W+HfGA3gyLS6LpQfuhNX++3MusWbav1eie6mvNyUPc8Q4lvc2FnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91CF8606A334
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CF8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzF61HSzVhfS;
	Tue,  1 Dec 2026 14:47:05 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzC58x9zVcB9;
	Tue,  1 Dec 2026 14:47:03 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 8B68B327E0C6;
	Tue,  1 Dec 2026 14:45:41 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:46:56 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>, <jack@suse.cz>,
	<hch@infradead.org>, <agruenba@redhat.com>, <axboe@kernel.dk>
CC: <gnoack@google.com>, <paul@paul-moore.com>, <jmorris@namei.org>,
	<serge@hallyn.com>, <legion@kernel.org>, <aleksa@amutable.com>,
	<libaokun@linux.alibaba.com>, <ebiggers@kernel.org>, <djwong@kernel.org>,
	<sandeen@redhat.com>, <zhongyuan@hygon.cn>, <fangbaoshun@hygon.cn>,
	<yingzhiwei@hygon.cn>, <wujianyong@hygon.cn>, <shijie8@gmail.com>,
	<wangfengyu@hygon.cn>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-block@vger.kernel.org>,
	<gfs2@lists.linux.dev>, Huang Shijie <huangsj@hygon.cn>
Subject: [PATCH v5 01/10] jffs2: rename the local for_each_inode() macro
Date: Tue, 1 Dec 2026 14:46:30 +0800
Message-ID: <20261201064639.811114-2-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201064639.811114-1-huangsj@hygon.cn>
References: <20261201064639.811114-1-huangsj@hygon.cn>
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
Content-Type: text/plain
X-ClientProxiedBy: cncheex06.Hygon.cn (172.23.18.116) To cncheex04.Hygon.cn
 (172.23.18.114)

A generic for_each_inode() will be added to fs.h which will
collide with it.

Rename the jffs2 one firstly, so that the generic macro can
be introduced without touching this file again.

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/jffs2/build.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/jffs2/build.c b/fs/jffs2/build.c
index 6ae9d6fefb86..0b21c79b0353 100644
--- a/fs/jffs2/build.c
+++ b/fs/jffs2/build.c
@@ -40,13 +40,13 @@ next_inode(int *i, struct jffs2_inode_cache *ic, struct jffs2_sb_info *c)
 	if (ic->next)
 		return ic->next;
 	(*i)++;
 	return first_inode_chain(i, c);
 }
 
-#define for_each_inode(i, c, ic)			\
+#define for_each_jffs2_inode(i, c, ic)			\
 	for (i = 0, ic = first_inode_chain(&i, (c));	\
 	     ic;					\
 	     ic = next_inode(&i, ic, (c)))
 
 
 static void jffs2_build_inode_pass1(struct jffs2_sb_info *c,
@@ -117,13 +117,13 @@ static int jffs2_build_filesystem(struct jffs2_sb_info *c)
 	dbg_fsbuild("scanned flash completely\n");
 	jffs2_dbg_dump_block_lists_nolock(c);
 
 	dbg_fsbuild("pass 1 starting\n");
 	c->flags |= JFFS2_SB_FLAG_BUILDING;
 	/* Now scan the directory tree, increasing nlink according to every dirent found. */
-	for_each_inode(i, c, ic) {
+	for_each_jffs2_inode(i, c, ic) {
 		if (ic->scan_dents) {
 			jffs2_build_inode_pass1(c, ic, &dir_hardlinks);
 			cond_resched();
 		}
 	}
 
@@ -133,13 +133,13 @@ static int jffs2_build_filesystem(struct jffs2_sb_info *c)
 	   they were directories, then decrement the nlink of their
 	   children too, and repeat the scan. As that's going to be
 	   a fairly uncommon occurrence, it's not so evil to do it this
 	   way. Recursion bad. */
 	dbg_fsbuild("pass 2 starting\n");
 
-	for_each_inode(i, c, ic) {
+	for_each_jffs2_inode(i, c, ic) {
 		if (ic->pino_nlink)
 			continue;
 
 		jffs2_build_remove_unlinked_inode(c, ic, &dead_fds);
 		cond_resched();
 	}
@@ -164,21 +164,21 @@ static int jffs2_build_filesystem(struct jffs2_sb_info *c)
 		 * they are gone now because some of the links were from
 		 * dead directories which still had some old dirents lying
 		 * around and not yet garbage-collected, but which have
 		 * been discarded above. So clear the pino_nlink field
 		 * in each directory, so that the final scan below can
 		 * print appropriate warnings. */
-		for_each_inode(i, c, ic) {
+		for_each_jffs2_inode(i, c, ic) {
 			if (ic->flags & INO_FLAGS_IS_DIR)
 				ic->pino_nlink = 0;
 		}
 	}
 	dbg_fsbuild("freeing temporary data structures\n");
 
 	/* Finally, we can scan again and free the dirent structs */
-	for_each_inode(i, c, ic) {
+	for_each_jffs2_inode(i, c, ic) {
 		while(ic->scan_dents) {
 			fd = ic->scan_dents;
 			ic->scan_dents = fd->next;
 			/* We do use the pino_nlink field to count nlink of
 			 * directories during fs build, so set it to the
 			 * parent ino# now. Now that there's hopefully only
@@ -223,13 +223,13 @@ static int jffs2_build_filesystem(struct jffs2_sb_info *c)
 	jffs2_rotate_lists(c);
 
 	ret = 0;
 
 exit:
 	if (ret) {
-		for_each_inode(i, c, ic) {
+		for_each_jffs2_inode(i, c, ic) {
 			while(ic->scan_dents) {
 				fd = ic->scan_dents;
 				ic->scan_dents = fd->next;
 				jffs2_free_full_dirent(fd);
 			}
 		}
-- 
2.34.1


