Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=NjECSgwOAVDcaBJtspVhdmBTOPJLnMi/h2B41DKtX31UKsIiJjzY3RGnFFOleadBjDgW
	 ej8TfuLxGRPU+dxjSn3FpMYxn4B0StSUOXc2+wjFTKP2Uo1mbBswRuAp6koli/snNvxQ0
	 co7c26TRoo9G6MXFN7EeavW7Q2Bo1f8edKMj/4q/Txo/DzMqK9kEh7yozI1HIyILIBwjp
	 g/FhIdzCqyF47O5yGv7hZD6iQnUj5iZS4ewTXQfEcdWJeQ2cE27D5OXuWd3hdYigbYgBH
	 HDyJ3ekPUuNdDN8wh5Ga4lYkulMA3nOk6Rqrdaw0GDRG1xznDQRWIQ+RkCBTYVe+0pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ehQeMh+UqYy7uIg0L4ebE7kH0a7Qux9OZnXiAzQQqe4=;
	b=drQeaj176S/szT1gVSfjRi4dDaU3kf1d9xDwvp9ayW5K4fDasLIi4HzgaeqQK1F7OeG0
	 K3Nq/SBiE3EBXhZ/2E5sjQiy4mGQc481Gu60R2TBmu9XVJulgh0S62ALm1sRPKUjGUGPj
	 U/4YAt7lVaOJFLyXGVUFCp360zU0oAGBe2ImNuqV/zbXyzooK70gn8xW3ctO/gHfMc4R9
	 HIF1V9QBu7ioQHjfxCs4WrkzGjlWmwOLU/DIHL37L3O9d3k9gVw7Sx/dtGdYCsmPm/ZNE
	 Gg3QOs4VsLLLr4deG90fOYIGFG5gsrCsUM6KoU8WbWA0iXenM1W3p1jtIdXy2zxqtSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5A98606A322
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 02:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFp3FsbzTTKy;
	Wed, 16 Dec 2026 10:16:14 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFn5km5zVbqZ;
	Wed, 16 Dec 2026 10:16:13 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 5414631FA171;
	Wed, 16 Dec 2026 10:14:25 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:12 +0800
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
Subject: [PATCH v6 2/5] block: convert sync_bdevs() to sb_inode_iter
Date: Wed, 16 Dec 2026 10:15:58 +0800
Message-ID: <20261216021601.2270609-3-huangsj@hygon.cn>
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

Convert sync_bdevs() to sb_inode_iter.
No functional change.

Signed-off-by: Huang Shijie <huangsj@hygon.cn>
---
 block/bdev.c | 47 ++++++++++++++---------------------------------
 1 file changed, 14 insertions(+), 33 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index c9a3d7832c42..7d35e142ebb1 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1333,50 +1333,34 @@ void bdev_mark_dead(struct block_device *bdev, bool surprise)
  * that needs this for historical reasons. For example, the DASD driver has
  * historically had a shutdown to offline mode that doesn't actually remove the
  * gendisk that otherwise looks a lot like a safe device removal.
  */
 EXPORT_SYMBOL_GPL(bdev_mark_dead);
 
+static bool sync_bdev_eligible(struct inode *inode, void *priv)
+{
+	return inode->i_mapping->nrpages != 0;
+}
+
 void sync_bdevs(bool wait)
 {
-	struct inode *inode, *old_inode = NULL;
+	struct inode *inode;
+	struct sb_inode_iter iter = {
+		.sb		= blockdev_superblock,
+		.eligible	= sync_bdev_eligible,
+	};
 
-	spin_lock(&blockdev_superblock->s_inode_list_lock);
-	list_for_each_entry(inode, &blockdev_superblock->s_inodes, i_sb_list) {
-		struct address_space *mapping = inode->i_mapping;
-		struct block_device *bdev;
-
-		spin_lock(&inode->i_lock);
-		if (inode_state_read(inode) & (I_FREEING | I_WILL_FREE | I_NEW) ||
-		    mapping->nrpages == 0) {
-			spin_unlock(&inode->i_lock);
-			continue;
-		}
-		__iget(inode);
-		spin_unlock(&inode->i_lock);
-		spin_unlock(&blockdev_superblock->s_inode_list_lock);
-		/*
-		 * We hold a reference to 'inode' so it couldn't have been
-		 * removed from s_inodes list while we dropped the
-		 * s_inode_list_lock  We cannot iput the inode now as we can
-		 * be holding the last reference and we cannot iput it under
-		 * s_inode_list_lock. So we keep the reference and iput it
-		 * later.
-		 */
-		iput(old_inode);
-		old_inode = inode;
-		bdev = I_BDEV(inode);
+	while ((inode = sb_inode_iter_next(&iter))) {
+		struct block_device *bdev = I_BDEV(inode);
 
 		/*
 		 * The inode does not keep the gendisk of a partition alive, the
 		 * device does.
 		 */
-		if (!kobject_get_unless_zero(&bdev->bd_device.kobj)) {
-			spin_lock(&blockdev_superblock->s_inode_list_lock);
+		if (!kobject_get_unless_zero(&bdev->bd_device.kobj))
 			continue;
-		}
 
 		mutex_lock(&bdev->bd_disk->open_mutex);
 		if (!atomic_read(&bdev->bd_openers)) {
 			; /* skip */
 		} else if (wait) {
 			/*
@@ -1388,17 +1372,14 @@ void sync_bdevs(bool wait)
 			filemap_fdatawait_keep_errors(inode->i_mapping);
 		} else {
 			filemap_fdatawrite(inode->i_mapping);
 		}
 		mutex_unlock(&bdev->bd_disk->open_mutex);
 		put_device(&bdev->bd_device);
-
-		spin_lock(&blockdev_superblock->s_inode_list_lock);
 	}
-	spin_unlock(&blockdev_superblock->s_inode_list_lock);
-	iput(old_inode);
+	sb_inode_iter_end(&iter);
 }
 
 /*
  * Handle STATX_{DIOALIGN, WRITE_ATOMIC} for block devices.
  */
 void bdev_statx(const struct path *path, struct kstat *stat, u32 request_mask)
-- 
2.53.0


