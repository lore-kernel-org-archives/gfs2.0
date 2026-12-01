Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107699;
	b=VjreN8tt6SJsWjX4ZjrAZ433Zwh/4znZBuLggGcOVA3nTdU2czsoiA10k6/YsnFoK3M7
	 zzP4s0F0snDu3pAxh7LJIOWE0JzgUdgD96j82emlVMHA/VbKYXjwSJvJkTyrsBLIdPqTh
	 DLiSACjcqEtiZ0qm/NTWPTdBgSpOLjpOS6559s/Vo7rh7+7ar7/azTPIh5II13d59zpY4
	 acwrxXVyjNkCTVdjCFpzDY0s/GZLa8FwC7bkQnEYUpRRzKIEeAXsg642iUUQ37zLXbBN4
	 w6VtPAZRkxL+UTikNCF1s7g2hSHUZThur3EQt4BEXdKhTYZl8ZQQiV/kF/SNwCl+plw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107699;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lEdg1ahJHm2JLkn5AtqK/AK+hgyGQobaNwK/9Pj3ScM=;
	b=fvTIAgSK0bLPONqhPGN5OUj+FzFhjGyb9nQII8ezzD4OOLPX6v4vNXN6FiRJvFzyj+sP
	 8XN7DfoXumFwzsq7pavJvg6ACcrcOAsCbCsNxkXrweGc2vpYGRfyVXnPLuMVx4vJIKBNz
	 ARt5hi3Ocnl4Cg80et0aJkN+zST9at3vFOtVKUw9wfdD7IPvWzDSW51KbuHT4MhocBZZr
	 1xrAiWxAtuaM8tDXKNY8ScJXp7dR4nukWb9BdeJ0fFFcxg1fS2v4Dd4cakv6lSGS8FG4a
	 H+EZcPKzVb81C5elsryzLlzbnBOtXRYicSXwo+riGEXlUY3Ezf9JdRm4TvaD3BD5wKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6139A606A325
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6139A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0Z63hPzVcBJ;
	Tue,  1 Dec 2026 14:48:14 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0Y57WFzVhfS;
	Tue,  1 Dec 2026 14:48:13 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 97FB51180C;
	Tue,  1 Dec 2026 14:48:09 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:48:06 +0800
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
Subject: [PATCH v5 09/10] fs/quota: convert add_dquot_ref() to for_each_inode()
Date: Tue, 1 Dec 2026 14:46:38 +0800
Message-ID: <20261201064639.811114-10-huangsj@hygon.cn>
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

Convert add_dquot_ref() to for_each_inode().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/quota/dquot.c | 38 +++++---------------------------------
 1 file changed, 5 insertions(+), 33 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index af32ce73cdd0..f88c0168645d 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -1059,57 +1059,29 @@ static int dqinit_needed(struct inode *inode, int type)
 	return 0;
 }
 
 /* This routine is guarded by s_umount semaphore */
 static int add_dquot_ref(struct super_block *sb, int type)
 {
-	struct inode *inode, *old_inode = NULL;
+	struct inode *inode;
 #ifdef CONFIG_QUOTA_DEBUG
 	int reserved = 0;
 #endif
 	int err = 0;
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) ||
-		    !atomic_read(&inode->i_writecount) ||
-		    !dqinit_needed(inode, type)) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
+	for_each_inode(inode, sb, atomic_read(&inode->i_writecount) &&
+		       dqinit_needed(inode, type)) {
 #ifdef CONFIG_QUOTA_DEBUG
 		if (unlikely(inode_get_rsv_space(inode) > 0))
 			reserved = 1;
 #endif
-		iput(old_inode);
 		err = __dquot_initialize(inode, type);
-		if (err) {
-			iput(inode);
-			goto out;
-		}
-
-		/*
-		 * We hold a reference to 'inode' so it couldn't have been
-		 * removed from s_inodes list while we dropped the
-		 * s_inode_list_lock. We cannot iput the inode now as we can be
-		 * holding the last reference and we cannot iput it under
-		 * s_inode_list_lock. So we keep the reference and iput it
-		 * later.
-		 */
-		old_inode = inode;
+		if (err)
+			break;
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(old_inode);
-out:
 #ifdef CONFIG_QUOTA_DEBUG
 	if (reserved) {
 		quota_error(sb, "Writes happened before quota was turned on "
 			"thus quota information is probably inconsistent. "
 			"Please run quotacheck(8)");
 	}
-- 
2.34.1


