Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387383;
	b=nFvZ4/eiyzZbT9v6LV4bFVY4Y8uF7+9toF5CspavQweDxbMfTv8QRckeJHYodnCSzWf/
	 Y+FaOGDz7wexLz1DU2DU4nCujPbHnZbRijEAP/6J2h0Ve5a+3Q7x2aB3cIwx5pYKvxkHt
	 J0bjH1pzxDZmOZoUdflDe4aEoHHYzc1F4hUAHl1xhKS0liqlFuPKfuwmIOu4tDbnbzzMQ
	 K707xAAbtg6A8hqdgIZniSUn07BsiKjns6QFJJ2ySoVuwwp3wzDa53SJ3V+X2Y9FQLM6Q
	 p8AEQe3Hcz0mKfWG1gLmLbVM96fx3P/9nU7l2vYVSWI3qwjPAEt4yCcu1k6bf2M/iLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387383;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=bnVc2iZ+AKCcaLO+3w2JgCP51otM8IMz7zYm36rlpXc=;
	b=KyZK2Dxdta+imfW2fvFOweKt+wY9rgBCvWRAG1bKOtq93frPG6tLovgZNi5L5cjUp01h
	 cXlQXhnz9TTG22AIDX4Keck6s9cB4jYn2C+v15sE0+DBjf4fxP7LoJTCg7X2zzL/I6ZxN
	 G7z5qmORoHISnVq4fcxW/ds4NkuxBZ/h/g0kiDWZbSbTQ6EbBLvrsy+Gzaki1nWrUIB08
	 jUYyLaZg8eOkZoLbRD+5RhtgHBRc+AWOehqxzMWcpjj1nnpCPu5i/pAspTYd+JA0AVeSB
	 d8HfHpBrWdQDxBpsmNfRF0+DEdlnigM6tLarWKS6prmWVuj//2CB1B/t92D6llHWksA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43BDB606A31F
	for <gfs2@lists.linux.dev>; Wed, 16 Dec 2026 02:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFl3FmzzTTKp;
	Wed, 16 Dec 2026 10:16:11 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpyFj3QLDzTTKq;
	Wed, 16 Dec 2026 10:16:09 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 0440F33D5F0E;
	Wed, 16 Dec 2026 10:14:21 +0800 (CST)
Received: from hsj-2U-Workstation.hygon.cn (172.19.24.226) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Wed, 16 Dec 2026 10:16:07 +0800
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
Subject: [PATCH v6 0/5] vfs: add sb_inode_iter_next()
Date: Wed, 16 Dec 2026 10:15:56 +0800
Message-ID: <20261216021601.2270609-1-huangsj@hygon.cn>
X-Mailer: git-send-email 2.53.0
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

Walking sb->s_inodes needs sb->s_inode_list_lock, a reference on the
next inode, and the lock dropped before the caller can work on the
inode.  That sequence is open coded in several places, each with its own
subtleties around rescheduling and iput().

Replace these walks with a caller-owned cursor iterator:

        struct sb_inode_iter iter = {
                .sb             = sb,
                .eligible       = ...,
        };
        struct inode *inode;

        while ((inode = sb_inode_iter_next(&iter))) {
                /* inode is referenced and unlocked here */
        }
        sb_inode_iter_end(&iter);

sb_inode_iter_next() takes sb->s_inode_list_lock, checks the inode state
under inode->i_lock, takes a reference with __iget(), drops the lock and
returns the inode.  The returned inode is referenced and unlocked.
Because the cursor inode is referenced, it cannot be unlinked from
sb->s_inodes, so the walk resumes from it on the next call.  The caller
owns the iterator and calls sb_inode_iter_end() to release the last
reference.  sb_inode_iter_next() returns NULL once the walk is over.

Callers that need to filter inodes can provide iter->eligible, which is
called with inode->i_lock held, after the state checks and before taking
the reference.  A rejected inode is skipped without paying for the
reference round-trip.

Two walks are intentionally left as they are.  evict_inodes() only takes
inodes whose reference count has already reached zero, pins each one by
setting I_FREEING, and runs dispose_list() with the list lock dropped.
landlock's hook_sb_delete() needs its own ihold()/iput_not_last()
protocol.

  Patch 1 adds sb_inode_iter_next().
  Patch 2-5 convert the callers that can use referenced inodes:
          sync_bdevs(), drop_pagecache_sb(), add_dquot_ref() and
          gfs2_evict_inodes().


BTW:
  This series is based on v7.4-rc7, and applies on top of the last commit
  of that base, which is the small patch this series depends on:

      v7.4-rc7-15-gcb5abdb0796e
      commit cb5abdb0796e ("fs/drop_caches: skip filesystems without page cache writeback")

  That patch was posted as:
      https://lore.kernel.org/all/20260923070116.3226846-1-huangsj@hygon.cn/

v5-->v6:
   -the interface is back to a plain cursor iterator, as Christian
    Brauner asked for: a caller-owned struct sb_inode_iter stepped with
    sb_inode_iter_next() and released with sb_inode_iter_end().  The
    for_each_inode() macros and the cleanup class are gone.

   -there are no flags.  The optional ->eligible() callback is the only
    filter hook; it is called with inode->i_lock held, after the state
    checks and before taking the reference.

   -the jffs2 macro rename patch is gone, because the interface no
    longer defines a for_each_inode() macro.

   -the locked iterator, v5's for_each_inode_locked(), is not included
    in this series, nor are the three walks that used it:
    nr_blockdev_pages(), remove_dquot_ref() and the
    generic_shutdown_super() poison loop.

   -evict_inodes() and landlock's hook_sb_delete() are left at their
    baseline, as agreed.

   v5: https://lore.kernel.org/all/20261201064639.811114-1-huangsj@hygon.cn/
   v4: https://lore.kernel.org/all/20261125091157.1822521-1-huangsj@hygon.cn/
   v3: https://lore.kernel.org/all/20261120031305.3561045-1-huangsj@hygon.cn/
   v2: https://lore.kernel.org/all/20261113115702.586594-1-huangsj@hygon.cn/
   v1: https://lore.kernel.org/all/20261015093854.2082600-1-huangsj@hygon.cn/

Huang Shijie (5):
  vfs: add sb_inode_iter_next()
  block: convert sync_bdevs() to sb_inode_iter
  fs/drop_caches: convert drop_pagecache_sb() to sb_inode_iter
  fs/quota: convert add_dquot_ref() to sb_inode_iter
  gfs2: convert gfs2_evict_inodes() to sb_inode_iter

 block/bdev.c                   | 47 ++++++++----------------
 fs/drop_caches.c               | 40 +++++++++------------
 fs/gfs2/ops_fstype.c           | 29 +++++----------
 fs/quota/dquot.c               | 51 ++++++++++----------------
 fs/super.c                     | 66 ++++++++++++++++++++++++++++++++++
 include/linux/fs/super_types.h | 16 +++++++++
 6 files changed, 139 insertions(+), 110 deletions(-)

-- 
2.53.0


