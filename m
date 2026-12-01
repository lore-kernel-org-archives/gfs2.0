Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088571;
	b=u2BpL9KqjrVC2SMPikcGqJMTlJ3L0m4N+Ie/35zM1qulrgczBsN+VwX86BfEPok8wSUM
	 012uM/btRM6gf88W9hcxz1G9U7ryqQp6bovEoE4i+hhOBDOLNwCHC8My88a2/UfvFjeNf
	 9OCdKRvE8qaXk44BZbJt7KktrRUqy/XhsUWzCwe9HDl6zNwLEqBV6BnV0u/n3/xvsUkUb
	 anFGv7RHPmIXFXAyg0KFp8PZVOreuTVruoM565gfNvgWFGQTsbCOlsR15YDg0pmbyWsug
	 f5wMXxTAJPRMr/LioGnWIa3eGw67aYIoY6mfVNczjdzSV/11Bx8M+m0nMLncR6Jl0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088571;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=BLdMBXJkLGnmeB3DPwUCCg0GomHGTsI9t+oLU6u0CjQ=;
	b=I9nnQ/h9N5OZAL1EqV6birHggIs14gsbsxWd0lZbIqJJX/raYdPKrS1oA1icapt3/1gf
	 5+/OjpckJL0PyRFqrqH4e6rgP3c2LAmsOFcP2hyIJcbg2fyojxTCap3w32Ezs3GODlFRW
	 6jpv/1KQyrTvfyh8b7cdgQiqZDArNRV3nrV/uowhO2fyoE1usBnF9M63vspH8Yu0Iwy1v
	 MRv2IH9KoqC6wfCsawnuTCe7ulz9dMfWrJYwoFePFPqC2Q+gKUpGPGkh1/AZdF2e4VwFQ
	 fXVMejzxyZLrxkwhIX7DcbauWfmUbHk2gmAasuqVuz0uIBxGRW7PZceBHOQopBQ3XzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B0myOGio;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29448606A31A
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 01:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29448606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B0myOGio
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796088567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=BLdMBXJkLGnmeB3DPwUCCg0GomHGTsI9t+oLU6u0CjQ=;
	b=B0myOGiormZLU3SnTBKzsKofA90sm8nKYKvKf4cgp+EU3jJTmuI7Aj0UzRvXx20864aIbh
	zDujDlqHEbo6/FRIq8NRiAk/xICwoj9tygQyoyHRHb8x0L8It39F0vM8v3ZPUUWSiLMErL
	s7Pbg0rfsu9po+PJKvCwPxJ5o4mtL4I=
X-MC-Rep: binary re single
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-9Un8Q1j1NDmjUWyTh10kmg-1; Tue, 1 Dec 2026 01:29:20 +0000
X-MC-Unique: 9Un8Q1j1NDmjUWyTh10kmg-1
X-Mimecast-MFC-AGG-ID: 9Un8Q1j1NDmjUWyTh10kmg_1796088559
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ed72293aso160811287b3.2
        for <gfs2@lists.linux.dev>; Mon, 30 Nov 2026 17:29:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088559; x=1796693359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BLdMBXJkLGnmeB3DPwUCCg0GomHGTsI9t+oLU6u0CjQ=;
        b=aOtNA2BihmgdjDqYz95kNEMuxTMG94x0u5Z+XoMXs9MpKrnIpJUn4DNoowJ/1862yO
         U3C1JB69N3EnU9BGmnoX8HS+rUSVFlE+Zjtf2qwJOYtPQBrL16tRoZPNXbu8TyX+JwPT
         Ilq/m0/aM1UpZKHWHe5BAV/kPvGBOMntqiPes+guQjKT/upcHixBoCwU2bKqUHCNdF0D
         jEoLfIgUC3roDg0C5Cf0yICA8UfNsZr4frJ7FXHeA8JuLID3jqSPvxUzoBZvUdL3CYWS
         iLyph1E5SfdaF1Z6llLNZ5w13wCGAFo1jN/A4UIbzQLzfD2AMHc07Cy3TP50SEQHOrmf
         Rgwg==
X-Gm-Message-State: APuU4Z8hLQiAAp6vLH1tdtrNTwOYI/yg36v+ts/TVPVHUTHoXwr9PmKR
	Gzdd9vSRDKE/WQ3cl+ZVFV0nywc1ihhorsA0lzwJnbrlPV49/rvMbcKy3kS8gzNK42WY9ZGBmQ2
	D4VfojKRIvCqkZDGnxbcZ6bhtvI4jC9yR7rqNgkgixFZiFFfd7ow1NYn3ih5UncRmrjXmNJZN8g
	Bs6nc3EEyTnm+o1eyl29miUnl14Hx8IA==
X-Gm-Gg: AZFdTZfOqaewA8X5xi+uAnAZQXmQWBYUqggFOqI4rneig+M7ND9uqIO7l0jlQhh2pNO
	NpuHUFMEFq5cc6d3x4ihUspr5aYlv3MM7v+kmCB8mtLdLDK55ePI0UE4+f0JGVnIO+g1cE2ahsu
	1lRd4DhFCl8tKBcIZ5TzTIGvY7+WX1fwsSD08RxhelHFEPvB544uomjcQV2VGohowZsdOZGjEvK
	uotp52Ajy23zhTB26squMUgTAnlgCvpmoDuhTDxR/6eTQ==
X-Received: by 2002:a05:690c:4a0c:b0:8b4:b5e4:e76d with SMTP id 00721157ae682-8b52047ed4amr126452607b3.59.1796088558768;
        Mon, 30 Nov 2026 17:29:18 -0800 (PST)
X-Received: by 2002:a05:690c:4a0c:b0:8b4:b5e4:e76d with SMTP id
 00721157ae682-8b52047ed4amr126452527b3.59.1796088558134; Mon, 30 Nov 2026
 17:29:18 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-gfs2-log-folio-v2-0-f229e90c8285@columbia.edu> <20261124-gfs2-log-folio-v2-2-f229e90c8285@columbia.edu>
In-Reply-To: <20261124-gfs2-log-folio-v2-2-f229e90c8285@columbia.edu>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Tue, 1 Dec 2026 02:29:07 +0100
X-Gm-Features: Aa3M54rW11Yc-f9g65NA-pz-POqLH-nQ3Yxx9TUuQKJnHHy79jisQUEnsmMPvhc
Message-ID: <CAHc6FU4XRjCoKs0zQdeDgYeQ9jsXt0iObN7RVy+nrgOnRAQn9Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] gfs2: stop using pages for log buffers
To: Tal Zussman <tz2294@columbia.edu>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vmUgW26xOIyfcwe8F23GbEsGrXiGQvNLJ_XFhggYcSY_1796088559
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 24 Nov 2026 at 22:04, Tal Zussman <tz2294@columbia.edu> wrote:
> The log headers, descriptors, revoke blocks, and escaped block copies
> come from a mempool of pages and share a bio with the buffer heads being
> journaled. The completion handler tells the two apart by checking each
> segment for buffers, which treats a pool page as a folio. That won't
> work once memdescs give these pages a type of their own.
>
> Make the per-superblock pool a kmalloc mempool of block-sized buffers
> instead, and add them to the bio with bio_add_virt_nofail(). Give the
> pool blocks their own completion handler, and start a new bio whenever
> the handler changes so that a bio only holds one kind of segment.
> gfs2_log_write() now takes a folio, so the log write path no longer uses
> struct page.
>
> Each descriptor and each escaped block copy is now a bio of its own.
> They are contiguous and merge under an I/O scheduler, but the flush
> path doesn't plug, so without a scheduler they reach the device as
> separate writes.
>
> Signed-off-by: Tal Zussman <tz2294@columbia.edu>
> ---
>  fs/gfs2/log.c        |  10 +--
>  fs/gfs2/lops.c       | 204 ++++++++++++++++++++++++++++++++-------------------
>  fs/gfs2/lops.h       |   6 +-
>  fs/gfs2/ops_fstype.c |   3 +-
>  4 files changed, 136 insertions(+), 87 deletions(-)
>
> diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
> index e7076db3ba46..2f9f20b40adc 100644
> --- a/fs/gfs2/log.c
> +++ b/fs/gfs2/log.c
> @@ -841,7 +841,6 @@ void gfs2_write_log_header(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
>  {
>         struct gfs2_log_header *lh;
>         u32 hash, crc;
> -       struct page *page;
>         struct gfs2_statfs_change_host *l_sc = &sdp->sd_statfs_local;
>         struct timespec64 tv;
>         struct super_block *sb = sdp->sd_vfs;
> @@ -850,9 +849,8 @@ void gfs2_write_log_header(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
>         if (gfs2_withdrawn(sdp))
>                 return;
>
> -       page = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> -       lh = page_address(page);
> -       clear_page(lh);
> +       lh = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> +       memset(lh, 0, sb->s_blocksize);
>
>         lh->lh_header.mh_magic = cpu_to_be32(GFS2_MAGIC);
>         lh->lh_header.mh_type = cpu_to_be32(GFS2_METATYPE_LH);
> @@ -905,8 +903,8 @@ void gfs2_write_log_header(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
>                      sb->s_blocksize - LH_V1_SIZE - 4);
>         lh->lh_crc = cpu_to_be32(crc);
>
> -       gfs2_log_write(sdp, jd, page, sb->s_blocksize, 0, dblock,
> -                      REQ_OP_WRITE | op_flags);
> +       gfs2_log_write_buf(sdp, jd, lh, sb->s_blocksize, dblock,
> +                          REQ_OP_WRITE | op_flags);
>         gfs2_log_submit_write(&jd->jd_log_bio);
>  }
>
> diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
> index 7a2c29652fec..156d7c6341ca 100644
> --- a/fs/gfs2/lops.c
> +++ b/fs/gfs2/lops.c
> @@ -196,45 +196,70 @@ static void gfs2_end_log_write_bh(struct gfs2_sbd *sdp, struct folio *folio,
>         } while (bh && size);
>  }
>
> +static void gfs2_log_write_error(struct bio *bio)
> +{
> +       struct gfs2_sbd *sdp = bio->bi_private;
> +       int err = blk_status_to_errno(bio->bi_status);
> +
> +       if (!cmpxchg(&sdp->sd_log_error, 0, err))
> +               fs_err(sdp, "Error %d writing to journal, jid=%u\n",
> +                      err, sdp->sd_jdesc->jd_jid);
> +       gfs2_withdraw(sdp);
> +}
> +
> +static void gfs2_log_write_done(struct bio *bio)
> +{
> +       struct gfs2_sbd *sdp = bio->bi_private;
> +
> +       bio_put(bio);
> +       if (atomic_dec_and_test(&sdp->sd_log_in_flight))
> +               wake_up(&sdp->sd_log_flush_wait);
> +}
> +
>  /**
> - * gfs2_end_log_write - end of i/o to the log
> + * gfs2_end_log_write - end of I/O to the log for buffers
>   * @bio: The bio
>   *
> - * Each bio_vec contains either data from the pagecache or data
> - * relating to the log itself. Here we iterate over the bio_vec
> - * array, processing both kinds of data.
> - *
> + * Every folio in the bio comes from the page cache. Unlock the buffers
> + * that were written.
>   */
>
>  static void gfs2_end_log_write(struct bio *bio)
>  {
>         struct gfs2_sbd *sdp = bio->bi_private;
> -       struct bio_vec *bvec;
> -       struct bvec_iter_all iter_all;
> +       struct folio_iter fi;
>
> -       if (bio->bi_status) {
> -               int err = blk_status_to_errno(bio->bi_status);
> +       if (bio->bi_status)
> +               gfs2_log_write_error(bio);
>
> -               if (!cmpxchg(&sdp->sd_log_error, 0, err))
> -                       fs_err(sdp, "Error %d writing to journal, jid=%u\n",
> -                              err, sdp->sd_jdesc->jd_jid);
> -               gfs2_withdraw(sdp);
> -       }
> +       bio_for_each_folio_all(fi, bio)
> +               gfs2_end_log_write_bh(sdp, fi.folio, fi.offset, fi.length,
> +                                     bio->bi_status);
>
> -       bio_for_each_segment_all(bvec, bio, iter_all) {
> -               struct page *page = bvec->bv_page;
> -               struct folio *folio = page_folio(page);
> +       gfs2_log_write_done(bio);
> +}
>
> -               if (folio && folio_buffers(folio))
> -                       gfs2_end_log_write_bh(sdp, folio, bvec->bv_offset,
> -                                       bvec->bv_len, bio->bi_status);
> -               else
> -                       mempool_free(page, &sdp->sd_log_buf_pool);
> -       }
> +/**
> + * gfs2_end_log_write_buf - end of I/O to the log for log blocks
> + * @bio: The bio
> + *
> + * Every segment in the bio is a block from the log buffer mempool.
> + * Return them to the pool.
> + */
>
> -       bio_put(bio);
> -       if (atomic_dec_and_test(&sdp->sd_log_in_flight))
> -               wake_up(&sdp->sd_log_flush_wait);
> +static void gfs2_end_log_write_buf(struct bio *bio)
> +{
> +       struct gfs2_sbd *sdp = bio->bi_private;
> +       struct bio_vec *bvec;
> +       struct bvec_iter_all iter_all;
> +
> +       if (bio->bi_status)
> +               gfs2_log_write_error(bio);
> +
> +       bio_for_each_segment_all(bvec, bio, iter_all)
> +               mempool_free(bvec_virt(bvec), &sdp->sd_log_buf_pool);
> +
> +       gfs2_log_write_done(bio);
>  }
>
>  /**
> @@ -291,9 +316,9 @@ static struct bio *gfs2_log_alloc_bio(struct gfs2_sbd *sdp, u64 blkno,
>   * @flush: Always flush the current bio and allocate a new one?
>   *
>   * If there is a cached bio, then if the next block number is sequential
> - * with the previous one, return it, otherwise flush the bio to the
> - * device. If there is no cached bio, or we just flushed it, then
> - * allocate a new one.
> + * with the previous one and the bio has the same completion handler,
> + * return it, otherwise flush the bio to the device. If there is no
> + * cached bio, or we just flushed it, then allocate a new one.
>   *
>   * Returns: The bio to use for log writes
>   */
> @@ -309,7 +334,7 @@ static struct bio *gfs2_log_get_bio(struct gfs2_sbd *sdp, u64 blkno,
>
>                 nblk = bio_end_sector(bio);
>                 nblk >>= sdp->sd_fsb2bb_shift;
> -               if (blkno == nblk && !flush)
> +               if (blkno == nblk && bio->bi_end_io == end_io && !flush)
>                         return bio;
>                 gfs2_log_submit_write(biop);
>         }
> @@ -319,38 +344,63 @@ static struct bio *gfs2_log_get_bio(struct gfs2_sbd *sdp, u64 blkno,
>  }
>
>  /**
> - * gfs2_log_write - write to log
> + * gfs2_log_write - write a folio segment to the log
>   * @sdp: the filesystem
>   * @jd: The journal descriptor
> - * @page: the page to write
> + * @folio: the folio to write
>   * @size: the size of the data to write
> - * @offset: the offset within the page
> + * @offset: the offset within the folio
>   * @blkno: block number of the log entry
>   * @opf: REQ_OP | op_flags
>   *
> - * Try and add the page segment to the current bio. If that fails,
> + * Try and add the folio segment to the current bio. If that fails,
>   * submit the current bio to the device and create a new one, and
> - * then add the page segment to that.
> + * then add the folio segment to that.
>   */
>
> -void gfs2_log_write(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
> -                   struct page *page, unsigned size, unsigned offset,
> -                   u64 blkno, blk_opf_t opf)
> +static void gfs2_log_write(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
> +                          struct folio *folio, unsigned int size,
> +                          unsigned int offset, u64 blkno, blk_opf_t opf)
>  {
>         struct bio *bio;
> -       int ret;
>
>         bio = gfs2_log_get_bio(sdp, blkno, &jd->jd_log_bio, opf,
>                                gfs2_end_log_write, false);
> -       ret = bio_add_page(bio, page, size, offset);
> -       if (ret == 0) {
> +       if (!bio_add_folio(bio, folio, size, offset)) {
>                 bio = gfs2_log_get_bio(sdp, blkno, &jd->jd_log_bio,
>                                        opf, gfs2_end_log_write, true);
> -               ret = bio_add_page(bio, page, size, offset);
> -               WARN_ON(ret == 0);
> +               WARN_ON(!bio_add_folio(bio, folio, size, offset));
>         }
>  }
>
> +/**
> + * gfs2_log_write_buf - write a log buffer to the log
> + * @sdp: the filesystem
> + * @jd: The journal descriptor
> + * @buf: the buffer to write, from the log buffer mempool
> + * @size: the size of the data to write
> + * @blkno: block number of the log entry
> + * @opf: REQ_OP | op_flags
> + *
> + * Like gfs2_log_write(), for a block allocated from sd_log_buf_pool.
> + * Ownership of the buffer passes to the bio, which returns it to the
> + * pool on completion.
> + */
> +
> +void gfs2_log_write_buf(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
> +                       void *buf, unsigned int size, u64 blkno,
> +                       blk_opf_t opf)
> +{
> +       struct bio *bio;
> +
> +       bio = gfs2_log_get_bio(sdp, blkno, &jd->jd_log_bio, opf,
> +                              gfs2_end_log_write_buf, false);
> +       if (bio->bi_vcnt >= bio->bi_max_vecs)
> +               bio = gfs2_log_get_bio(sdp, blkno, &jd->jd_log_bio,
> +                                      opf, gfs2_end_log_write_buf, true);
> +       bio_add_virt_nofail(bio, buf, size);

I don't want those bi_vcnt and bi_max_vecs accesses here; please use
bio_add_folio() instead. (bio_add_folio_nofail() into an empty bio is
also okay, of course.)

> +}
> +
>  /**
>   * gfs2_log_write_bh - write a buffer's content to the log
>   * @sdp: The super block
> @@ -367,30 +417,30 @@ static void gfs2_log_write_bh(struct gfs2_sbd *sdp, struct buffer_head *bh)
>
>         dblock = gfs2_log_bmap(sdp->sd_jdesc, sdp->sd_log_flush_head);
>         gfs2_log_incr_head(sdp);
> -       gfs2_log_write(sdp, sdp->sd_jdesc, folio_page(bh->b_folio, 0),
> -                       bh->b_size, bh_offset(bh), dblock, REQ_OP_WRITE);
> +       gfs2_log_write(sdp, sdp->sd_jdesc, bh->b_folio, bh->b_size,
> +                      bh_offset(bh), dblock, REQ_OP_WRITE);
>  }
>
>  /**
> - * gfs2_log_write_page - write one block stored in a page, into the log
> + * gfs2_log_write_block - write one block stored in a log buffer, into the log
>   * @sdp: The superblock
> - * @page: The struct page
> + * @buf: The buffer
>   *
> - * This writes the first block-sized part of the page into the log. Note
> - * that the page must have been allocated from the sd_log_buf_pool mempool
> - * and that after this has been called, ownership has been transferred and
> - * the page may be freed at any time.
> + * This writes the first block-sized part of the buffer into the log. Note
> + * that the buffer must have been allocated from the sd_log_buf_pool
> + * mempool and that after this has been called, ownership has been
> + * transferred and the buffer may be freed at any time.
>   */
>
> -static void gfs2_log_write_page(struct gfs2_sbd *sdp, struct page *page)
> +static void gfs2_log_write_block(struct gfs2_sbd *sdp, void *buf)
>  {
>         struct super_block *sb = sdp->sd_vfs;
>         u64 dblock;
>
>         dblock = gfs2_log_bmap(sdp->sd_jdesc, sdp->sd_log_flush_head);
>         gfs2_log_incr_head(sdp);
> -       gfs2_log_write(sdp, sdp->sd_jdesc, page, sb->s_blocksize, 0, dblock,
> -                      REQ_OP_WRITE);
> +       gfs2_log_write_buf(sdp, sdp->sd_jdesc, buf, sb->s_blocksize, dblock,
> +                          REQ_OP_WRITE);
>  }
>
>  /**
> @@ -604,12 +654,14 @@ int gfs2_find_jhead(struct gfs2_jdesc *jd, struct gfs2_log_header_host *head)
>         return ret;
>  }
>
> -static struct page *gfs2_get_log_desc(struct gfs2_sbd *sdp, u32 ld_type,
> -                                     u32 ld_length, u32 ld_data1)
> +static struct gfs2_log_descriptor *gfs2_get_log_desc(struct gfs2_sbd *sdp,
> +                                                    u32 ld_type, u32 ld_length,
> +                                                    u32 ld_data1)
>  {
> -       struct page *page = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> -       struct gfs2_log_descriptor *ld = page_address(page);
> -       clear_page(ld);
> +       struct gfs2_log_descriptor *ld;
> +
> +       ld = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> +       memset(ld, 0, sdp->sd_sb.sb_bsize);
>         ld->ld_header.mh_magic = cpu_to_be32(GFS2_MAGIC);
>         ld->ld_header.mh_type = cpu_to_be32(GFS2_METATYPE_LD);
>         ld->ld_header.mh_format = cpu_to_be32(GFS2_FORMAT_LD);
> @@ -617,7 +669,7 @@ static struct page *gfs2_get_log_desc(struct gfs2_sbd *sdp, u32 ld_type,
>         ld->ld_length = cpu_to_be32(ld_length);
>         ld->ld_data1 = cpu_to_be32(ld_data1);
>         ld->ld_data2 = 0;
> -       return page;
> +       return ld;
>  }
>
>  static void gfs2_check_magic(struct buffer_head *bh)
> @@ -652,7 +704,6 @@ static void gfs2_before_commit(struct gfs2_sbd *sdp, unsigned int limit,
>  {
>         struct gfs2_log_descriptor *ld;
>         struct gfs2_bufdata *bd1 = NULL, *bd2;
> -       struct page *page;
>         unsigned int num;
>         unsigned n;
>         __be64 *ptr;
> @@ -665,10 +716,9 @@ static void gfs2_before_commit(struct gfs2_sbd *sdp, unsigned int limit,
>                 if (total > limit)
>                         num = limit;
>                 spin_unlock(&sdp->sd_log_lock);
> -               page = gfs2_get_log_desc(sdp,
> -                                        is_databuf ? GFS2_LOG_DESC_JDATA :
> -                                        GFS2_LOG_DESC_METADATA, num + 1, num);
> -               ld = page_address(page);
> +               ld = gfs2_get_log_desc(sdp,
> +                                      is_databuf ? GFS2_LOG_DESC_JDATA :
> +                                      GFS2_LOG_DESC_METADATA, num + 1, num);
>                 spin_lock(&sdp->sd_log_lock);
>                 ptr = (__be64 *)(ld + 1);
>
> @@ -684,7 +734,7 @@ static void gfs2_before_commit(struct gfs2_sbd *sdp, unsigned int limit,
>                 }
>
>                 spin_unlock(&sdp->sd_log_lock);
> -               gfs2_log_write_page(sdp, page);
> +               gfs2_log_write_block(sdp, ld);
>                 spin_lock(&sdp->sd_log_lock);
>
>                 n = 0;
> @@ -696,8 +746,7 @@ static void gfs2_before_commit(struct gfs2_sbd *sdp, unsigned int limit,
>                         if (buffer_escaped(bd2->bd_bh)) {
>                                 void *p;
>
> -                               page = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> -                               p = page_address(page);
> +                               p = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
>                                 memcpy_from_folio(p, bd2->bd_bh->b_folio,
>                                                   bh_offset(bd2->bd_bh),
>                                                   bd2->bd_bh->b_size);
> @@ -705,7 +754,7 @@ static void gfs2_before_commit(struct gfs2_sbd *sdp, unsigned int limit,
>                                 clear_buffer_escaped(bd2->bd_bh);
>                                 unlock_buffer(bd2->bd_bh);
>                                 brelse(bd2->bd_bh);
> -                               gfs2_log_write_page(sdp, page);
> +                               gfs2_log_write_block(sdp, p);
>                         } else {
>                                 gfs2_log_write_bh(sdp, bd2->bd_bh);
>                         }
> @@ -856,7 +905,7 @@ static void revoke_lo_before_commit(struct gfs2_sbd *sdp, struct gfs2_trans *tr)
>         struct gfs2_meta_header *mh;
>         unsigned int offset;
>         struct gfs2_bufdata *bd;
> -       struct page *page;
> +       void *buf;
>         unsigned int length;
>
>         gfs2_flush_revokes(sdp);
> @@ -864,29 +913,30 @@ static void revoke_lo_before_commit(struct gfs2_sbd *sdp, struct gfs2_trans *tr)
>                 return;
>
>         length = gfs2_struct2blk(sdp, sdp->sd_log_num_revoke);
> -       page = gfs2_get_log_desc(sdp, GFS2_LOG_DESC_REVOKE, length, sdp->sd_log_num_revoke);
> +       buf = gfs2_get_log_desc(sdp, GFS2_LOG_DESC_REVOKE, length,
> +                               sdp->sd_log_num_revoke);
>         offset = sizeof(struct gfs2_log_descriptor);
>
>         list_for_each_entry(bd, &sdp->sd_log_revokes, bd_list) {
>                 sdp->sd_log_num_revoke--;
>
>                 if (offset + sizeof(u64) > sdp->sd_sb.sb_bsize) {
> -                       gfs2_log_write_page(sdp, page);
> -                       page = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> -                       mh = page_address(page);
> -                       clear_page(mh);
> +                       gfs2_log_write_block(sdp, buf);
> +                       buf = mempool_alloc(&sdp->sd_log_buf_pool, GFP_NOIO);
> +                       mh = buf;
> +                       memset(mh, 0, sdp->sd_sb.sb_bsize);
>                         mh->mh_magic = cpu_to_be32(GFS2_MAGIC);
>                         mh->mh_type = cpu_to_be32(GFS2_METATYPE_LB);
>                         mh->mh_format = cpu_to_be32(GFS2_FORMAT_LB);
>                         offset = sizeof(struct gfs2_meta_header);
>                 }
>
> -               *(__be64 *)(page_address(page) + offset) = cpu_to_be64(bd->bd_blkno);
> +               *(__be64 *)(buf + offset) = cpu_to_be64(bd->bd_blkno);
>                 offset += sizeof(u64);
>         }
>         gfs2_assert_withdraw(sdp, !sdp->sd_log_num_revoke);
>
> -       gfs2_log_write_page(sdp, page);
> +       gfs2_log_write_block(sdp, buf);
>  }
>
>  void gfs2_drain_revokes(struct gfs2_sbd *sdp)
> diff --git a/fs/gfs2/lops.h b/fs/gfs2/lops.h
> index 772557b63b48..c1d9e6fef7ac 100644
> --- a/fs/gfs2/lops.h
> +++ b/fs/gfs2/lops.h
> @@ -14,9 +14,9 @@ extern const struct gfs2_log_operations *gfs2_log_ops[];
>
>  void gfs2_log_incr_head(struct gfs2_sbd *sdp);
>  u64 gfs2_log_bmap(struct gfs2_jdesc *jd, unsigned int lbn);
> -void gfs2_log_write(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
> -                   struct page *page, unsigned size, unsigned offset,
> -                   u64 blkno, blk_opf_t opf);
> +void gfs2_log_write_buf(struct gfs2_sbd *sdp, struct gfs2_jdesc *jd,
> +                       void *buf, unsigned int size, u64 blkno,
> +                       blk_opf_t opf);
>  void gfs2_log_submit_write(struct bio **biop);
>  void gfs2_pin(struct gfs2_sbd *sdp, struct buffer_head *bh);
>  int gfs2_find_jhead(struct gfs2_jdesc *jd,
> diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
> index f62a893ce5a2..f71174273abf 100644
> --- a/fs/gfs2/ops_fstype.c
> +++ b/fs/gfs2/ops_fstype.c
> @@ -1219,7 +1219,8 @@ static int gfs2_fill_super(struct super_block *sb, struct fs_context *fc)
>         if (error)
>                 goto fail_locking;
>
> -       error = mempool_init_page_pool(&sdp->sd_log_buf_pool, 64, 0);
> +       error = mempool_init_kmalloc_pool(&sdp->sd_log_buf_pool, 64,
> +                                         sdp->sd_sb.sb_bsize);
>         if (error)
>                 goto fail_sb;
>
>
> --
> 2.39.5
>

Thanks,
Andreas
