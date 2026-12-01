Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107690;
	b=Z5EQCDDeNsVPJXzx9pcWBXT21xcboKNNYyds/LDIM3PRJY9o/lKHiB8IehVWutT39vRi
	 H5Ms106J+MeBUmnCUNbIcy1+WPDNPjRMjFla/h0CA1ZQFEigKnzOYtU5E9JX755rUmN73
	 uHAOd+MZP0nu2bmtAPXEqMAONvdKM9atZHFzWyNhoOmcQuHFI+WVAiCArbOloFa2SdX5K
	 xDyVutxtDWwWHw/F11eFeztNvSrDHrIY1ANOO1UrXba228XFZIJg3PPAD1BgfhpBtugCt
	 CpjD1biky13j+OiQm1OmQNV036EdtV0lL8KyNVn6/cT/A6y5TbAmRlFvKi2nvs/qzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107690;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=jpZzGWJHgQp6IHaY7fZe85muNT7+z3NWyvpbYMOIeBc=;
	b=OMfd1WRPBfK+7pdeQnNMzvEPuM0dVMGNO8qHG35lXxi1qLJM3UqjR9MbnokwTqLIDSln
	 tF52Vi2etfCWrTJlZm14hyqFnuQRrDTGgXSMn8hiUn4ETSy+UCfiuaNGewwFOOibjiHwR
	 pFD5EomG+nGfNtmKZste5xuWM2Cm8BzdHjsQJ0T8ioY3pJa6+/UFD5dqAU6sqKErv5w4f
	 90dnBilg52Twg1kAsqwixsW4JGcknhJI+4zE2TBZVpxMDtVAUEOIu2oU/2GwiOz7wKbgo
	 +nQEZMiBi2SzFm0zKjtKotxfru+fV5ARWJ66qzcH6bgXM0d/ipqV+MVd5UQDmorXHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB587606A325
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB587606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0P63CVzVcBF;
	Tue,  1 Dec 2026 14:48:05 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0P1Gx9zVcBB;
	Tue,  1 Dec 2026 14:48:05 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 143AD11815;
	Tue,  1 Dec 2026 14:48:01 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:57 +0800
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
Subject: [PATCH v5 08/10] fs/drop_caches: convert drop_pagecache_sb() to for_each_inode()
Date: Tue, 1 Dec 2026 14:46:37 +0800
Message-ID: <20261201064639.811114-9-huangsj@hygon.cn>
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

Convert drop_pagecache_sb() to for_each_inode().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/drop_caches.c | 31 +++++++------------------------
 1 file changed, 7 insertions(+), 24 deletions(-)

diff --git a/fs/drop_caches.c b/fs/drop_caches.c
index 28c5fb9c7357..6967813a42ed 100644
--- a/fs/drop_caches.c
+++ b/fs/drop_caches.c
@@ -16,43 +16,26 @@
 
 /* A global variable is a bit ugly, but it keeps the code simple */
 static int sysctl_drop_caches;
 
 static void drop_pagecache_sb(struct super_block *sb, void *unused)
 {
-	struct inode *inode, *toput_inode = NULL;
+	struct inode *inode;
 
 	if (sb->s_bdi == &noop_backing_dev_info)
 		return;
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		/*
-		 * We must skip inodes in unusual state. We may also skip
-		 * inodes without pages but we deliberately won't in case
-		 * we need to reschedule to avoid softlockups.
-		 */
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) ||
-		    (mapping_empty(inode->i_mapping) && !need_resched())) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
+	/*
+	 * We may skip inodes without pages but we deliberately won't in
+	 * case we need to reschedule to avoid softlockups.
+	 */
+	for_each_inode(inode, sb,
+		       !mapping_empty(inode->i_mapping) || need_resched()) {
 		invalidate_mapping_pages(inode->i_mapping, 0, -1);
-		iput(toput_inode);
-		toput_inode = inode;
-
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
 	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(toput_inode);
 }
 
 static int drop_caches_sysctl_handler(const struct ctl_table *table, int write,
 		void *buffer, size_t *length, loff_t *ppos)
 {
 	int ret;
-- 
2.34.1


