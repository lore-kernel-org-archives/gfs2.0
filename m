Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479319;
	b=jGi7HA7LRTL3x4v/r6qIISj5T7T2atd1nAXdQb7i4+YR4JYQDzXvlj15+adfMPYvmmVl
	 89ugSar4UZY725pw2OSG0H9g9Lfg0bgNOIB6do2jXp/c2FNYfijyBLQbxXf71ML3Gm16S
	 SUPlW6vYvLdQEBHU8Nq4iWziz0QQsVROIRsN2FE5UG6cNP63Gy2TV14yvz1LIeN6cU/MV
	 U9eS2uzp0Jx7sHcEpsRi8rQhOTTeptbHJ/VDQidMXduYcJrVmfCytoWxrmlF0X1Gd3HJR
	 DvvOpaks5mPJU6RHzJPGaAf71Tj4gAtwtvqpI053Ec1mL8q7g7Zv/MqqfHFoLC6L8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479319;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
	b=GpFSca7KmWTxxUN+VUr8ZrugvpfF69M08t6nDaJN1VLP89pbM5tQ6DM+b73gYjtR3/5X
	 4mXp86oBaUKg5aJ5t/FQuU8FovIEjogLMazrIrHoxqUQqSfI24yL9p2E0x7Xk5XHb6Le0
	 a95NwMC2TH2zLUigSFv6IE2LdaLzeO0kzbyY1TWcm9/LrjYAFU7Wzu/ItdLrjoyLgyaUp
	 Sbg6k2tC73bS23Vya1fOawD5oBgXVdkEUqnYICRJHE4fgsPCmm9QhTk1liYHXZjfG8W42
	 x/qiaeUz2mmzZn3gnMwkRfeUJQJ86g3uDZFZvWx395GaRFScO3e0nluaNisx41ixdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a+Z6QtJj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635B6606A322
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 14:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a+Z6QtJj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796479318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
	b=a+Z6QtJj3SGdvArh+nKqog6MSKUVcPPMQDYU0vQEfOCvxIVwpJmwg42dJpnQjksxkRSN3l
	8p3zard3LHycMLoAGFxgM24ERItNFtWB+POUvP3x90RZHtZ4lljSDYi5Ivl3SXEstPACqw
	tg18P2sgHx0C0jGRydp+zn6PWo6B03w=
X-MC-Rep: binary re single
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-OrhU7nf9ODKPJ7rmx9PxFg-1; Sat, 5 Dec 2026 14:01:56 +0000
X-MC-Unique: OrhU7nf9ODKPJ7rmx9PxFg-1
X-Mimecast-MFC-AGG-ID: OrhU7nf9ODKPJ7rmx9PxFg_1796479316
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b50256700cso23669027b3.3
        for <gfs2@lists.linux.dev>; Sat, 05 Dec 2026 06:01:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479316; x=1797084116;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12Xj2ZKoqzhpWLIahHMHoCectfaP4Qc89Fe+3whwA2w=;
        b=qvG+eq0IoODqyMnm5p5k+jSgeW2zhBL86IWlYTkFRNhYQxvz419ReboOrJVhQXFoB3
         Ly0aqx0VDY57ngQOy5WwOBkMTAeMbE0sSxKuN+5K6wsxuC4VykWDiVe6Xvz860NWIvdf
         yoY1Co9WtSwJwUp0wGG3ZyyDBTKFY7V3U6vFIlFoB/Ty5+szicRIU/9mBFeh8M0vL3Lx
         w2tNDe69JrTvzW5/EnLMe6VzFhDSFLwMqBWzSx1VCGLGOfWHYQA2w3HC2HeeO2b2QH7T
         IeIf2WuI6gg6be0xsqrnnXkaLtjOkr04jwcq2Ol9eWYwZWu6kQ5jWVxG16sLk0AxfsN/
         xd0Q==
X-Forwarded-Encrypted: i=1; AL+hErG5RZWO0ZAXOQKCro9a+3mR5byCkqlVSZjFWc0vrjlE7wN+3n+rQzjoEZc7okc1xalMLJU9@lists.linux.dev
X-Gm-Message-State: AB4q+uEVpfnN/fXISTNI3EkcFh8FhG+TWCA8p0W0L/e2mBy9bziNxldv
	9oF6fmX8dq5KrJxdRSM3Ae75lo6q6GJms8dsip9vIc+pGzqHHdXDTsqnnLRIXNb0IdRtE5GeLLb
	baOBc8omwUEaI2LQbK6thMcF7la9cSS3sUCDEeGAl+ftXdSdse5vXHSrCkV2A5UNpXJirQSkk84
	cvbNrcpWnYWYNid1cGtBwV9bbM2MxDQg==
X-Gm-Gg: AZFdTZeeyvTjlw0/skZddLI2QbRQm92Xya5t/tCbgvu4ByK80Mhutc2m0kdFVkREDkj
	Hqm35WN9ZHN+GmWlUTsRn3Vt3O1JxTNCi781+Q2a3rxhbQtx+6v7bNKii0vT8DKOqzXLFIrNUju
	EIn0CJG83/GgDZ+irwBIjyx9MuF9Z8gkW1G8dXDzrNbUvukv222OswZVVcvGQF6fGLS73+Qlcaj
	q2hR2+xgkAO5eFVvnzIAncB25PVZNypCgUO12pPTf4nFQ==
X-Received: by 2002:a05:690c:680a:b0:8b5:6379:ea88 with SMTP id 00721157ae682-8b660d51352mr19839757b3.41.1796479315554;
        Sat, 05 Dec 2026 06:01:55 -0800 (PST)
X-Received: by 2002:a05:690c:680a:b0:8b5:6379:ea88 with SMTP id
 00721157ae682-8b660d51352mr19839477b3.41.1796479314902; Sat, 05 Dec 2026
 06:01:54 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179637501339.1425433.12125703467334955836@skku.edu>
In-Reply-To: <179637501339.1425433.12125703467334955836@skku.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 5 Dec 2026 15:01:43 +0100
X-Gm-Features: Aa3M54ob8Gx58qiZB4_tMJ1IpMV3jriCH3OebiUU0ALpsUNTmt4rDgFSlhEr8Ag
Message-ID: <CAHc6FU5aPRJoYDOR+2S8a025_S2sOfY-Oqd5-s_rA9CYajNLng@mail.gmail.com>
Subject: Re: [PATCH v4] gfs2: validate log descriptor tag counts during replay
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, 
	sashiko-reviews@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TJxIne3gVzx1n9GfmyuxLYRDUXLkf9Ajw8yWKXjJkXg_1796479316
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 09:22, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> Journal replay trusts ld_data1 as the number of metadata or journaled-data
> tags stored after a log descriptor. A corrupt journal can advertise more
> tags than fit in the descriptor block, making the replay scanners read
> beyond the buffer.
>
> Validate the format-specific tag capacity and the exact descriptor length
> before the replay-pass check. Besides protecting the tag scan in pass 1,
> this prevents pass 0 from advancing with an invalid or zero ld_length.
>
> Apply equivalent consistency checks to revoke descriptors. A zero revoke
> count underflows while scanning, and a count that does not match ld_length
> makes replay consume the wrong number of log blocks. Compute the number of
> revoke blocks without overflowing the rounded-up numerator so an on-disk
> count near U32_MAX cannot appear to fit in one block.
>
> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
> Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v4:
> - Use an overflow-free block-count formula and validate the revoke case near
>   U32_MAX. This addresses the Sashiko AI review:
>   https://lore.kernel.org/all/sashiko-outbox-249266@kernel.org/
> - Keep the revoke descriptor checks added in v3 at Andreas Gruenbacher's
>   suggestion.
>
> v3: https://lore.kernel.org/all/179636379461.1106205.14894674361180500595@skku.edu/
> v2: https://lore.kernel.org/all/179632380570.3852104.9882872917590234700@skku.edu/
> v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/gfs2/log.c  |  2 +-
>  fs/gfs2/lops.c | 21 ++++++++++++++++++---
>  2 files changed, 19 insertions(+), 4 deletions(-)
>
> diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
> index d6876d2091c9..8dbebb432ac2 100644
> --- a/fs/gfs2/log.c
> +++ b/fs/gfs2/log.c
> @@ -58,7 +58,7 @@ unsigned int gfs2_struct2blk(struct gfs2_sbd *sdp, unsigned int nstruct)
>         if (nstruct > first) {
>                 /* Subsequent struct gfs2_meta_header blocks */
>                 second = sdp->sd_inptrs;
> -               blks += DIV_ROUND_UP(nstruct - first, second);
> +               blks += 1 + (nstruct - first - 1) / second;
>         }

gfs2_struct2blk() is awful in several ways. I've cleaned that up and
applied your patch on top.

>         return blks;
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 657edd406dd1..e08d221f038c 100644
> --- a/fs/gfs2/lops.c
> +++ b/fs/gfs2/lops.c
> @@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         u64 blkno;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
> +               return 0;
> +       if (blks > buf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
> @@ -925,7 +930,11 @@ static int revoke_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>         int first = 1;
>         int error;
>
> -       if (pass != 0 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
> +               return 0;
> +       if (!revokes || blks != gfs2_struct2blk(sdp, revokes))
> +               return -EIO;
> +       if (pass != 0)
>                 return 0;
>
>         offset = sizeof(struct gfs2_log_descriptor);
> @@ -1000,13 +1009,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
>                                     __be64 *ptr, int pass)
>  {
>         struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
> +       struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
>         unsigned int blks = be32_to_cpu(ld->ld_data1);
>         struct buffer_head *bh_log, *bh_ip;
>         u64 blkno;
>         u64 esc;
>         int error = 0;
>
> -       if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +       if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
> +               return 0;
> +       if (blks > databuf_limit(sdp) ||
> +           be32_to_cpu(ld->ld_length) != blks + 1)
> +               return -EIO;
> +       if (pass != 1)
>                 return 0;
>
>         gfs2_replay_incr_blk(jd, &start);
>

Thanks,
Andreas
