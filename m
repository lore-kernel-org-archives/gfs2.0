Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=NDxcdq+hBMIDPNsO2yAzSyv197tmO3wpKSxSIgU27P8fNi89VVy8Vi7uOI6kccLVqMsC
	 wqIgCUb601GJ3uhTADf457kp6MZX6TvKWmduygx9jtuISJJ27jPlAIDhOHwYY0EFC3bjn
	 BodaZ+znH4W/Dlf0300Nc6mRIHVTIOchD2ENOUofwcMzpt34j7GwMEEkdGZekVRNVonJ8
	 Tgt02bRt/kKcSCxzbnNhMVw1awStGTSg0LN0gnvZXcQS+dcaB4B5durVpusvSBeFtQQUb
	 BIabFbAE4+ln3K3YKOMkf+alimilP5GfmcZsEBktbfTtydFdUacBhZ7WzzaQEWUFyBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=Oa+8D60b+wkYy846cWauEoxVUqPRtWXrQ8pfUHFcjcIMg1FUxSRaJk0K9EZidfUgviqZ
	 98c1kUVtbsWsJBLKNfksvZM1BYatYV/dwY7FR8jC6IfYGjnoZ5jIBm9jlfD6AcPkjm+qy
	 v+uKwk8G1ChK1+iCbsECOYFqHUvriBX3RO0qQmp5cMFup0M3sJhpMsvAzIIr6kXNhqzNt
	 1TY4Zb9IxL/Fgc/6ZLk2aZ+ypoZk+TaiEH6JXa9OdC/KpNkJJXHc64oQx9sR2tDsHIKcM
	 jUS7N1VByg7BqbbefiDU4DzpggL775TBfAbSa/2eNp/76P370eKo2Fv9fruOgFfT8OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE6606A32E
	for <gfs2@lists.linux.dev>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEE6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4e5c8b3facaso633586b6e.1
        for <gfs2@lists.linux.dev>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=klIo2LwuEnPSTBoVdEyuSpk1zHvsoUQWgJna5GbWiUZ0YPLbFoHaSr0FRPUQE99KNi
         d8vx+lRjk0tCL3ORELICwNiAo3uDcm7M6QraDnaxqagRRbzUSup60oM2E/pUY4oZHPyA
         drG4PFTK7BTcFIIzkSEg4Ty85IMmJ9s6ud9ekBhKbPrl2CqEb9DmooUTFCJAQx0o2Mgj
         Gv78TwVUTEyIroHKtzaxYK86vNHYMy4Y/LldgorGIaacDK+5T49M1+6gGSF4QR75F9oV
         7bHW+qL/111CYlcqlVcRBBd5R1FkarYqYb94n3C5+nYJQ6AAAi0I1uFCHqi4Zp7LUBAC
         Dp3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=V5tshy8lSUKwcE76f2pKUmewD+XSF+9knVtxdOtTs7k=;
        b=iGmSWhGZQCvRU0UV5KCofBmDPRxfiMTmcWeOBT4trzUblqIPJ/kHiE4tvwUL0hrCBA
         UZIzOljHcZ1TEymsoXdchLe/o5UiayEuGhLju/OcL4milG8p4ILcwCzIeztvBswmzqwZ
         xHycIvwGrJGxxZHhxohUj+5hMay03RcM6YdizpEMEz6CyQ+hoJUwku/OC94GLZKLbXpB
         mST/K0aRIleFuS83cMVLOnRwPro8qvVuyVH4+Lo9cVQJd8+JJ42kF8H+SG5ueujp1ZmQ
         5lEYLxfd0IppgsrRaSdhqNO3xCNPxicG1OBY0CN8qmesm5qpsoXjDdRD7wdaIool7L9X
         I1Yg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=lXrnFwZZzmIPSY0y/Jv7kvwBXkGfXj7tDiHBgNXw3Kfc9AJKzfLtFrycM0w2z7s5td
         OebbAObpolwS3aDyoc/uL+fPoUDVbJ191KWJJjSxHa2maYBUzc5i9v0ZYvMpJHlcFl8/
         EaKeG1lu8bbKwfFN89t0wKTeVr0cQpgk8lxcVS3H+0bC80vmgsTT5svwrAfHDibf7vNW
         3UiIFg1SCzS+SxR8M7ju0UrRKPO5C1oehrKaiNZarN6iSuSq4CvzwVBUJIk+FxLcnGFI
         yQ2/9jlQnPdPd/JAvAFVIUZfhFFJmoCZDPuSWMWRi8o81cK6m33Ac8UJnQuAIaH+VY2y
         3TIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=t1YzHKHtf3GIuQdtjgQh1pMsyy0MffeklZxss4AIeVHReZgUnBx3CN86pAVPL/UrzV
         9XaVPtfwyR9HPM0uqTewee2c4LDinLPmKkaXQ2CxJRP7ZVLb0CQOg+2zU+8AjdFanC1G
         973gc4/ze1gI+gR6ADEBFaiX5D8bzMVFE3xf0OnupMwHrWI7XzzvpHeiMJkPxkteo+L5
         Jd2V/qCmDUmzNCS7hmomCGWQYqCD3DihMKihw0Lc7zdPnF2i6ARuYtdFP+ehO7VBmps1
         5MyfA97xYRLBT5P7Ml/9B6wdTCeybqgZpydgF5dseCEgEhNJYSZqsLawwtrjvdF1lpg3
         hD1A==
X-Forwarded-Encrypted: i=1; AL+hErEvbcDPNAq3nAj6bfgGJRPsJmYqiMnyCXCaLS35UZhnihvNuF34Z7+9ShZDNvQTkGCRy94I@lists.linux.dev
X-Gm-Message-State: APuU4Z9Bap7moimmEtGckvkbe0nAGy+3oy9dRE4nrLU80CH2OnbDei3m
	9cuHeKDL+ykT1UAyLl5/BsEgQr3xv47mDsv2GzwmfZRogFOaxCkfWa29lUfyS0i6dWCLgNbcjJq
	/1ZwKHx4EQK+3+C1CYfR1QDMXdYMANQzXsaigRZD3LSg=
X-Gm-Gg: AZFdTZd2Xu3UShEOJm1cQ+8xsquLbTLONzXPX1PXeNsZCe9nxQoXtSl8e6Lwhv1TFdl
	xNgR8oLK6s+nYfpeApKM7uzvKigxKZBr+CKoPRVaITTc8wJw8VJ3AE/U28frYlooOXZmqXpcBFX
	qY4dnpanYnsfHHTrLt9CYG2DsBuRFyZ+CQDpQjar4esudi77dh/qHMRYxjXSYzwACBDdJbIuULt
	2wMncYp9tU17CL6p+ZH9HCIiTCzR0m/CYLrYrtD1wDSIfaRSaoBlnfu7yRHXAkuTT4J/OgZF6tq
	7pkTPq73JfFPJXZCRv6TIUOCEC6LCmixhN9nu+ye4RZZIP8MQTu8zZtYuZOkecQgIS4zTQrQbRv
	U11r/nCYfS08/OqdabVWo97XzRKVv9Duk93nsiDg9OzbgO9gKJeXRdL39
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
