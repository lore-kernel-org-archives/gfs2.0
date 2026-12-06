Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558685;
	b=e4YMWibHnfQKrDh4Qewvy7GHOvnVr6hCBayv9RoSdqABT9Z5l+bsYDY039ZixdPzhb/6
	 d6P5oidAOk2XIf+ygVStZkHo/2MH/L2L7iKLIr5yGsHcAZYrXFZIWALhH25XV/A2xyYHS
	 wEX+FpCtnwYu2Bqg5j3M6XBYYVQc89rPmoRmlW2xwetw9Uh/7kiT8uX/Nq6KKro4UZtcd
	 e9svX0IsBsHO86sSHbSyFLdKd7xSLBcLRYRbw8DxzbDI9PZRA/yKT41zdHus9rt1CB1Xl
	 a56gUjAp5mioUWr5eXaG47DafdUYwxJiNhy0tinXN6P+bxsRkDJBn5boxms0h8Dlptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
	b=2bnkHY6tqEx+rqNX/9b7fvkwBmP2kpYXbEYmWskrJJUQFscVDR1dw7sFHZuiKkltAdmg
	 u7aTpUzRO20TXxaLvxTyKp78hJV21AdOpajtX0jZxTEP99cHVssGGxYgvxVk+0WhXBfMY
	 5uxl3q2vWKpzBbWyN9vap7jD6F2Wm5FRXtAQmSklM1x5ORzzlWzkmfaDt5S9HPwgGm8Qm
	 b5lGxGyGp+9Ws+UTKlVzJT/U6QzE51vgufgr1+2txCQiKR/4UbFC5idOg+eVWTYhDufMj
	 3GkPibVngHsJuwNHjwTjxEJNIj7MiGvqnsrUyWmqlqFb0HFEdMgLmoMSmgFPKFCz91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwxRLWQh;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE51606A322
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwxRLWQh
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so95013b3a.2
        for <gfs2@lists.linux.dev>; Sun, 06 Dec 2026 04:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558684; x=1797163484; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=wwxRLWQhAn0fK7Jd2Njm3XwD0SGX0MAzzqEq0HETiNuqRtLOowb1ijdNYpr9k8TkQX
         Zse51vfeI6eOXcuxuoo5TuIzCD5EoXyBWT0V6WNl89l81EpZAldB/gDiHAOgb3LDonTV
         QVtXBXmzW/1S0SlBc1zl0MChLgB+9tevOj9Bfr7Rjl3QndV7KqMgpxFfJqAdoySatZzH
         oWeCMF2kPPgYGARzYTgjtpFk9sNL4huTh0lT/EWb/d2GyKxGVG/UwkUxt1+IcFwCFLcc
         De+LqgqWRzOCE8JO4XQdEaWoVu1aonl2Ox1AawNJeXJ0BBTsEzMGIUmPqBG4hBjRQ2i9
         XeRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558684; x=1797163484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=grN+lJ3uHPzeQ6B1nkJA+egV6lCPfOFJ4zOCuoBDRgKBCbXqZEDr7v9zTSH9BMZJ7b
         gzp/EfKSAbkCYlE0IiIZu9wXv0sYbwN9GrUjMR6CWVlblmt8SVKGDOjF5oME/NFUX/iu
         XsqZWe7T+aA3Kw+U2LjxN1CeOaZv7uknH9+BScvug9+KVpwnCuecN6suj/TAWTjHyihm
         LOjTnIg46t26xxRuBUJUjrZSX/b0XlY2JgpyCzvJqQtBj6pQZ2xW7JSsEYvdhCMjw86r
         Q9gm4PJAd55HAPDKG8ZJMy29R7XPFIGRKPLTykONZVzm8dg+P0Dny8bh1mkNVtimf3bu
         mMqg==
X-Forwarded-Encrypted: i=1; AL+hErEqGIbgKTyE4jtdAy2wHD0f5uhQ+Wv3NP8v/ePM7B1znirrhgUj6X/P657KFvdgCGzYslgP@lists.linux.dev
X-Gm-Message-State: AB4q+uEUpzu2nx4zDDHvZGgdbPQhkUgKiL0RjH+N5KSkzYzuVGd7/F2Z
	EMieTHzLHEgwudc5pqYEpa2I/s67dakHnaKNe1EDHLkphc9+UvbvG9RT
X-Gm-Gg: AZFdTZewijgHou6TLptUdhtpgfF419Nwf1TX49WrmNFIeSlgeLcKkvzd6ocMhUEpryT
	uj/gdckieUKv9XONe5acBl3zIPoBKrX2dyAQ/+yfF7forOErSGAueX76jS5HVZM2qFsjXLBLLEZ
	plSkKMc49dyf5d+7szCo6nmc+7o5eWvHs1yQr2pExrfbLaI7Lf4ANl/5H2WoDxNLpynH635QlvW
	Hy1JP3lMpgCIqdEFZ4lEzB2j4KN3qBmP+9VoqRcuBptUBIBqz8a7T58WvPvSyzBc7LTKOZvBrKR
	H+7UK29CKFw8EdercFzHIJyuKPBeDJuK3DqSOPq5oyYldlpqXN05Hmi8vmjQFAOGjygTwZOp+3N
	16T+37YtIVPw1TBXOp8QEiSt9M5mIpOXusJNdyiQLjp1l+DxAOJTICBzAIm9D3LI8eX39tI+Pf+
	alY31uly+pv//4IKmux3yxYWvU8UhN2Q1SUT8UlBNF1tp5tI4IcZni78XkpvEGFP9nqI19+PGjL
	0UkMSsWE3m6ZnWJQhcXB6I17YxVvSSAg33f0M5yzPUx2RKpcggnjTf0GixXUeusLcTQ7o08hS/z
	8RjqJGGkSh1bhF0AudsEj7XHVkiz8L0w2U3mOesNpw==
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b5e067af39mr6837667a91.39.1796558683954;
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm4726463a91.2.2026.12.06.04.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: David Teigland <teigland@redhat.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: free loaded journal descriptors when gfs2_jindex_hold() fails
Date: Sun,  6 Dec 2026 20:04:36 +0800
Message-ID: <20261206120436.487394-1-r772577952@gmail.com>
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

GFS2 caches inode metadata in per-glock address spaces whose glocks
hold raw pointers back to struct gfs2_sbd (sdp), so every glock address
space must be torn down before free_sbd() frees sdp.  During mount,
init_journal() assumes gfs2_jindex_hold() leaves nothing on
sd_jindex_list on error:

	error = gfs2_jindex_hold(sdp, &ji_gh);
	if (error) {
		fs_err(sdp, "can't read journal index: %d\n", error);
		goto fail;
	}

gfs2_jindex_hold() loops over "journal0", "journal1", ... in jindex,
looking up each inode via gfs2_lookupi() and appending a struct
gfs2_jdesc to sdp->sd_jindex_list.  If an earlier journal succeeds and
caches a metadata folio while a later journal fails lookup (e.g. -EIO),
gfs2_jindex_hold() returns an error with the earlier entry still queued.

Jumping to fail skips fail_jindex and gfs2_jindex_free(sdp), leaving
the loaded journal inode, its glock address space, and its cached
metadata folio alive past gfs2_fill_super()'s free_sbd(sdp) call.

When memory reclaim later evicts that folio, gfs2_release_folio()
recovers the freed sdp via gfs2_mapping2sbd() and calls
spin_lock(&sdp->sd_log_lock), causing a slab-use-after-free read (3168
bytes into kmalloc-8k).  Triggering this requires mounting a crafted
GFS2 image (CAP_SYS_ADMIN) followed by memory reclaim.

Jump to fail_jindex on gfs2_jindex_hold() error in init_journal() and
remove the now-unused fail label, so gfs2_jindex_free(sdp) releases any
already-loaded journal descriptors and their glock address spaces before
free_sbd().

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Closes: https://lore.kernel.org/lkml/CANypQFYTi2tsHRJX2i=KMvSXy29ow5v9xj90cB3a5B-Jd5bygg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..cb1b8ab65bb8 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -713,7 +713,7 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	error = gfs2_jindex_hold(sdp, &ji_gh);
 	if (error) {
 		fs_err(sdp, "can't read journal index: %d\n", error);
-		goto fail;
+		goto fail_jindex;
 	}
 
 	error = -EUSERS;
@@ -826,7 +826,6 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	gfs2_jindex_free(sdp);
 	if (gfs2_holder_initialized(&ji_gh))
 		gfs2_glock_dq_uninit(&ji_gh);
-fail:
 	iput(sdp->sd_jindex);
 	return error;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

