Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886164;
	b=KejapEfwbofhRbtyz6JJ7LNLdeiWBO7MTIrJs5El1Su2j0uVZvbWX2v1EGNKvGwWh8zh
	 Hjg608nL2W5R01nqn9gz4KRLV0jyCgvQS3xDtbC2NVxBZOlFgJGuQTcxXOOu+yM6iiUTS
	 7nFeXPOyeKCQbeeYP3O5v3Sr3ZfoZIp7tIDGlDJdwkkCKcIZjrPy9H/RjLdjOz70HSK+l
	 u4C1bHtqpoxvJiSdg2EuOC2SqPfRirwGhP90+6xag+DXBjXLuXtmTO3ctEFe4cOD8xL3e
	 N5RPlN4hc7CIx9htDe/Q8xgOtnJov2KX7w9/XhOrxBj4sPrG9tGI90ZY9oSk51NAIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886164;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
	b=B+iH2m5xKScw88wNXzbQPR9VTn5oJnrmXtMt+5cJtk9LahI2OGitp2pdxxBcVo4XYNh3
	 flEHpOVOQqcNDILQt/cDk45Y5YKjFKiYOWuJO/xU+V1W7pBjnjKn3KafBxw6o2v91RiCG
	 S6728dwgpbRRHUGCtI0pdra6YE+5GACz6/IRHcdeEmm8P9huenu/j1rCRJeRiJkBgz+LD
	 kGcmPf1zuYjtmOZ6OeNlwYGfTYmR5CO/he4Pt7/KmEqwk4y0bRW7HGUbyKaa/yglrtOU3
	 SjhgZUT/fpXZBR8QlOwRtdWpcJm4+y6WM9/2JSHXUdBImUbvhZ+LltqeiOfg3Mfrrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tgl8pTuL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470B5606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470B5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tgl8pTuL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798886163;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
	b=Tgl8pTuLILz1L1dM0T9c5aoVpJsFTIerd024kS3ty6HkjShkGFPgVVnCoHAWrk2VIt3zrQ
	nk8Hmnw6P5Jkt4ChFegjdxcmL2WWIxC0tqcL4Myjbvo3h3z9A4Bn641oFfHNhloo992Ra9
	bLXRCW2ojRGtD0Xt/hKlJI/q+0YeHMA=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-529-_9kJLtBHOfyjUL3N5angag-1; Sat, 2 Jan 2027 10:36:01 +0000
X-MC-Unique: _9kJLtBHOfyjUL3N5angag-1
X-Mimecast-MFC-AGG-ID: _9kJLtBHOfyjUL3N5angag_1798886160
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3cdd8d67113so6545391fa.3
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:36:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886160; x=1799490960;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
        b=Dz7PwIxtb1Mc2DWzopzgxx3R5a4eiBVA7dFtiOKuc787x2LHh5UD3qN6UhsvqNqF2I
         E6wAkqMcE2NqQD5l7Rpmu6VakFoI4GsS6wPrprEHH6IvJyysgDoZANSVlTmxIOjxesAV
         eKYseMzKhvAniJPghzn51WIXvi0JUvcCaR8OXE4oPyRMnxc2PQ+jY9Eb5uTfeK1GaKJL
         cbrnmE8rUAA96B5OJ5gjlV4v4gEE5pJfpFrocRd9niOZmj4Vxb6AL8lOmmzpACr/C+BW
         IPSXIigRRgiL/AEIact6BqRdtyMlEjSx3NSetomZLL7k8m52A7OYsXN+e+Z1saEnERbO
         +f0A==
X-Gm-Message-State: AB4q+uGWqzozGZwMpxvSna0nNypPGR+Rn84QTPhdv6qgDYbCSoaK6JCy
	vdDlYPO2NcjOpLInmIx+nETnXMPtpKfJT1l/iSCnM5ErkAC70pDRCCjGkEuwKqpHGnQSSUhpqeg
	FwhuMvXh1zED6yBC2MO5271gBtnT1KRRmzeeCllcXq0LJALPVAIu+Ky5X6kLHJcKh7MPHb7ztCc
	2+VnCgCI22LLN0htMtnB82ygu5ssb98g==
X-Gm-Gg: AZFdTZfIABh/np+S+9pouWtHw8MTAXpHm0W0pRAkDq52tmi8v8KLOqIsv5+xGtldJKI
	yGbswSGadevb6nbgFJeaO3gT3j1Xs4/wkdN81jShVJgLBrovyFM5ISlKzhtuiS5x82+iYY184ng
	4AgA9w/cFcifM1/TjE2i5FZQF/M2pQeqD1+2YS+7pbnOuWWeyv8K9mRUEAMhnArDdwaSDFXPvXE
	B6GZka2nLByRS0yvA26EAfOzQ3Mh7PUItlc0ODgB1oye0Jmwpjzjir+GdDwyr5WhLQhVYZw2Wxt
	2p5swwLzZ2Aprd63
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:3070 with SMTP id 2adb3069b0e04-5c5ccbe330cmr6742289e87.11.1798886160149;
        Sat, 02 Jan 2027 02:36:00 -0800 (PST)
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:3070 with SMTP id
 2adb3069b0e04-5c5ccbe330cmr6742284e87.11.1798886159787; Sat, 02 Jan 2027
 02:35:59 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228171513.467827-1-sashal@kernel.org>
In-Reply-To: <20261228171513.467827-1-sashal@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:35:48 +0100
X-Gm-Features: Aa3M54oiIfXkOIfgN-Wcwrbzlkl8fmDZBFVZRVpSs2Ra5sKGF5hEO93qETx1MUI
Message-ID: <CAHc6FU6sQbNA+bOgj_kesy2ciTeNx4gvAS4_YgAB_2iNW0TTTg@mail.gmail.com>
Subject: Re: [PATCH 1/2] gfs2: limit the fallocate chunk by the journal size
To: Sasha Levin <sashal@kernel.org>
Cc: gfs2@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
	David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G7Lo9N1Ay03c5EZf1PVUXONZLwCgIM5Bj14_sjnR3bw_1798886160
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 18:15, Sasha Levin <sashal@kernel.org> wrote:
> On a filesystem with small blocks, a small journal and large resource
> groups, fallocate() of a large range fails with -EINVAL and
>
>   warning: assertion "tr->tr_reserved <= sdp->sd_jdesc->jd_blocks" failed
>
> A range just below that size is worse: the call never returns. The task
> loops in __gfs2_log_reserve(), cannot be killed and keeps the inode
> glock, and gfs2_logd spins on a CPU. With 1 KiB blocks, an 8 MiB journal
> and 2 GiB resource groups this starts at about 900 MiB.
>
> __gfs2_fallocate() allocates a chunk of up to half of the largest
> resource group in one transaction. That transaction reserves log space
> for the indirect blocks of the chunk and, for a jdata inode, for its
> data blocks, and nothing relates their number to the size of the
> journal.
>
> Limit a chunk so that these blocks come to about sd_log_thresh1, two
> fifths of the journal. That leaves room for the bitmap blocks of the
> resource group, which are part of the transaction as well.
>
> Found while analysing a report from slockdep, a static lock-order checker.
>
> Fixes: 3921120e757f ("GFS2: fallocate support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/gfs2/file.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
> index 3798ac4bce6f4..4c8971349ba85 100644
> --- a/fs/gfs2/file.c
> +++ b/fs/gfs2/file.c
> @@ -1286,6 +1286,16 @@ static long __gfs2_fallocate(struct file *file, int mode, loff_t offset, loff_t
>         bytes = sdp->sd_max_rg_data * sdp->sd_sb.sb_bsize / 2;
>         if (!bytes)
>                 bytes = UINT_MAX;
> +       /*
> +        * A chunk is allocated in a single transaction, which reserves log
> +        * space for the indirect blocks of the chunk and, for a jdata inode,
> +        * for its data blocks.  Limit the chunk so that the transaction fits
> +        * into the journal.
> +        */
> +       max_blks = atomic_read(&sdp->sd_log_thresh1);
> +       if (!gfs2_is_jdata(ip))
> +               max_blks *= sdp->sd_inptrs;
> +       bytes = min(bytes, max_blks << sdp->sd_sb.sb_bsize_shift);
>         bytes &= bsize_mask;
>         if (bytes == 0)
>                 bytes = sdp->sd_sb.sb_bsize;
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> --
> 2.53.0

Applied, thanks.

Andreas
