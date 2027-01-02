Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886200;
	b=RVunjcD8n//gjP5qeGfbtW3LVkdAa3lQ8NVA1TPclSS0zmyIqpHB2HHPLvOYDXf5ckxR
	 veNdtp/XzDY7b+je+O4hJICjD8r0U+G2abtPG4mCKyBpYsqsHMSQ8y5l2MnIiWmGBM6dT
	 uimqbHbrneygD8Au1g8LGU5hdACsCTGMtE3tcc4T6uaUYRdl26oioj6kaG9tade4rxtUW
	 G8x8KdAvB/kfHoi71BnPL0djdg+rVL+aYw6saQCuOwdIom5nAgP6pChtETD6yftp80w4o
	 0jVtg9oy0nkNfepQC6Copp+qdqk3UWNtYRkgRoI5VU7ZdJXweKDV868fSVA2NOGqpAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886200;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=2ky1QX8tXuO4Rz7zvWnHIgR8Go53gEzi+gFIj0Njeao=;
	b=jcsmB0sZPYNpVYMkq35gCwM1hO/eozdusmAR0lDWYFjLePaas/pwg3CBbqAej0Tx/SE1
	 rFlSxEdKAWgPvqESbUgwGGNVNpsz9wY8s93ubEaMX2YRAx3v6cg5vn+zu0vtAHUidzt2V
	 gCsf9CcorHWh3kGTU+GawJIL97fI2JV5AWjH7JFgikIJTIjwZRFFduj091CB5ApaoYPgc
	 f1WY/jrxv1ubRmWGsvuDRvYPgd+pWuBfGICsso5frySUq7xj9aw5rDV/QmxGlwZTYWPYg
	 6vndCVPAUeFA2J5y/qbKob2J0BTuIG13P1iA+tfqdtl0+No99wqf2fmsYuM9qz7SdQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KKbarD9p;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DC2606A683
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KKbarD9p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798886198;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2ky1QX8tXuO4Rz7zvWnHIgR8Go53gEzi+gFIj0Njeao=;
	b=KKbarD9pJPmzj2i0jHzBCkrHi/U3sOzbcdNoaXiraw7UmQD+e+7QFLyY0LBgg9N6ISaTCM
	4I0JYnLTOmHjjL8g+zV6fyHtV611HpTlkOxdGuMPsA9ERQVs2XiR2heUJHOgW0pIxHiulJ
	aKi+lz18lgjpJhJrmT2z0I6qrre/a/8=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-248-niS1LUF5NuelsiFTPyqArg-1; Sat, 2 Jan 2027 10:36:36 +0000
X-MC-Unique: niS1LUF5NuelsiFTPyqArg-1
X-Mimecast-MFC-AGG-ID: niS1LUF5NuelsiFTPyqArg_1798886195
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c157b6cb9fso3227713e87.0
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:36:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886195; x=1799490995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ky1QX8tXuO4Rz7zvWnHIgR8Go53gEzi+gFIj0Njeao=;
        b=YEv6ED1vZDppSvqQtpkowccDBQtxhvxQWq5Bukl9BQnSmwXrM3eKVW03cr8FfpfVzl
         o8WTU6q/rIoCpehV5do3nyoBnxBr1BCk10h2n34B3Q6lWva+mEuSasSujcwf13NV9iUo
         7wXvLUDnzrfLX1u/fPfOl07i3nm98qWMIphBqxIps+38vwXAWNVlPQLZ5OgPcvGuoQLB
         yyQ2HgN3mGOpu/Reu40lLWerxCo5ElD53FlnL39pmlK7cw+2YMPzEDw8ehGdxPQa4tLV
         1/sdVjNpwiZt//1vHCSulincoHK+4aJ06gZW1wcTE/6VfkdTBjKs9+CFCoh0sd0RMW/6
         eBRg==
X-Gm-Message-State: AB4q+uHnOxOpJ7bDr2Qe+eI5UYyf+uzzOPVtMVqwipCKjR9uqJMnlkRq
	f+VceI4ch18jOhmrdqpmHA5XR8tBNrUmO/FpAfJb51c8Vm24pfw0nMgvqqKPlEROOIGr3M4WoFi
	/8nOALioyZmkpNNxx2RXBjQMeO/oKMW2QDPslVBc1KH4+QqODDuZiG/7RDrFR/YnfBL7VA6jYIB
	H/nhfNawdvWOO+yeymMNJ9YydXTY7uRg==
X-Gm-Gg: AZFdTZfcwkuKOh2AZVaAoj8ZHjZzvoLLQZPxj7zrfZUsP72ZUslpYxF717JcwhA7PyY
	OMp8cGsShnG5avEw+uJztjVq7VNAhJzGI35SdJ26KaedCt/N8FzWveNxOMGsKUf8oxtugQWEpxH
	+L1nxHiW9EDdcBFBP+x7tQ7IA1l+BndEgpU6OKNnRsRphM1wrbV/PvRQM1/TfR9WDiM142NQd/0
	Z8oIryGIiM3DOnS1nIrUpNZRQCUVdIIxttoE3yLYJxjRHuibNHaOEK/iF22OgIt+Dp0yhlPzkPR
	tp+X8wS+cqZaswOw
X-Received: by 2002:a05:6512:3188:b0:5c5:765d:e53e with SMTP id 2adb3069b0e04-5c5a3d2c993mr7443701e87.54.1798886195004;
        Sat, 02 Jan 2027 02:36:35 -0800 (PST)
X-Received: by 2002:a05:6512:3188:b0:5c5:765d:e53e with SMTP id
 2adb3069b0e04-5c5a3d2c993mr7443691e87.54.1798886194616; Sat, 02 Jan 2027
 02:36:34 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228171513.467827-1-sashal@kernel.org> <20261228171513.467827-2-sashal@kernel.org>
In-Reply-To: <20261228171513.467827-2-sashal@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:36:22 +0100
X-Gm-Features: Aa3M54pOo49o6abGtYkdG0uYiQQEcn7StMzbBwioEHI4U4aPheQqVJyr3EcC9KI
Message-ID: <CAHc6FU4vNLr2uQ58r3Ywm-B1adBiE1yU3PD50i8vCJdyqLfMZQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] gfs2: reject transactions that the journal can never hold
To: Sasha Levin <sashal@kernel.org>
Cc: gfs2@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
	David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dYLS1qEQgVjI2uCcoRgGJWlci_MZcRpJdVE34NXRROs_1798886195
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 18:15, Sasha Levin <sashal@kernel.org> wrote:
> __gfs2_trans_begin() rejects a transaction only if tr_reserved exceeds
> the size of the journal. gfs2_log_reserve() then waits until
> tr_reserved, the blocks for the revokes and GFS2_LOG_FLUSH_MIN_BLOCKS
> are all free. Once the journal has been used, the log header of the last
> flush keeps one block allocated, so a transaction a few blocks below the
> size of the journal is accepted and can then wait forever. The task
> cannot be killed and holds the locks of its caller.
>
> Truncate does this on a hand-made filesystem with an 8 MiB journal and a
> 125 GiB resource group. mkfs.gfs2 does not make groups above 2 GiB.
>
> Count what the reservation waits for in the check, so that such a
> transaction fails with the assertion and -EINVAL like a larger one.
>
> Found while analysing a report from slockdep, a static lock-order checker.
>
> Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/gfs2/trans.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/trans.c b/fs/gfs2/trans.c
> index a6e6dca8d431e..157ac6d438f61 100644
> --- a/fs/gfs2/trans.c
> +++ b/fs/gfs2/trans.c
> @@ -41,7 +41,7 @@ int __gfs2_trans_begin(struct gfs2_trans *tr, struct gfs2_sbd *sdp,
>                        unsigned int blocks, unsigned int revokes,
>                        unsigned long ip)
>  {
> -       unsigned int extra_revokes;
> +       unsigned int extra_revokes, blks;
>
>         if (current->journal_info) {
>                 gfs2_print_trans(sdp, current->journal_info);
> @@ -70,7 +70,15 @@ int __gfs2_trans_begin(struct gfs2_trans *tr, struct gfs2_sbd *sdp,
>         INIT_LIST_HEAD(&tr->tr_ail1_list);
>         INIT_LIST_HEAD(&tr->tr_ail2_list);
>
> -       if (gfs2_assert_warn(sdp, tr->tr_reserved <= sdp->sd_jdesc->jd_blocks))
> +       /*
> +        * gfs2_log_reserve() waits until the blocks of the transaction and of
> +        * its revokes are free in addition to GFS2_LOG_FLUSH_MIN_BLOCKS.  The
> +        * log header of the last flush stays in the log, so a transaction that
> +        * needs all of the journal would wait forever.
> +        */
> +       blks = tr->tr_reserved + DIV_ROUND_UP(revokes, sdp->sd_inptrs) +
> +              GFS2_LOG_FLUSH_MIN_BLOCKS;
> +       if (gfs2_assert_warn(sdp, blks < sdp->sd_jdesc->jd_blocks))
>                 return -EINVAL;
>
>         sb_start_intwrite(sdp->sd_vfs);
> --
> 2.53.0

Applied, thanks.

Andreas
