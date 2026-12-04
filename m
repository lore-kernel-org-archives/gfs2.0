Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342701;
	b=A0GjSr3rjtKJlLP8yw2ZqF5LI2dWt6PqaXQORHT2+n4FJ2dn2qFuNHt4GX7x8aeWBYL+
	 YuZKmfAUdrC9t0p/13wYbq0ODkk3XCK2XtY3aN9xY/1Wi01v9fU0TB343BM7fMxUUA4WX
	 y8ekUEoPUkQZ1YsFxtxC7PltlqZvK4A6CY2o0S2EuN35nJOPvjimqqbzC40Svo/HCsuoW
	 zL56+FlvgCt98auEd00kb95JIoHluZlLha0Hcbm3wVxsmwWw2rFsTzK1rOMwl53Pgnoz1
	 pg3Zk4BmDSGg9jmnF+T9tz41hx34TlD2V7HKiT3rDWHLy9g91+x+Ln2EkV77SwaNEYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342701;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=POey0JRItOzF9Or6S345Lay4x6K3DN2gHIcpO8fHbQc+RilqK5RWd9dZ/lnj5GV6uCSg
	 by0P7SrqjaEQbGGFA2KvnxWDn4QCoWwYpG96jwB7/RoD6LU9DWZ7b6g/cLO8VXIz4d7Kh
	 lRbqeBwWFcidrOf0j5F3pELWZDM0R6/cBBHf57Q1IF3HGA8VXA1S7hJ2wh10Zmn0MO9rm
	 lQbE1kRlIIh99e+HMMcnMTLpLtBthT29nriE0rm3tzpMT1jCUEgZBvFt0G6oYZ3WwqQ+p
	 LMsD95eSY3wccOvVPEGfdJE8pCR1NMfpIPyh6mloc65esPf4MrQq448uTrMZ9MxJJ1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PTQcvXB1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E35606A333
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 00:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PTQcvXB1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796342700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
	b=PTQcvXB1UU0ZwQ0jwZYQrqraVo+lN/GohZi6y6qjxPjEk5rDt+7eTmPBh/UU9ru1YGgTei
	Ul0QqdCVJ7NEMyDI+Ks5Eqa47U208DzWwoyJXjcgJqf6oxzuJBcH1pCGE3kCqR73xqKiNp
	oAE/LuHbTVGcZcBk6u2jiZgiUzPQ36c=
X-MC-Rep: binary re single
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-686-XNzFdd7GNBGKTgefh75dAw-1; Fri, 4 Dec 2026 00:04:57 +0000
X-MC-Unique: XNzFdd7GNBGKTgefh75dAw-1
X-Mimecast-MFC-AGG-ID: XNzFdd7GNBGKTgefh75dAw_1796342697
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67de1a8a5e7so716822d50.2
        for <gfs2@lists.linux.dev>; Thu, 03 Dec 2026 16:04:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342697; x=1796947497;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BVhLFxYxZTG26CxDUcUOf6tI0b3ZiPA9l69sbjVHRr0=;
        b=UjoUgpWtEMFa1HMj7ha7yEybUUAUc94U02NkKUbFezRB5AezP9Mn3zJ4LIAmUg4i2o
         jlwYWQtN82e0Jueew+28My8QxrLEuuPQGPNswpHthXh+BXpEyJHYR52JsRInaXiXsAd3
         2ysCAGIvqA3gQMx+V1hxr55Yi58IzqQJZFqSv6LLL9H3SxTQxrlkhkRaB32HO1yAlsuI
         r/kN1z/SuS9p8fr5VE0cEnL4vJCtWZr0OUOoPetsrF+uOlgPy9bYrKRJKvJ7AqTOUpo6
         iQvH0q5gSBc96I7XVuazfVCsEjMoCN3AV33i/KMAvzTfgKuZX7tMolcUKc2MP8z+ta6V
         D4lw==
X-Forwarded-Encrypted: i=1; AL+hErGLRNRl2Uhilm4hQgNR4y9v3jjsCtRNNfO0tUKQFNKQmXO0hFOvFpjZ2Q+meJWvO9uq1eTc@lists.linux.dev
X-Gm-Message-State: APuU4Z+fdb9ex9K9p6NaMf9VdG4Icr8hLnZ9kt8C2U2r2mb+sQK4UGwU
	omTZwH73cCpRSN4RygJUTbvyjWXU1UY00JaMkBcnzmdbujSMTMl+j+HVzVD62AdGArnVQ3YnRLN
	Fi7L97w5f2MIUef+DdA7hqsh4tU9iObhg6rIIbzwI45/YyrYzsdGbgsKiuOQZxP0bdbH7L+XAut
	an+LIYdz4pYQHlVtPplyrk38uBNcts8Q==
X-Gm-Gg: AZFdTZcd6aMNvuIQh++ryudin9feW6ZvxXw/CBFS4xAt7/B0y7j4Xa5OKG1+nVrpNgJ
	eh0glQskN5BAB+PTPEyXdWm2OfRPCibxZd3wfqwrRtoouT/q7g83QOpX6oOVhDDzDugAFggFcO3
	f73B6iW9hQf5qevnI3CJY+HDzGaR8c9HYs3T8bAu9FTNi4Bi4/SJ1BUpOgCHN33DKaO3aIk8Avn
	zqB/YfRlC+6vSiO1gQspX5/Ls+M9JlXb737eJfmuWutyA==
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id 956f58d0204a3-67f7242cecbmr263839d50.34.1796342697160;
        Thu, 03 Dec 2026 16:04:57 -0800 (PST)
X-Received: by 2002:a05:690e:169f:b0:67d:b6d4:444 with SMTP id
 956f58d0204a3-67f7242cecbmr263816d50.34.1796342696625; Thu, 03 Dec 2026
 16:04:56 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <179632380570.3852104.9882872917590234700@skku.edu>
In-Reply-To: <179632380570.3852104.9882872917590234700@skku.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 4 Dec 2026 01:04:45 +0100
X-Gm-Features: Aa3M54qsmAq1HHodAOcGklhTZy5VlhCFCPgqSp9FfF5VG30_oEcxF42iFA7SZ2s
Message-ID: <CAHc6FU5Oqp5daz5FamOJ=MiCAX2n65FgTXJLid9W03SAa=20TQ@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: validate log descriptor tag counts during replay
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, 
	sashiko-reviews@lists.linux.dev, gfs2@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LKslzfKpVpNkY2fhkyzyxXqmBkjV807mX5dwcdj70-k_1796342697
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Hello,

On Thu, 3 Dec 2026 at 20:52, Kyuwon Cho <kyuwon.cho@skku.edu> wrote:
> Journal replay trusts ld_data1 as the number of metadata or journaled-data
> tags stored after a log descriptor. A corrupt journal can advertise more
> tags than fit in the descriptor block, making the replay scanners read
> beyond the buffer.
>
> Validate the format-specific tag capacity and the exact descriptor length
> before the replay-pass check. Besides protecting the tag scan in pass 1,
> this prevents pass 0 from advancing with an invalid or zero ld_length.

I see where you're going. Shouldn't revoke_lo_scan_elements() receive
similar consistency checks even if it doesn't overrun any buffers?

Thanks,
Andreas

> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Perform the length checks in pass 0 as well as pass 1, as suggested by
>   the Sashiko review.
> - Add the introducing commit for databuf_lo_scan_elements() to Fixes.
>
> v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.
>
>  fs/gfs2/lops.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 657edd406dd1..61cc39db4437 100644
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
> @@ -1000,13 +1005,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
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
> --
> 2.43.0
>
