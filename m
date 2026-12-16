Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387387;
	b=agZdsG8yhqIP17D2Rr6Cjvy7RLh+9OqIjngx62HvFzB/TVm4ZmGx0p/9SqpvWveLjojy
	 WZfcWyNELLq3y9NfEfOgbVPI+009OlYo3aEFxagmhoTpiQw3CqFmqqtc3Sped1XkIgRAC
	 QU7droxLUDyDdHoJVGSesiCaIUt6cAgkw0zSoQoaZD9O6RdfG3ashs2E5pph5AWWQ7jD2
	 3XCNZ5lBPFCwi5owoni10x01CxeEVuEdtcSrdy9Ab7JDqXdq6usWryXQizfQChCEVnC5z
	 uldyl4zNimSPAzp0Ko0LpZriaB50Cv89NlriCTI+a4JYCHAIuqQfh3sbEDiw5FfwptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387387;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=V1eSDjKerFepyp0FOD0KNbQ5LcbjGcHDeUk8aHrWC4U=;
	b=ZCVVnLImZxb26LclZBKnyytVbwcdjRLX8UU+KjJ/5J/DXusLC8wsn0ngJ2/SpFcl9Kp9
	 q48B9r6tH4vMF72yPqbzENrME7UBis+5+L9niZu33cxgtef8VBqQLIpVqWHQesRDZkVkb
	 7EeBRdQNWT4J9zQRwjd8f7Ns0ouAtEMdQlj9cURBP2cQXfAT84TB5YYkIIfj5yWjnVsWt
	 JyWt6cxDSj4fGsHoGh8tHw80eXNpjVkU5XrHTGTcn2bTWBVAuj6O33CxLZDXLqUzuWFgw
	 n8axC8d23G4hEeP36Ms0qgmkZ70a3W3Euu88iNHwsAQwpvWrGh1BjIR/fH6aBAkz2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2DC2606A326
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 02:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DC2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFz3G1DzTTKx;
	Wed, 16 Dec 2026 10:16:23 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFx5DQzzTTKx;
	Wed, 16 Dec 2026 10:16:21 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 69B3910721;
	Wed, 16 Dec 2026 10:16:16 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:19 +0800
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
Subject: [PATCH v6 5/5] gfs2: convert gfs2_evict_inodes() to sb_inode_iter
Date: Wed, 16 Dec 2026 10:16:01 +0800
Message-ID: <20261216021601.2270609-6-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216021601.2270609-1-huangsj@hygon.cn>
References: <20261216021601.2270609-1-huangsj@hygon.cn>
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

Convert gfs2_evict_inodes to sb_inode_iter.

The original code also handed out an inode which was already being
torn down when need_resched() was set. That is not preserved: taking a
reference on an I_FREEING inode whose count has already reached zero
lets a second iput() run on it once the reference is dropped again.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/gfs2/ops_fstype.c | 29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..b31271acb340 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1736,37 +1736,26 @@ static int gfs2_meta_init_fs_context(struct fs_context *fc)
  * version of evict_inodes() avoids that.
  *
  * Modeled after drop_pagecache_sb().
  */
 static void gfs2_evict_inodes(struct super_block *sb)
 {
-	struct inode *inode, *toput_inode = NULL;
 	struct gfs2_sbd *sdp = sb->s_fs_info;
+	struct sb_inode_iter iter = {
+		.sb = sb,
+	};
 
 	set_bit(SDF_EVICTING, &sdp->sd_flags);
 
-	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
-		spin_lock(&inode->i_lock);
-		if ((inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW)) &&
-		    !need_resched()) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&sb->s_inode_list_lock);
-
-		iput(toput_inode);
-		toput_inode = inode;
-
+	/*
+	 * Nothing to do with each inode: we only want to bounce it through
+	 * iput() so that it is evicted while the list lock is dropped.
+	 */
+	while (sb_inode_iter_next(&iter))
 		cond_resched();
-		spin_lock(&sb->s_inode_list_lock);
-	}
-	spin_unlock(&sb->s_inode_list_lock);
-	iput(toput_inode);
+	sb_inode_iter_end(&iter);
 }
 
 static void gfs2_kill_sb(struct super_block *sb)
 {
 	struct gfs2_sbd *sdp = sb->s_fs_info;
 
-- 
2.53.0


