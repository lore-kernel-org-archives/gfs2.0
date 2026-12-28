Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478116;
	b=gBzCc7eFacu5kD93rfYPTT8DTCLFNsv78IW6YbFmTikaL1oWgzqZrtpY6zKjks11cPyA
	 Dl4uUPbQIJDiRfoqrILQxN3eJMBN5Y6pfoNW+NqvfFoizCYo4AnD4ew8w1Ip/7QHr7p1G
	 MqwnlcDlMUB0xgow+xizavL1ClbMn2grQaUOU6Xn3OjhEtnZa+RR7ceKxKWry8MSPrcyN
	 kmyCB15u+/Dxnb14ZEcvsb+MNFaDdL2gwRpQ65xHmUZ8n/G6755ZwY5Z+i50otNKF3ifW
	 ZsPnX/LiHLAshuLAllcSOj+7QV+l5eujxTGJyNUXF7s2edno+PcbCcdcFIAaKARsdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1EojBcOSnR18CQ/4A3hZTWud8Dy5blXtpoCfAI5MTq0=;
	b=czsA7hzabA+h+LUNdQ65ZkVrI4xaYF3CW7l+h5VHT5tecf9GVaOJ7tH12Ix1ApX08U32
	 t+fH7XpZR3PFlfgGsPUxXl4r3KxZCYbD5XDclOgiWz+yEl0fTMCr0QYYsRpnlRB6crTBF
	 oXyinv3wvim5rNjrYZOdRe7Rc8mhWEJLF/BOT5Vu0+XdE+UhORLWLqGBEcWAllFFw6bZC
	 sfSnhpG1gVflbGhCK9ZQIYpEQA6zSWUZjARHJTVRvAwUOmxJr1F5KCibV/hfQxE63eLRq
	 OpZSH+++XxLQ7uS+IVdFmVeVtFiUOVO9nymwk/3mdzlkfM7j8bOZMZvZA9BEObM6DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aon1YAY0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59483606A335
	for <gfs2@lists.linux.dev>; Mon, 28 Dec 2026 17:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aon1YAY0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8827E1F00AEA;
	Mon, 28 Dec 2026 17:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478116;
	bh=1EojBcOSnR18CQ/4A3hZTWud8Dy5blXtpoCfAI5MTq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aon1YAY0x+mdVC5AQtPNkJQvo7msa/GuTLv60WHYTw0gJqPDCSho+RXFp/gT36/Et
	 YF1YElIRL8Nv67Bw5tHtCKBNs7fYFS3h4vhjTCN1+lIlPCv/wVIxOh3C12g2dzgxpK
	 OUGspqKubhHkFMqpj5sqsUm5ydAPEOL1KwH0+nX4yn/xfNYOz36jh05XcyXN2t/sD9
	 CfDQAn6/8pi0LIt2H2rSv8KN7lWS0rvK6NClvq9EFGm0GnTqQCrYDtMJncBNHiLDwy
	 mzEaj253SFaLJbxUQumtAKZzN7q7BP04/dExPVUqEovoLnZX1TwH8TpafDeyWFta1t
	 c9OeVSZJ85CuQ==
From: Sasha Levin <sashal@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	Benjamin Marzinski <bmarzins@redhat.com>,
	David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 2/2] gfs2: reject transactions that the journal can never hold
Date: Mon, 28 Dec 2026 12:15:13 -0500
Message-ID: <20261228171513.467827-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228171513.467827-1-sashal@kernel.org>
References: <20261228171513.467827-1-sashal@kernel.org>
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

__gfs2_trans_begin() rejects a transaction only if tr_reserved exceeds
the size of the journal. gfs2_log_reserve() then waits until
tr_reserved, the blocks for the revokes and GFS2_LOG_FLUSH_MIN_BLOCKS
are all free. Once the journal has been used, the log header of the last
flush keeps one block allocated, so a transaction a few blocks below the
size of the journal is accepted and can then wait forever. The task
cannot be killed and holds the locks of its caller.

Truncate does this on a hand-made filesystem with an 8 MiB journal and a
125 GiB resource group. mkfs.gfs2 does not make groups above 2 GiB.

Count what the reservation waits for in the check, so that such a
transaction fails with the assertion and -EINVAL like a larger one.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/gfs2/trans.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/trans.c b/fs/gfs2/trans.c
index a6e6dca8d431e..157ac6d438f61 100644
--- a/fs/gfs2/trans.c
+++ b/fs/gfs2/trans.c
@@ -41,7 +41,7 @@ int __gfs2_trans_begin(struct gfs2_trans *tr, struct gfs2_sbd *sdp,
 		       unsigned int blocks, unsigned int revokes,
 		       unsigned long ip)
 {
-	unsigned int extra_revokes;
+	unsigned int extra_revokes, blks;
 
 	if (current->journal_info) {
 		gfs2_print_trans(sdp, current->journal_info);
@@ -70,7 +70,15 @@ int __gfs2_trans_begin(struct gfs2_trans *tr, struct gfs2_sbd *sdp,
 	INIT_LIST_HEAD(&tr->tr_ail1_list);
 	INIT_LIST_HEAD(&tr->tr_ail2_list);
 
-	if (gfs2_assert_warn(sdp, tr->tr_reserved <= sdp->sd_jdesc->jd_blocks))
+	/*
+	 * gfs2_log_reserve() waits until the blocks of the transaction and of
+	 * its revokes are free in addition to GFS2_LOG_FLUSH_MIN_BLOCKS.  The
+	 * log header of the last flush stays in the log, so a transaction that
+	 * needs all of the journal would wait forever.
+	 */
+	blks = tr->tr_reserved + DIV_ROUND_UP(revokes, sdp->sd_inptrs) +
+	       GFS2_LOG_FLUSH_MIN_BLOCKS;
+	if (gfs2_assert_warn(sdp, blks < sdp->sd_jdesc->jd_blocks))
 		return -EINVAL;
 
 	sb_start_intwrite(sdp->sd_vfs);
-- 
2.53.0

