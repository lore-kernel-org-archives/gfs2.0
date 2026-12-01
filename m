Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107666;
	b=ScBBAEgARGpCWozSg1Le60qwxn2SU3vvzWtfWkx3DPvtUBgTl/d/Yi+Dfz2v5ovONdJz
	 ORC/pJixwhwvDsOMMuGbmM3YNPAUeVfL2qEpAZP8AArTfZyukebBnEPKRxecABegig7TG
	 9NgVlsCMr+OzEXUULOrIiwwHgzuZc4/oaJ7ZHp4LVjGePnYzNkyEC+xHKNTNsdmzKnFY/
	 xzPtvXXPZUV3F9Osdxj/2/gf5MNLPvZOgcG5UeB4T4qcZkbntWR2SZYIN+TxJlQGLhcGt
	 sPMTL5fqkEEBtQFuBy9BBykiTjuXaALVBemBlcLXAO90bj/ftkZ2GIgMIGtuHnWYYVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107666;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Cen7rEN6YP2XV2AaEZbbAQ20La56LilGyueJWvblsdk=;
	b=QOz9zMSmMxN6XtkpgbR5qbn0LLIG+bd2KxFwR2dQCbtZ9pURQSxcyR3NRXfC+JPS02ku
	 6OaR9VtoIEKcG8XHq6qn4StrXBSAWQ/mFQKCBF1G2oqAgh+rzIb8IAbWm/dJgGGFXN3/F
	 GIpHuCbY+X98wakibBLQ5f3hpykAl+Do5m/Qc9rtJMRhgEedn3jRRZWTWDc/M96o6Nj8/
	 3iH9hu+yPmVUpoMpWIBaQb+ypIQV0oaTTIriuuLsVGiUwoCXqXkT7TNYBK8YSku4qwrsW
	 w9YzStQc2ZhPYdYN50CMGflvsBQbTnfhfAyKQ4fxpoYrRUSAY57bSlK9S9awwDggjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8CD3606A320
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzx62DRzVhfS;
	Tue,  1 Dec 2026 14:47:41 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzv2D70zVcB5;
	Tue,  1 Dec 2026 14:47:39 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 28C60327E0C6;
	Tue,  1 Dec 2026 14:46:17 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:31 +0800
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
Subject: [PATCH v5 05/10] fs/quota: convert remove_dquot_ref() to for_each_inode_locked()
Date: Tue, 1 Dec 2026 14:46:34 +0800
Message-ID: <20261201064639.811114-6-huangsj@hygon.cn>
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

Convert remove_dquot_ref() to for_each_inode_locked().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/quota/dquot.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index a3d503591871..af32ce73cdd0 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -1121,14 +1121,13 @@ static void remove_dquot_ref(struct super_block *sb, int type)
 {
 	struct inode *inode;
 #ifdef CONFIG_QUOTA_DEBUG
 	int reserved = 0;
 #endif
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
+	for_each_inode_locked(inode, sb) {
 		/*
 		 *  We have to scan also I_NEW inodes because they can already
 		 *  have quota pointer initialized. Luckily, we need to touch
 		 *  only quota pointers and these have separate locking
 		 *  (dq_data_lock).
 		 */
@@ -1146,13 +1145,12 @@ static void remove_dquot_ref(struct super_block *sb, int type)
 			rcu_assign_pointer(dquots[type], NULL);
 			if (dquot)
 				dqput(dquot);
 		}
 		spin_unlock(&dq_data_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
 #ifdef CONFIG_QUOTA_DEBUG
 	if (reserved) {
 		printk(KERN_WARNING "VFS (%s): Writes happened after quota"
 			" was disabled thus quota information is probably "
 			"inconsistent. Please run quotacheck(8).\n", sb->s_id);
 	}
-- 
2.34.1


