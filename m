Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796490275;
	b=gLKov87T/1QBbwrBhkTW6Qs+xZlX8GlbGRbpd31hXsws90VjRzwVT3oEKltR73eY3DwC
	 EJF+W2I/tVxt5fXT/tAZt7HnXhRI0AhaDkdh7UArQlY/4Y4GH6k6+cKDziBw9peIiQq0S
	 cLBGYPL2juM3bxpzym7Y5mfsNQmlcrdte62MiXXohIimDzEUcnMHoWs+HGdxu/xAhtNLV
	 uY2ZeR5JCY57gJ5ufzpERIB4S+sC6qTOgqPCQh164T4T4PigVqdoASkIiOeMMa8/260TR
	 0LKPj/4EtocR0GgWpO/kCo5H3AulVxBTsAIQiuJXmqr44B/uPIEb+DKGabkM/XGbCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
	b=2cUq3VkByNlmh6aPny/k/1SaUzFCQakJHkzxrGve82haZ4YR2Ju7C5A5yhYEivBOUbRY
	 6/fR2R4CZg82YnZzl9MQlrpxPY6CchPuAlCrRDDWIFYjwjUldqF8KW332655D9xfCToxi
	 sGmcEaDMB8CmDC1B45F9nUm8rgSnzuwUeIBolE87w3vPtDGfJ2KBH1u/eRQ/j6XtADEjm
	 8y5Mjd+AkHXa9crTEId7ebqpKBCaIQZGHwx77JbCq4Lem5iHknrtiv6CTRTQBnd8q0Y7z
	 fM8HZZAQzI0VCfBqN35wQCpqU4CkGgrvzeQHk7sZd+lgfEyZ8acNs13i73fe88CES3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkQr8oMN;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C43C606A32F
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 17:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C43C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fkQr8oMN
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so12122305ad.0
        for <gfs2@lists.linux.dev>; Sat, 05 Dec 2026 09:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796490275; x=1797095075; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=fkQr8oMNGFcPDMHx6UgXGL9BIyyp2E6GAbm8eafiAhezS2evt/kJ10AcTe3KzROnFb
         218mGZEZ4UjmPtpf+wa6iGsLBZKPuRMvr//6dQGH8bZP7KptpnKF219ulRxc24AwoqXx
         4bBbCHPJExfR7BqV4AmeaJ2DZzmkuujAfwq2B+DpzhoIBkqMQDOP4+/Yl5g938YA31nb
         MnJ5dje8eH3HOuOfZcgO7CJohdQRSoP/CwsTpoNdob5phQGbRlB7a7aGY8hFM4wKQxfX
         IYcZGTDZ+XU0VCPV4+ztAgTRtYfc4w8aNTUfWb39vKRKV+GlKQuLkEj/p2CWb7do+T6A
         yL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796490275; x=1797095075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4AGUHyy6TPKB3+3yBE5vT/PrOQUd0LlsqdUM+XxfJUc=;
        b=VOe1ZwFVnX28VHeGLYklDJa6Lm6Lhu0RrTuXsMbFGPf102NM0JXpJ6nZNtWyUunHmu
         pWzXk+EJOGb1pjdTtwyy7eDZyh6ngY8wEIQe+pL5IPY1EuMsVpWthlZ40JvtEg/U7Don
         Wh1bDawbA8Ub+BLccvHOIoIh/itSJVN9z94frPB2d6GfFy4xIkrVgp+OPK67qKBQ2pOM
         RZmO4nOSCI7Ee1AtqAdiZ6HL0tIdpCw6ud3j/E6u8btddWAXDCMisS5cz4MWuaG3hdn5
         UFMie+f/hFjSU2tpwLqJZBZJNnOnRs2FEyZrQLmexdjLAEpjpDZ2gfLWc/J8Vd/43hVH
         GkbA==
X-Forwarded-Encrypted: i=1; AL+hErGeLN51GQ9WBZwLQSNI7YMYfUP76V9KJL8ReUJQBv2dT7JJeux6HTCv/NcuZMHMURGkzNrC@lists.linux.dev
X-Gm-Message-State: AB4q+uEvTCuw3h7M83fpjmEPRRCsM8G67HhIQH1M+asSUx7371KDLDiZ
	87Sw7Lksr55yYmhzjgXLY5jRnXBEpynjUBDlY02ahV57x0Vu8bt6SBo2
X-Gm-Gg: AZFdTZe1RtD9neH3yhR5RehCVuGVXsw1eJ5FBWXXyUiSc99ugYFih2X3OSWOrr3U5Hz
	Oa3s3sAL1WV/MDGiZi2FnNqvsFVp6izpWo3nYSqkKURlfoxrKoCVZvvUbIxwHQPkPsSl2iA8IS2
	pklv10YVwWUIarCoEOQYLNUJmbuuy9tycRVc7NQCWc4q0Ic0VcXKqffb8Uw84wvPIfaJrsrJ0xd
	rIb2ZRheWl5mDO+it9uV2Ats+TphPRUPCCoZDIztRKbNWurRQLxxt4HcaMc7dMjI7Gioo7P47UN
	rF1OBTEwudRCGeuLjJmwLUfRsT1c6F6aKdMC6Df1gcFVG1gifj1wFpELiwey6q5LIROlEjjzM5z
	OSsqtkRz2tJ9AWZVqcthJ/P2ZK3IBMFm2oYEZM9MJgm8MHS1qOKK7wbVJLnkRkEIwY52wRqCna3
	jRgKZ6XIYtjrfL2J5yWjO5HB4GdQoM/SGpscoce/I1NUZbtJFhMKzc6ZGv3Tg0VG/x+C/DfHwIK
	lstVge37JyHfpGX2NaOUdLOhQICtx/HwNQRByBbRz6wj8DeXZz2ptLa3klgcqDzo01qKRKXP3+L
	o23+QfhDylB8seMdqOtfwP1rNAxQWLAovSxyQHjtrQ==
X-Received: by 2002:a17:90b:2b4d:b0:3b3:a6b0:8991 with SMTP id 98e67ed59e1d1-3b5e06ef022mr5093811a91.60.1796490274508;
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm9270490a91.2.2026.12.05.09.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:04:34 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: Theodore Ts'o <tytso@mit.edu>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: skip gfs2_dirty_inode in PF_MEMALLOC context
Date: Sun,  6 Dec 2026 01:04:24 +0800
Message-ID: <20261205170424.3686244-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

When VFS marks an inode dirty, gfs2_dirty_inode() writes updated inode
fields to the GFS2 journal by locking the inode's cluster lock (glock),
starting a transaction, and reading the inode metadata buffer, assuming
the caller is not running memory reclaim:

	if (gfs2_withdrawn(sdp))
		return;
	if (!gfs2_glock_is_locked_by_me(gl)) {
		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);

When a filesystem is mounted with MS_LAZYTIME, timestamp updates only
set I_DIRTY_TIME on the in-memory inode instead of writing metadata
right away.  Since commit 0ae45f63d4ef ("vfs: add support for a lazytime
mount option"), dropping the last reference to a linked inode in iput()
flushes I_DIRTY_TIME via mark_inode_dirty_sync() into ->dirty_inode().

During memory reclaim, tasks run with PF_MEMALLOC set and shrink cached
dentries via shrink_dentry_list(), calling iput() and gfs2_dirty_inode()
under PF_MEMALLOC.  When the inode's metadata folio is no longer cached
in the glock address space, refreshing the glock or reading the inode
buffer calls gfs2_getbuf(), passing __GFP_NOFAIL to __filemap_get_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself.
When free memory sits below watermarks, that __GFP_NOFAIL request hits
WARN_ON_ONCE(current->flags & PF_MEMALLOC) in __alloc_pages_slowpath()
and can loop forever once reserves run out, while locking glocks under
PF_MEMALLOC can also deadlock with the distributed lock manager (DLM).

Triggering this requires a GFS2 filesystem mounted with MS_LAZYTIME
(CAP_SYS_ADMIN to mount an image, or unprivileged file access and memory
pressure once such a filesystem is mounted).

Return early from gfs2_dirty_inode() when PF_MEMALLOC is set on
current->flags, matching GFS2's existing PF_MEMALLOC guards in
fs/gfs2/super.c so opportunistic lazytime flushes during dcache reclaim
neither block on glocks nor issue __GFP_NOFAIL metadata allocations.

Fixes: 0ae45f63d4ef ("vfs: add support for a lazytime mount option")
Closes: https://lore.kernel.org/lkml/CANypQFYMFA8zM_PE+0omF7neUmXFJ+iHJLxpkAhWgsx_6ObCcg@mail.gmail.com/T/#u
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/super.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 04bb4cf787d4..3ec6599a36e6 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -497,6 +497,8 @@ static void gfs2_dirty_inode(struct inode *inode, int flags)
 
 	if (gfs2_withdrawn(sdp))
 		return;
+	if (current->flags & PF_MEMALLOC)
+		return;
 	if (!gfs2_glock_is_locked_by_me(gl)) {
 		ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);
 		if (ret) {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

