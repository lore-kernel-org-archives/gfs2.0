Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107639;
	b=iGq1Y5T9p+bam3JW30cxruL7R24rmjLXFUy80f8UHmajEsEsfpSG6NGAabDiHiJTqg5m
	 KCN6I4AyZAhNGxexMM+D+2nmSy+JhTf+lwKFJXmkdGUrO50vRs108fL/j6Htb6Il+51jO
	 awE7y69OdasmzdhM01/2P9su7VkXZt21MyRdb8yza02rqKpWFonXfCt9UlDr5l/Vmi3Qt
	 uqSmSwNRFBCULDFgVueTovXM9oSowqDouYCqfX7nHW22pc3ZqZwzUY2IsDynt/iiA+OQS
	 6IQNsY7yTtsD3Z1lrVSIl5xdSjhqFyQH8BOErsbxUsgl/nJI8cYDlIcp5Nfw2yahUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107639;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0tYN//EkO2p2YtL6IMnUc4NVVt3gQW7+zDlMCSB79AQ=;
	b=nKrBQDgj5RvQOeg7272W0lMo1/eKCyRYEuYgKnwg0mscq5mZ3kfZxSZ0fIfJwV5tOI30
	 edO7nLahIoLc1vmK+U/Dppr63Pa41za5+3uyWIF4XeK5/1ZhdMzaYBd6Ik9I6JbjwKYjj
	 VoCp8Gv5FUq+dcR5M7/1OOx7WhzBNhe/a871yOQd9eGIfTymUSqQFdr5iRmY9TGFcu8Yh
	 agDrjqlsKEh8KsZubzTFpEccfRZPxpgWLDiIYuggnjLQ1LdH7ATjEjQ69S9V3f9rFgs4P
	 jZj214/usRl5fSptgMZGffCExWCK2L12jPdroMEklHsATXQ9rtlHB7V/08XaBP+1wyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 089AC606A325
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzQ61X7zVcBK;
	Tue,  1 Dec 2026 14:47:14 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzN0ClzzVcBF;
	Tue,  1 Dec 2026 14:47:12 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id E29CB11815;
	Tue,  1 Dec 2026 14:47:07 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:04 +0800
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
Subject: [PATCH v5 02/10] vfs: add for_each_inode()
Date: Tue, 1 Dec 2026 14:46:31 +0800
Message-ID: <20261201064639.811114-3-huangsj@hygon.cn>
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

Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
reference on the next inode, dropping the lock and then working on the
inode.  That sequence is open coded in several places, each with its own
subtleties around the inode state checks and the reference count.

Add a caller-owned cursor wrapped in a cleanup class, so that the
iterator goes out of scope as soon as the loop ends:

	for_each_inode(inode, sb) {
		/* inode is referenced and unlocked here */
	}

A precondition is passed as the third argument and evaluated with both
sb->s_inode_list_lock and inode->i_lock held, before a reference is paid
for.  It sees the candidate in @inode and may use it, so it can depend on
state that is only valid while the inode is locked:

	for_each_inode(inode, sb, cond) {
		/* cond was true */
	}

The condition is expanded at the call site, so it can use the caller's
own variables without any context argument.

Dropping the previous inode's reference may sleep, so the walk cannot be
used from atomic context.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 include/linux/fs.h | 72 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77..383f41c022ec 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3664,12 +3664,84 @@ extern int vfs_fadvise(struct file *file, loff_t offset, loff_t len,
 		       int advice);
 extern int generic_fadvise(struct file *file, loff_t offset, loff_t len,
 			   int advice);
 
 int generic_atomic_write_valid(struct kiocb *iocb, struct iov_iter *iter);
 
+/* Caller-owned state for walking sb->s_inodes. */
+struct sb_inode_iter {
+	struct super_block	*sb;
+	struct inode		*cursor;	/* holds a reference */
+	bool			done;
+};
+
+static inline void sb_inode_iter_end(struct sb_inode_iter *iter)
+{
+	iput(iter->cursor);
+	iter->cursor = NULL;
+	iter->done = true;
+}
+
+static inline struct sb_inode_iter sb_inode_iter_init(struct super_block *sb)
+{
+	return (struct sb_inode_iter){ .sb = sb };
+}
+
+DEFINE_CLASS(sb_inode_iter, struct sb_inode_iter,
+	     sb_inode_iter_end(&_T),
+	     sb_inode_iter_init(sb),
+	     struct super_block *sb)
+
+#define __sb_inode_iter_step(iter, inode, cond)					\
+({										\
+	struct inode *__prev = (iter)->cursor;					\
+	struct super_block *__sb = (iter)->sb;					\
+	bool __found = false;							\
+										\
+	spin_lock(&__sb->s_inode_list_lock);					\
+	VFS_WARN_ON_ONCE(__prev && list_empty(&__prev->i_sb_list));		\
+	inode = list_prepare_entry(__prev, &__sb->s_inodes, i_sb_list);		\
+	list_for_each_entry_continue(inode, &__sb->s_inodes, i_sb_list) {	\
+		spin_lock(&inode->i_lock);					\
+		if ((inode_state_read(inode) &					\
+		     (I_NEW | I_FREEING | I_WILL_FREE)) ||			\
+		    !(cond)) {							\
+			spin_unlock(&inode->i_lock);				\
+			continue;						\
+		}								\
+		__iget(inode);							\
+		spin_unlock(&inode->i_lock);					\
+		__found = true;							\
+		break;								\
+	}									\
+	spin_unlock(&__sb->s_inode_list_lock);					\
+	(iter)->cursor = __found ? inode : NULL;				\
+	(iter)->done = !__found;						\
+	iput(__prev);								\
+	(iter)->cursor;								\
+})
+
+/*
+ * Walk the inodes of @sb.
+ * -- @inode is referenced and unlocked in the body.
+ * -- @cond, when given, is evaluated with sb->s_inode_list_lock and
+ *     inode->i_lock held, and before the reference is taken.
+ * -- Dropping the previous inode's reference may
+ *    sleep, so this cannot be used in atomic context.
+ */
+#define for_each_inode(...)	\
+	CONCATENATE(__for_each_inode_, COUNT_ARGS(__VA_ARGS__))(__VA_ARGS__)
+
+#define __for_each_inode_2(inode, sb)		\
+	for (CLASS(sb_inode_iter, __it)(sb);	\
+	     !__it.done && __sb_inode_iter_step(&__it, inode, true);)
+
+#define __for_each_inode_3(inode, sb, cond)	\
+	for (CLASS(sb_inode_iter, __it)(sb);	\
+	     !__it.done && __sb_inode_iter_step(&__it, inode, cond);)
+
 static inline bool extensible_ioctl_valid(unsigned int cmd_a,
 					  unsigned int cmd_b, size_t min_size)
 {
 	if (_IOC_DIR(cmd_a) != _IOC_DIR(cmd_b))
 		return false;
 	if (_IOC_TYPE(cmd_a) != _IOC_TYPE(cmd_b))
-- 
2.34.1


