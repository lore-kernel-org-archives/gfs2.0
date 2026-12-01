Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107658;
	b=MnSVEcFRxBB6PrJkL2S0tUsqJU8yKT0YIdetxXOTEMcQ+AIoHVv2D15HpQen+Q1yv5+H
	 v5INRf/Qx0Mos2BKFC+Wr0mIAg80KeeMv29C8xTMAHubkGa/KRlhqr3p9tzZuGW2xPRkz
	 rmDngbWL3vOlP6nOzyrzoZEr1SeXfO7O7m0d9EC6EK9J2whaGC0uc9w8Uj7Ff6PykpsP/
	 RZm/wnCF4qmvlfTCZPfTe29zFiPZtgXiklozIsG+X30pO6bTsPe8TS/ACSXNeDGqvINWw
	 dAYjmnjzjEkPuol+Cs6g0vk3LTMX+p4B0Xt99gz2cSNTUKdnQ6vB4pD3DUidMc5070A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107658;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aLq1plA5gYVtzAJ/AxSS/f16C6A3+Vx0j04JqmaPtug=;
	b=wEpO/WJI/K9wlP5as4H9IACOiCzglFG0sc7kywfK0RTxEyWzHdjTR5UeB86/qEolxvLb
	 aTVeWdX8ZQLnTkgxctrwYP1YYTSlP+OYjfWQyiHcAMS/VfYgGMw/QEjp8yw9lH1ddLa7B
	 THho60ycCMjKVDxWsQzcVMb2Ma79VS11lzKtkVpKckjb4w7Qu58uGyvZ1mVEeh9UcmzQc
	 32cgthMTBumCwU+j0sQQN6hzoBCk5GIze00ewr3IV5/OhArYgdlHMSNypVdcguuLozfzH
	 Tvu3f2FJtZC6Xsy2cBbs/PXX/+8ZYx9GOOXuxRDEJyrSRyacKdbRhHtKKjEg+rSLuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED3F0606A32E
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 06:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzm6231zVcB9;
	Tue,  1 Dec 2026 14:47:32 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdrzk1tr3zVcBD;
	Tue,  1 Dec 2026 14:47:30 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 291FC11815;
	Tue,  1 Dec 2026 14:47:26 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Tue, 1 Dec 2026 14:47:21 +0800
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
Subject: [PATCH v5 04/10] block: convert nr_blockdev_pages() to for_each_inode_locked()
Date: Tue, 1 Dec 2026 14:46:33 +0800
Message-ID: <20261201064639.811114-5-huangsj@hygon.cn>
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

Convert nr_blockdev_pages() to for_each_inode_locked().

No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 block/bdev.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index f20f91b3176e..ebc54a3e48a6 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -560,17 +560,14 @@ void bdev_drop(struct block_device *bdev)
 
 long nr_blockdev_pages(void)
 {
 	struct inode *inode;
 	long ret = 0;
 
-	spin_lock(&blockdev_superblock->s_inode_list_lock);
-	list_for_each_entry(inode, &blockdev_superblock->s_inodes, i_sb_list)
+	for_each_inode_locked(inode, blockdev_superblock)
 		ret += inode->i_mapping->nrpages;
-	spin_unlock(&blockdev_superblock->s_inode_list_lock);
-
 	return ret;
 }
 
 /**
  * bd_may_claim - test whether a block device can be claimed
  * @bdev: block device of interest
-- 
2.34.1


