Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244915;
	b=vhAGEQwRwP3fSDoIZn2ipP88f7rzsh4jrbDWsgJ1jgnK4ZHR6qCORkt/6xX0hHk3duPE
	 yukI1cYrt+hZPUAbbg1jOUwevqwkEhAodrVxXy6deTprclTbClOOyuIbXuv8/x5Sbs4AS
	 xbFGr021pVeT6FrtkiaAn2wETHLL0RUuUtTven8CkotlrV3ztgXybXY1M+SbSV9lWS9j1
	 4PUp4CTMDQkzy+a6Zc59dwzB98u8CQ8Jh71ekPXaWZ3Pi/A5EIBMrMa5BzikltIOrxrb9
	 XtdXGG0mLOy5FKa5F6BncK84ftKcc2vvjSDdqYtLs2B98ZIVHXcDHhu8qugAsltkDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244915;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
	b=XcxzDF5DqKJvNvUAWLXI1NdZhHFPRQnT2Zc7zovboikM7YPoGbK4ibHZbbtQPMyxxqLS
	 YP+bdyU6RF0MgXhyene0MgbAYhAPrwMEuTBuVSlhTh4WH7QKiKzf5HloVtINxKqovNoDS
	 1PXWIvzRsCHJJ+0+FJ8vgDtn8myPrR7yledSETq6P6NVkW75ApYDcF6TduQ4ThyUuvKaf
	 Zur8QPQPgv5MeObIVz+ES3hEQioIZtV6JmF5O1oWlB5dYNFhXz6uaaP5YUNqz9k2a3eaH
	 9n9vdHCNV/O+iEZAt0Na7waOvUwsfr4GANv03rZNcjkDFDAufOK0Vs4SaPn6HNAjwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hhs9yZuZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D7C606A322
	for <gfs2@lists.linux.dev>; Wed,  2 Dec 2026 20:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hhs9yZuZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796244913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
	b=Hhs9yZuZ/QOU6aZrnYnQgnYnLaBPtokR7NoZmnPJiau+H9UlAA/6nAwbp3Nysbjd4rJSrj
	EyS9JXGxvGKMJ3pGVQf1r+28WVValhDhqyHpEdnP01GrLM9c2H51ExWjphU8bRp1c317PH
	t1x0GkfcyOWDihyJ6YCpWT+FVVrSa8w=
X-MC-Rep: binary re single
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-6gxKtXsCOcm9qxg0LanCyQ-1; Wed, 2 Dec 2026 20:55:11 +0000
X-MC-Unique: 6gxKtXsCOcm9qxg0LanCyQ-1
X-Mimecast-MFC-AGG-ID: 6gxKtXsCOcm9qxg0LanCyQ_1796244911
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0bf2140b7so192498127b3.3
        for <gfs2@lists.linux.dev>; Wed, 02 Dec 2026 12:55:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244911; x=1796849711;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4iwHnkUonMujYd0R7kxpehZvQ2FzPXKti72CtmgaHQE=;
        b=USSxMDH3QpQHIOZtlVUTO7ghA5O1lrPNiS8sEg1qFEE/Y4RmUbW3GuDaWSwVl9zxhF
         0NQHQvSuFAtNe1BEz0tyeNaI8V0LMGVQZlnPFK6Xp0j1vIvbhDD+6V3tC3fFdkimEmvN
         8Tmb0//OTgVjnSke4ZUvZYbW83ndmb85yd4byBQWDQWhewW6t6+XRHw8yK5Un1ecVG10
         PomP3Kzx54uya5qUI5PfhLwO9Lih3G7Sb8erItw7qUVbbGnP725V8Ruz9/Wo5+yYpzxU
         Q1DNgI5goBf3P0OZ3sDkUbhwc4SxBfKLUA1cwjMiGmuNjYW7fPZNSbPWLsRowwp+ovC/
         gkoQ==
X-Gm-Message-State: APuU4Z+Ty2XjO9AEIH6mgZ0d69SwC5GgBOIwT1zT1cK/N2/BPtr1ENkk
	iJdH1YpsV8TtDVz5imZwQIQ3/C950SEEbpITvK6R9AnST5bxDn8TdtT0gU7fOoa0gd6CJgfpnQN
	LfZZkvZVnYSkIWvlq8YIKdOdFF8Sq9+IKlLMtejm7JNfIZITjHhaXdcNJeq/akKatxIq8D4QvDd
	EMYAMKNh3IOn/fwhHgrmbKezSGx5fXhw==
X-Gm-Gg: AZFdTZfhUXAUXSvI6tB5ckRatMGm8O9xl2VxZM73MztxB2tQKkDNeV12AFd1XhunX6f
	0gz4AYfu3wyrCBF8lFJSybG128XjX2Wswr1d6LbDLeTgV1QOcg/Ji5PclGnITfJMR8A3BryV2FU
	/+Vtan/cQIWB9+Ph3My+AWFlfc0iGBHamsBVFJza5hhE1Fm7M7aJeQEmCSpgbR1nBIRGyTuJjAZ
	au+wD3hzl018LvU7itUqymDhTwj0/L6POQWVDDscc43AQ==
X-Received: by 2002:a05:690c:c04:b0:8b4:c8c5:6b11 with SMTP id 00721157ae682-8b5204f087fmr237029207b3.36.1796244911048;
        Wed, 02 Dec 2026 12:55:11 -0800 (PST)
X-Received: by 2002:a05:690c:c04:b0:8b4:c8c5:6b11 with SMTP id
 00721157ae682-8b5204f087fmr237028957b3.36.1796244910513; Wed, 02 Dec 2026
 12:55:10 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202141814.668810-1-mark.syms@citrix.com> <20261202155751.690482-1-mark.syms@citrix.com>
In-Reply-To: <20261202155751.690482-1-mark.syms@citrix.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Wed, 2 Dec 2026 21:54:59 +0100
X-Gm-Features: Aa3M54oT2sJqynTUJ5rhxHsghKRfS7wyu4hTKlVytFUOOQxYTGY6E52F-B_ZuTc
Message-ID: <CAHc6FU5qtZa3vwWD8WtPo9Hs9cG6UV14ePCnc2oNKPWutbEihA@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: Revalidate the cached writeback mapping after a punch
To: Mark Syms <mark.syms@citrix.com>
Cc: gfs2@lists.linux.dev, stable@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RMFFr31g__Ooa8mqurWBe6SSN1YIMWc-O2vx_bIsfP4_1796244911
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Mark,

On Wed, 2 Dec 2026 at 16:58, Mark Syms <mark.syms@citrix.com> wrote:
> gfs2_writeback_range() keeps using the mapping cached in wpc->iomap
> for every folio it covers, but punch_hole() can free blocks inside
> that mapping while writeback is still walking the file.
>
> This happens on an ordinary buffered write. gfs2_file_buffered_write()
> runs with page faults disabled, so a source page that is not resident
> makes the write come up short, and gfs2_iomap_end() punches the
> unwritten blocks it had just allocated. The retry allocates new
> blocks, but writeback writes the retried folios to the freed ones
> through the stale mapping. The new blocks are never written and keep
> whatever they held before, exposing another file's data. On a
> cluster the freed blocks may already belong to another node.
>
> Found in XenServer, where suspend images on GFS2 picked up other
> guests' memory. A reproducer that writes 512 KiB extents from a buffer
> whose tail is repeatedly dropped with MADV_DONTNEED, with
> sync_file_range() running alongside, corrupted 11 blocks in 20 rounds
> before this change and none after.

good catch, thank you.

> Count deallocations per inode and reuse the cached mapping only while
> the count is unchanged. Never reuse a cached hole either: blocks can be
> allocated inside it without anything being deallocated.
>
> Cc: stable@vger.kernel.org
> Fixes: 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered and writeback mode")
> Signed-off-by: Mark Syms <mark.syms@citrix.com>
> ---
> v2: Also refuse to reuse a cached IOMAP_HOLE, which allocations inside it do
>     not invalidate (sashiko); add Fixes.

I think we should track allocations and deallocations, and if only to
keep things more in line with other filesystems. That way, we won't
have to make exceptions for holes.

>  fs/gfs2/bmap.c   | 16 +++++++++++++---
>  fs/gfs2/incore.h |  1 +
>  fs/gfs2/super.c  |  1 +
>  3 files changed, 15 insertions(+), 3 deletions(-)
>
> diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
> index 35b0d8d41b98..9832dcd5132f 100644
> --- a/fs/gfs2/bmap.c
> +++ b/fs/gfs2/bmap.c
> @@ -1999,6 +1999,9 @@ static int punch_hole(struct gfs2_inode *ip, u64 offset, u64 length)
>         }
>
>  out:
> +       /* Writeback may hold a mapping to the blocks just freed. */
> +       smp_mb__before_atomic();
> +       atomic_inc(&ip->i_dealloc_seq);
>         if (gfs2_holder_initialized(&rd_gh))
>                 gfs2_glock_dq_uninit(&rd_gh);
>         if (current->journal_info) {
> @@ -2515,17 +2518,24 @@ int __gfs2_punch_hole(struct file *file, loff_t offset, loff_t length)
>  static ssize_t gfs2_writeback_range(struct iomap_writepage_ctx *wpc,
>                 struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
> -       if (WARN_ON_ONCE(gfs2_is_stuffed(GFS2_I(wpc->inode))))
> +       struct gfs2_inode *ip = GFS2_I(wpc->inode);
> +       u32 seq;
> +
> +       if (WARN_ON_ONCE(gfs2_is_stuffed(ip)))
>                 return -EIO;
>
> -       if (offset < wpc->iomap.offset ||
> -           offset >= wpc->iomap.offset + wpc->iomap.length) {
> +       seq = atomic_read_acquire(&ip->i_dealloc_seq);
> +       if (wpc->iomap.type != IOMAP_MAPPED ||
> +           offset < wpc->iomap.offset ||
> +           offset >= wpc->iomap.offset + wpc->iomap.length ||
> +           wpc->iomap.validity_cookie != seq) {

Can the cookie check go into a gfs2_iomap_valid(inode, iomap) function?

While not strictly necessary, can we then wire that function up to
.iomap_valid() as well?

>                 int ret;
>
>                 memset(&wpc->iomap, 0, sizeof(wpc->iomap));
>                 ret = gfs2_iomap_get(wpc->inode, offset, INT_MAX, &wpc->iomap);
>                 if (ret)
>                         return ret;
> +               wpc->iomap.validity_cookie = seq;

This can go in __gfs2_iomap_get().

>         }
>
>         return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);
> diff --git a/fs/gfs2/incore.h b/fs/gfs2/incore.h
> index 1ff19f87d3bd..997c9de9b4de 100644
> --- a/fs/gfs2/incore.h
> +++ b/fs/gfs2/incore.h
> @@ -414,6 +414,7 @@ struct gfs2_inode {
>         struct gfs2_blkreserv i_res; /* rgrp multi-block reservation */
>         u64 i_goal;     /* goal block for allocations */
>         atomic_t i_sizehint;  /* hint of the write size */
> +       atomic_t i_dealloc_seq; /* bumped when blocks are deallocated */

There is no need for an atomic; see i_es_seq in ext4, for example.

>         struct rw_semaphore i_rw_mutex;
>         struct list_head i_ordered;
>         __be64 *i_hash_cache;
> diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
> index c7777b8565a2..f89e18317f5f 100644
> --- a/fs/gfs2/super.c
> +++ b/fs/gfs2/super.c
> @@ -1551,6 +1551,7 @@ static struct inode *gfs2_alloc_inode(struct super_block *sb)
>         RB_CLEAR_NODE(&ip->i_res.rs_node);
>         ip->i_diskflags = 0;
>         ip->i_rahead = 0;
> +       atomic_set(&ip->i_dealloc_seq, 0);
>         return &ip->i_inode;
>  }
>
> --
> 2.56.0
>

Again, thank you for this posting.

Andreas
