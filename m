Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401616;
	b=o9PbwwEqLfit3yEsCZd7M5b1iJ8iN/D1aFWErn26shOpWnm8udYLU1aogZy+YgeI4/pj
	 JN2F3yh1B/OjXcHCQMMamPQs4gKlkrDtuYgAVjI0jcadIi8barY/BuOcJl8906m/+tZJf
	 VRtgRMST8uQhgD+T9k4/U0nzIKGmHdnywr4aBhAFstzE0cDqirlCgaQ5LIieJN+X4vp3/
	 oXp4ouWPk/9r8QY8007TeX4nkruBi1QvB/LoU36GPegVgny/XLH1Hsy7zVHW7ADywN0ei
	 oPfWyC3bD9504w6I9BtWjYwjSQcb0lOZ/33PXdkW8YhhFS318vcN3zJ8BeyfCW+45qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401616;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=2niYCdis7vrh9CmTN4QPrHHpI2+f0uO3k4yCa/FGzIo=;
	b=us926nRe/OeqFNypUQ3jKx0Txjdd6EQqv/rpgPCYJkIQUzkzmU/NYKWcQVIfxSWSSXrQ
	 eyHzb5sK+9V5fBIW/s5W3ZEVL/MBErZXz472dIpRM/tlGkRTm/UxKSzb3wEg9hDZdbxmD
	 8L465VAbXpc0YI7fgxuO3kAvmspQXwKbXSaTgbanQ/UNq5vXo4h2m2pQLrm7E0RsCsgqG
	 cRyG981HIqy1BfBKJsxVd08dHYeroI5AKkaoGyHKxkvRBQjDBsxGa2vyDkX2uDBcKTlC/
	 HfjtF/wXZslj8tAJPscYHnNYIB4mifjPBxDqbnhFrfgA/f8NpDPE1LyFEf2GL1ow2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="bJA/70Rd";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0134606A322
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 16:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0134606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJA/70Rd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796401614;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2niYCdis7vrh9CmTN4QPrHHpI2+f0uO3k4yCa/FGzIo=;
	b=bJA/70Rd5h71gMbLLZt2uZFROnfha0VIbYjYyxZC4CRQSBt2Db84Su0qas0MBKxK8tSAwR
	EJLQxz3gKDYDY++EZO4wU0N11356QHHFtgESWQefpx419QV88NHQZucf/HLAYww6RHaiHX
	2P588uDmeFBftyP+wX8z6EeDlDhfM+A=
X-MC-Rep: binary re single
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-685-MvFs9uJQOFCOEJBkzWP61Q-1; Fri, 4 Dec 2026 16:26:53 +0000
X-MC-Unique: MvFs9uJQOFCOEJBkzWP61Q-1
X-Mimecast-MFC-AGG-ID: MvFs9uJQOFCOEJBkzWP61Q_1796401612
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6768601940bso3662009d50.1
        for <gfs2@lists.linux.dev>; Fri, 04 Dec 2026 08:26:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401612; x=1797006412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2niYCdis7vrh9CmTN4QPrHHpI2+f0uO3k4yCa/FGzIo=;
        b=NvCFHslPQc9ZEhTQeTvbfk5u1241yTIVByIIRpDMKET9GOLfgcsGq4YyEeNQiZhcHW
         CCUsTgkinpYEzmJIqX8SPXPRadLTrNCP7DISGDgfaMLJhhuSpGhybOxV9VrK55Ki19nC
         eYhL3Rb2XilKz4IDm6e215myGBH+fLQMNl+RrkJsQZxUgDAVPxBNFULksbDGPw+pdhkN
         jI3UP12P4QGJ9P4c1i2bAriC4HV3slrZDxX7Rwzqt8iyd73AAQ7IPmc4mUvxrB1rLxVj
         /+4+k3Md28aguYvKKxesPfrcJyzB3pJWS9rupCc57OjfykpxRY8o52YMxnij+dJlQ7pY
         /O8Q==
X-Gm-Message-State: AB4q+uHPwOmIiwMlWAcl8iJBDA7DDBthkEP9wB0OTyZZuEEcLyPFjdGo
	d1a982zS00cAI5G9TjGMUWaZP8Sj2M3UHvvNn8pd7LY1882Rssbn0jsKTDW3Yhbd18U5n4izxxj
	/V3CCgZFru1bTN17ORFGeEiWzEtqgRgt8TbpiCTIoyblBMY9z2GdvAHKdHh9Dxp6LUH/a4HdpcN
	Cj3T1bY+6PDLMuYFQEIxow1ZGM/2rRGg==
X-Gm-Gg: AZFdTZfZMi3DsqVTliZjhDfNF8Trye667rcSt60k7ItR92MOG5VgP4bTFba54J0sR5T
	0D8RFwyROv7TXpLKfBcsZD44n1NPYDg1dZGFC7btTysxMF1ecLH3Xbdl7hfoMuwwdpZnX0Y+2T0
	qMGJ3+oRrJuZiNIWuQLZamAs5/zBzGf4o8JKoTk9crR1RvENJfLl34Yp4ovs7QpdYLsXAqxLgTw
	JmlBDooe26iRl6AlXvp6BeeUI4zkicZ+mZsPosCbys2HA==
X-Received: by 2002:a05:690e:1408:b0:67d:bd80:3dcf with SMTP id 956f58d0204a3-67ecdfccd90mr3312617d50.27.1796401612181;
        Fri, 04 Dec 2026 08:26:52 -0800 (PST)
X-Received: by 2002:a05:690e:1408:b0:67d:bd80:3dcf with SMTP id
 956f58d0204a3-67ecdfccd90mr3312604d50.27.1796401611628; Fri, 04 Dec 2026
 08:26:51 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202155751.690482-1-mark.syms@citrix.com> <cover.1796393524.git.mark.syms@citrix.com>
In-Reply-To: <cover.1796393524.git.mark.syms@citrix.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 4 Dec 2026 17:26:39 +0100
X-Gm-Features: Aa3M54pRdPrfLCPGVM-34NC_7BzTkoiGQI6qxny6uYH0qEQZOp-by1hfCxa4Kv4
Message-ID: <CAHc6FU7ec8extfxAMB6Nfr8FneE-LrtorgCd0iqhGvWkpdrWKA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] gfs2: Revalidate the cached writeback mapping
 after a punch
To: Mark Syms <mark.syms@citrix.com>
Cc: gfs2@lists.linux.dev, Christoph Hellwig <hch@lst.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: g6hv3WPQAUl5lBpCrGAEHUBEccSpm34JnfMBOX8g1fw_1796401612
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:09, Mark Syms <mark.syms@citrix.com> wrote:
> gfs2 writeback reuses its cached mapping across a short-write punch and
> reallocation, so the retried data goes to the freed blocks and the new
> blocks keep stale contents. Patch 2 fixes that; patch 1 is Andreas's
> punch_hole() error-path cleanup, which patch 2 builds on.
>
> v3:
> - Count allocations as well as deallocations in a u64 i_mapping_seq,
>   updated under i_rw_mutex where the inode's mapping changes: on
>   allocation, unstuffing, and at each transaction boundary of
>   punch_hole() (Andreas).
> - Set the cookie in __gfs2_iomap_get(); check it in writeback only
>   (Andreas).
> - Add patch 1 (Andreas).
> v2:
> - Refuse to reuse a cached IOMAP_HOLE (sashiko); add Fixes.
>
> Andreas Gruenbacher (1):
>   gfs2: minor punch_hole error path cleanup
>
> Mark Syms (1):
>   gfs2: Revalidate the cached writeback mapping after a punch
>
>  fs/gfs2/bmap.c   | 53 ++++++++++++++++++++++++++++++++++++++++--------
>  fs/gfs2/incore.h |  1 +
>  fs/gfs2/super.c  |  1 +
>  3 files changed, 46 insertions(+), 9 deletions(-)
>
> --
> 2.56.0

Thanks Mark, I have pushed this to for-next.

Andreas
