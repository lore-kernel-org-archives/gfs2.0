Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088339;
	b=F5T3xJH3PcG+M2TLCGqS/eQU5VqXduiNhkctfLZmy2BUdPtRyODgm6SVRBtTJG+CXahU
	 HSaX82mhIVtdrA4FRhUYCh4SLB41R1iy8b3UnyDzGx5AqD4kpZzTDa+oNEymeAXP88JJj
	 giR5P6AupxJaqg6n46MsriEB3FLATAD3O3tyLzKc32Koy5R6Nd2rx5nEG88jsrGHdU+lI
	 47fGu+cibj4XudPS0yWaMmEwyxUklI0o892NXVYKiFcwnZsDNsRRMVP9eMbvw0zKbWMmI
	 g3Ax4iBdKXt8wzkp382c8cdjzsnneh21jz2axJcppb3pLD85uCOkgGHJDmrGBMecwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088339;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=QUDZ6VeCBY1moW4ngKvT7219KelfxX68dYqELtVVDRk=;
	b=pvs+33DNONzBPo2eBpQlNjl8uhfu6nZvi4YuYa1uSCPBHzNuCv9g7kOhqPxiIN59W6KZ
	 yxC/XW0FlmfSa4Mfq8uWmZ3q3KgpZdv+L4SGYBq6Fxb76pIGyZ82LMboM0qDvCENmTkGd
	 5EPp5d78xMz/UlsPGQDOdYWeqwJMCtNAtrigp9GG+rVVIeYnnfoQCR8vwvpKuf0kYNjDz
	 i8tZLSekClPRtIUQs3n/6uAyXB9ldW8u25xfowXrbBp34wZyzUA1rfMsG8VkkKaON/EWc
	 Was9gNbC46IwgsWantTSz0+vdbid5DdGhs6L5nRfYwiP1+SGEKFrvWXlIPy0KVlM+Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MxC2C5IF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B51606A320
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 01:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B51606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MxC2C5IF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796088339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=QUDZ6VeCBY1moW4ngKvT7219KelfxX68dYqELtVVDRk=;
	b=MxC2C5IFl9OsPb5FbTDB3XKVpxKh34CrgB94dhnJmVqVEYZvTi5HOBdUAwYnwE/VxZOHmo
	XYaZCFQ38zlqVjz/goFvInZJEJEtVpuVAh44zH63QilMIfWU//4xqSOCs8BnC6vOOngD0m
	0Qg65WZ7kjBTcVa0En/KuJCjtzrKock=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-214-mvQ-3RLLNyqR5c8w0iPJ_A-1; Tue,
 1 Dec 2026 01:25:35 +0000
X-MC-Unique: mvQ-3RLLNyqR5c8w0iPJ_A-1
X-Mimecast-MFC-AGG-ID: mvQ-3RLLNyqR5c8w0iPJ_A_1796088334
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8B888195D016
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 01:25:34 +0000 (UTC)
Received: from agruenba-thinkpadx1carbongen9.rmtat.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 386B01955F75;
	Tue,  1 Dec 2026 01:25:32 +0000 (UTC)
From: Andreas Gruenbacher <agruenba@redhat.com>
To: gfs2@lists.linux.dev
Cc: Andreas Gruenbacher <agruenba@redhat.com>
Subject: [PATCH] gfs2: fix withdraw after SDF_JOURNAL_LIVE clearing
Date: Tue,  1 Dec 2026 02:25:31 +0100
Message-ID: <20261201012531.1996842-1-agruenba@redhat.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NFggjX1nIMuRJG55sXQgpeWeKDBT3sUCvEgRyJ6wT9E_1796088334
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Right now, we can end up with the following sequence of events: the log
is non-empty when __gfs2_log_flush() clears the SDF_JOURNAL_LIVE flag,
the filesystem is withdrawn, do_withdraw() doesn't wait for the log to
clear because it sees that the SDF_JOURNAL_LIVE flag isn't set, the
filesystem is unmounted, gfs2_put_super() doesn't wait for the log to
clear because it sees that the filesystem is already marked read-only,
and it destroys the filesystem caches while objects in those caches are
still active.

Fix that by waiting for the log to clear even when the SDF_JOURNAL_LIVE
flag is no longer set in do_withdraw().

Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
---
 fs/gfs2/util.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/fs/gfs2/util.c b/fs/gfs2/util.c
index 529c3ec37a18..c20d84100b99 100644
--- a/fs/gfs2/util.c
+++ b/fs/gfs2/util.c
@@ -117,10 +117,6 @@ void gfs2_freeze_unlock(struct gfs2_sbd *sdp)
 static void do_withdraw(struct gfs2_sbd *sdp)
 {
 	down_write(&sdp->sd_log_flush_lock);
-	if (!test_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags)) {
-		up_write(&sdp->sd_log_flush_lock);
-		return;
-	}
 	clear_bit(SDF_JOURNAL_LIVE, &sdp->sd_flags);
 	gfs2_ail_drain(sdp); /* frees all transactions */
 	up_write(&sdp->sd_log_flush_lock);
-- 
2.56.1

