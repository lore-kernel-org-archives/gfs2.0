Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400535;
	b=vd0Z+oi2LCRdYHFiwXO1mTR+dNsSssSy12GJg+lmvCMrLIifu1Pf4048JskmOyPTdn33
	 YpS6aqM9NG8vLs5OQeVINqh4eeWY0TGu65JneuGkjgpjxYG1VdNIuMDMlyN4M7EW/mUGk
	 DutHFgKixFgCnfzmtTgwYG0Qt/XKWE7g6lF7I529b9vpQWutCHeJ/IxxHPOosf8AxHt2U
	 jDiyNI0IwDiwIayoG1b7EXukv70JSt4EBHtNz7u8nqk+U1ZAMQPZUAERMLYgdcxF33Fa3
	 iDNgCoKSObg9IVNnoaIplYs89NH8tdHaIlPrLbkXtv8TW4RoAZaBWw2Dgvr169+JJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400535;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SbdWCyAirjTWUSGelmzd8SD9twDhy/DnlTl41EPUPVQ=;
	b=yd7mDmh+uUlKJn97vUgp2860EGmUyRTqJM8TkXxYrUP0rlx+ZtAoW0ND0wBU9BfC0MCN
	 +hbwhGWCibg/qtvLPf5LVMi7KzgIpiERp2MppzwFXMsHAKsjA/VNJ5guKdBF1AxJBazau
	 5rw7diZdozdsooUKaZaO3WAoD9hNFWPGkWaDqDjaLdPOzE1XEG1uWCGtmFQY75qF39yKk
	 0cTPNLz06ASIQQBZ6cYCzOq7WHMVbkfkCAZ5YMSIKOBJzfKbqFRpkdU9YL6E5b7AEzfO5
	 bYubLKCM/O0/4ILLQECPNdsOgXA5EjiFBRIO6JSwbIsZ3Ef3kjGI/0iZmKaDzAmJe7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (unknown [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088A7606A692
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 16:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088A7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from mewpvdipd1070.citrite.net (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 1F2CA8600170;
	Fri,  4 Dec 2026 11:07:02 -0500 (EST)
From: Mark Syms <mark.syms@citrix.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	stable@vger.kernel.org,
	Mark Syms <mark.syms@citrix.com>
Subject: [PATCH v3 1/2] gfs2: minor punch_hole error path cleanup
Date: Fri,  4 Dec 2026 16:08:51 +0000
Message-ID: <1432c57e0294741f0b71dce7b2e563f317f10c48.1796393524.git.mark.syms@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796393524.git.mark.syms@citrix.com>
References: <20261202155751.690482-1-mark.syms@citrix.com> <cover.1796393524.git.mark.syms@citrix.com>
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

From: Andreas Gruenbacher <agruenba@redhat.com>

When an error is encountered after deallocating some blocks, do not skip
the statfs and quota update.

The cleanup code already ends any pending transaction; there is no need
to duplicate that code.

Cc: stable@vger.kernel.org # prerequisite for "gfs2: Revalidate the cached writeback mapping after a punch"
Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Mark Syms <mark.syms@citrix.com>
---
 fs/gfs2/bmap.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
index 35b0d8d41b98..bb9cd9ef8329 100644
--- a/fs/gfs2/bmap.c
+++ b/fs/gfs2/bmap.c
@@ -1981,12 +1981,18 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
 		}
 	}
 
+out:
 	if (btotal) {
 		if (current->journal_info == NULL) {
-			ret = gfs2_trans_begin(sdp, RES_DINODE + RES_STATFS +
-					       RES_QUOTA, 0);
-			if (ret)
-				goto out;
+			int ret2;
+
+			ret2 = gfs2_trans_begin(sdp, RES_DINODE + RES_STATFS +
+						RES_QUOTA, 0);
+			if (ret2) {
+				if (!ret)
+					ret = ret2;
+				goto out2;
+			}
 			down_write(&ip->i_rw_mutex);
 		}
 		gfs2_statfs_change(sdp, 0, +btotal, 0);
@@ -1994,11 +2000,9 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
 		inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 		gfs2_trans_add_meta(gl, dibh);
 		gfs2_dinode_out(ip, dibh->b_data);
-		up_write(&ip->i_rw_mutex);
-		gfs2_trans_end(sdp);
 	}
 
-out:
+out2:
 	if (gfs2_holder_initialized(&rd_gh))
 		gfs2_glock_dq_uninit(&rd_gh);
 	if (current->journal_info) {
-- 
2.56.0

