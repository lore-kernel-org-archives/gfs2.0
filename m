Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107678;
	b=x76CtpBXwsPAPkfcfR+ly/3lXzCUK0ZklXu5THgLWT3EdX2F2KySqICmynCldUv6HU59
	 eswWTkg3HON9UMUSRLmRhuaVNzYNGeA0gByhOMhQ+rLvMYqK8TD8SJFL5fE8SKRkXIR+h
	 a7+mfBjd9COdwYgZ8RJhi85kVwJVpKNFkf1uccm1nMBUl50lC3qOraKsr+y6KG0EkM1aA
	 xtcEX35nr4Z1cPj/pxdBuRrtckm5RKp+UO+raQvGd6llWEBw1hRIBUf0Vr8WseeieK4a7
	 hXQ/8N67xDBJZhqwXcvP5gUPXblWtr4SfPLsguSCUjQpF1PDjwTXJ8hcVTn5xXjvD6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107678;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=fcKa+uKot9cLTS8+l6lI16n39SpsIbo2OIKzIWdxIMA=;
	b=KX4ol1CtoFJgvpPn/toj/t4QzZ82l42lpabSdCJ8Qf9Ui7+JfVySKBcxgvVen7uUs2t3
	 cThToHM8SIbW8Za/pzlx/KZ7sguc0P/bm4lr+ta7SkhJ9vVaJA8i0KgeZcSiZC98ck/FK
	 NO9uoZdXq3t0i+cEOmC3XXJskudrOKS2rD9NMKSRgYec3S75+pqhAzkkXpI6QQWXnALyK
	 khwTOD/mqsCXB/0s0rj/rMMWsykMsI369G/gRsPFTDQ3zRcKsm77K+kichag3rpji917k
	 scE3vm6blFR3NP9w2W2eAdRzaCJBAT6V6dSbyKuizz5cswThfxPnqaBEMhwKsqmrp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF88A606A325
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF88A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds0962m5zVcBL;
	Tue,  1 Dec 2026 14:47:53 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jds073WGjzVcB7;
	Tue,  1 Dec 2026 14:47:51 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 6149F1180C;
	Tue,  1 Dec 2026 14:47:47 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:40 +0800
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
Subject: [PATCH v5 06/10] fs: convert generic_shutdown_super() poison loop
Date: Tue, 1 Dec 2026 14:46:35 +0800
Message-ID: <20261201064639.811114-7-huangsj@hygon.cn>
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

Convert the generic_shutdown_super() poison loop to
for_each_inode_locked().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 fs/super.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/super.c b/fs/super.c
index c5a0658f7aaf..10b4360d9550 100644
--- a/fs/super.c
+++ b/fs/super.c
@@ -735,19 +735,17 @@ void generic_shutdown_super(struct super_block *sb)
 			 * Adding a proper bailout path here would be hard, but
 			 * we can at least make it more likely that a later
 			 * iput_final() or such crashes cleanly.
 			 */
 			struct inode *inode;
 
-			spin_lock(&sb->s_inode_list_lock);
-			list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
+			for_each_inode_locked(inode, sb) {
 				inode->i_op = VFS_PTR_POISON;
 				inode->i_sb = VFS_PTR_POISON;
 				inode->i_mapping = VFS_PTR_POISON;
 			}
-			spin_unlock(&sb->s_inode_list_lock);
 		}
 	}
 	/*
 	 * Broadcast to everyone that grabbed a temporary reference to this
 	 * superblock that it is dying. Every walker of @fs_supers outside
 	 * of sget_fc() will now discard this superblock and treat it as
-- 
2.34.1


