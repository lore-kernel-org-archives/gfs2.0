Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113214;
	b=GNMA5aXPJwuTL8egz/4YXA6/HwdR9BDRQFGqohVlm8vgp2m1kehPsBgYeCdkj1VtPBP2
	 i4ddCzglSpJbowawHqAh9Q+B2oHSRBsCaANkZRyAExeYQnRdrz2GBA2GP8Djz/GSv6XHy
	 gy9LmlXhZgB1jVg0VMs6cDaSFpqAUB5AkGZSB9z0MpTWLMTcPAzCTD0XTEVV3wPJWVEra
	 u2vsbNIku7vyEw1j+FZDemzti6QmHZovNQHHXlEy9JUugmeIdoTZjfFEC3gUShFFrtxDG
	 HGXQGlJvHnGfk9agUTiqAXJYepDJ7pdmYpbhiLx4J+SJoC6+YjFyvdA5Z+GeH3gWqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113214;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=sQwWzYKtMrdhoR8Tz7ye2U++iCOsXXi1sLmU1UgxNiU=;
	b=Xiv2l12R3/h295mM4kzJfqAng8ykRrwO125Xly16wVMI1L3UZY5qlZwpk46jvX9Wdb7X
	 PQBtNtozss5JyeGDz9mabloEYSgGO/wzdrG1uONkGnifsQBol8s5W3CQILQCyuDmLfN85
	 E7zf40vc+/sfmw5d5r5OSvY0GH1UkZ6ymHdn30wmsQG65HU5AaWwREXM1ijml/5Bd6Us9
	 7hXqGIp45LtTqDm+oLNXeu0M84/lwUX+3jhlLX2yuW1eRj/qs2odFyAPqrRW/O2Zo1D/4
	 omSW6eoER5ds3+bvgfGmlMqkAy9hFGKHNr/VVPrcTr6G93mdO1PUY/YmcoiKcMRYb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=deSWFoYt;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08FB606A327
	for <gfs2@lists.linux.dev>; Thu, 24 Dec 2026 11:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08FB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=deSWFoYt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798113212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=sQwWzYKtMrdhoR8Tz7ye2U++iCOsXXi1sLmU1UgxNiU=;
	b=deSWFoYtBXjsVrpZj2wzXNRSZGWhgFzeTt1D1CTDy0mxaNegmIqAROcn0aGdsZPpaGG5s6
	q0TzSVAahXrRrVsW2RDkTLddrT6easygFNtyTOrTdVzax7Z4P1Y0XmSV5fDH7ekfdOuqUv
	XKgXDLHEuZmr/bqBUN4rCNp2aw6TwiM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-222-H4ILb8omNPykEegxOUnKfQ-1; Thu,
 24 Dec 2026 11:53:28 +0000
X-MC-Unique: H4ILb8omNPykEegxOUnKfQ-1
X-Mimecast-MFC-AGG-ID: H4ILb8omNPykEegxOUnKfQ_1798113207
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 91536195608C;
	Thu, 24 Dec 2026 11:53:27 +0000 (UTC)
Received: from agruenba-thinkpadx1carbongen9.rmtat.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E2164300058F;
	Thu, 24 Dec 2026 11:53:25 +0000 (UTC)
From: Andreas Gruenbacher <agruenba@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] gfs2 changes for 7.5
Date: Thu, 24 Dec 2026 12:53:23 +0100
Message-ID: <20261224115324.3339783-1-agruenba@redhat.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: OukqNTbd4JtDqd0KyORaRWmh7i1YXOK2Pe7Ys7mVujg_1798113207
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Dear Linus,

please consider pulling the following gfs2 changes for 7.5.

(This branch has recently canged, but only to move some changes to the next
merge window and fix typos in a commit message.)

Thanks,
Andreas

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gfs2/linux-gfs2.git tags/gfs2-for-7.5

for you to fetch changes up to 8252bbf0d6b58349ed2e246cca139bf5430c1002:

  gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire() (2026-12-21 19:01:47 +0100)

----------------------------------------------------------------
gfs2 changes

- Fix NULL pointer dereference in gfs2_seek_data/gfs2_seek_hole after
  glock locking failure.

- Revalidate the cached writeback mapping in gfs2_writeback_range() to
  prevent races with punch_hole().

- Fix freeze sysfs interface (missing cluster-wide locking).

- Various other minor fixes and cleanups.

----------------------------------------------------------------
Andreas Gruenbacher (5):
      gfs2: Fix freeze sysfs interface
      gfs2: gfs2_trans_remove_revoke cleanup
      gfs2: wait for bio in gfs2_write_log_header
      gfs2: free page leak on gfs2_write_log_header error path
      gfs2: minor punch_hole error path cleanup

Mark Syms (1):
      gfs2: Revalidate the cached writeback mapping after a punch

Vaibhav Agarwal (1):
      gfs2: validate lf_depth against inode depth in get_leaf()

William Chuang (1):
      gfs2: Fix NULL pointer dereference in gfs2_seek_data/gfs2_seek_hole

Yi Lu (1):
      gfs2: Annotate lockless gl_state heuristic read in fast_to_acquire()

Yifan Feng (1):
      gfs2: Fix the inverted barrier mount option

 fs/gfs2/bmap.c       | 53 +++++++++++++++++++++++++++++++++++++++++++---------
 fs/gfs2/dir.c        | 12 ++++++++++--
 fs/gfs2/incore.h     |  1 +
 fs/gfs2/inode.c      | 12 ++++++++----
 fs/gfs2/log.c        |  6 ++++--
 fs/gfs2/ops_fstype.c |  2 +-
 fs/gfs2/rgrp.c       |  4 +++-
 fs/gfs2/super.c      |  9 +++++----
 fs/gfs2/super.h      |  4 ++++
 fs/gfs2/sys.c        |  6 ++++--
 fs/gfs2/trans.c      | 11 ++++++-----
 11 files changed, 90 insertions(+), 30 deletions(-)

