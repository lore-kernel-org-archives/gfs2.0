Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027599;
	b=UNynz5U9MhoZwSi/QhsTGllLEwL/kZOth2GaTg1YejbWN4y5y2HPaVVIBbrWQYm6rr54
	 V6JoKZMDeD7/EG8tv5f9pfIczmFxygzlmPGPkVKhGXoHeQQC//Inu5EGPYsnSEO8VjHj2
	 6ElDFWmiSou1wOnC6yNStd9ACHJV36fR5/QKhHzbWTeTSocHnqMHBcNBR9l+yBBlMWrX+
	 EDPVCTIpKR0AeATXeg5IWEgfwR63e7dKfIzAnIrIH0sKaafoYjWJP611tdcsFkqLEIxHg
	 n2+4P/F8EcH31ihuGk80ttmynn9PEAnV8jUHsy2MHZSscKfbXfzjTLwYtpEESrNAAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027599;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type;
	bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
	b=uX8TRbJbTN2oyJv1hoXzCs7vZZwhDS+vcMicV/D2upx71jDtYWcregn+M+uZT4O1GgXx
	 qUIBOs5NOgirmq3w/QoQqptp6f67RjATRan+VGcm1pRLsvjqXdMZyJKprzumPpOdQxof3
	 jdfSBmnLp05lUA+HM0MTrBsJD8aH6MD95w2KBsPpruNoWZh52/skZqDdSiY7QjE/ybDur
	 My3nDj1WdThCINYg5IJ06P5U9m85bDAE+38e9OWT5HmBe7NVzXrq+UGhD5zaG3tAW84mY
	 OvltJBLrlX4MjtUmBqe542wO+zOcICIUM1mGGVhtwhfussQbmpp8v9L4Ihf+kUp4bVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eQ30c6S+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26555606A31A
	for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 22:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26555606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eQ30c6S+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797027598;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
	b=eQ30c6S+n1Dxu0sDg+RHbbWk1tE67ZyGexiWOB/IKFjgUnkizqgpSV55hF0J1urS2ktEnY
	1hxxYNsSpsyf6yY7AIQF4I0J2/rFLByyCUD5L80gkmrZ1NxKOqwtV2SR/bZolDo3qbHYbh
	cT+5K5u5HIuuARyIlIGbn2en5S/a9hE=
X-MC-Rep: binary re single
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-tBqvx9QpNeeHB_UaqVxH-g-1; Fri, 11 Dec 2026 22:19:56 +0000
X-MC-Unique: tBqvx9QpNeeHB_UaqVxH-g-1
X-Mimecast-MFC-AGG-ID: tBqvx9QpNeeHB_UaqVxH-g_1797027596
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6803d3bdd31so2198648d50.0
        for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 14:19:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027596; x=1797632396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
        b=l4ya7puBPWsSLQUrJ67/SgkU7zmtCXJm+1G6rg5rcDHcEJvk8mLgZFJflJk2t2a8wf
         +TegVaJjlEkCpSx4B2oT7cvwHaZOotjgDoW38wAyQzs6mOXJNVQeQX0Nt0+KHvL5iJp/
         I/gGENIIzEFvH++J5QBie8tFHGA2FOgBe3Sl5u6zJjaS+txnP2SwaRigxM5HtImIl42A
         +Y6O30363tRc/kbj4kSOZlO0a/TGz1yMjXyQY27bo5fjwnFoA9eC27H48zosVCT6EmFz
         rM8fr/WkeHmWsw0D2MU/+l4BW+oqx/pggaY3h7aHGOEo3hZfzeZv8YqsSWSE4Gx/n40S
         7Pyg==
X-Gm-Message-State: AB4q+uGBzWkFqgJm9jZmvYxD1qvttpKQeViYTWCZniv2ofR1pEA8afK+
	mYgl3rSXaAE3vQj8ny5JBXhPkNgNoRBWUoYxfi5qKqqddia++CzBTRt/lgMQVwhTWEaGE23rhB/
	zCJI2vdqzEstJMjthzOSiCXLkCFnVX3pZkkQj90E+dElM0U+rzS83kYKJWc29LjgGooY1jkRUqR
	yapt2bIwQCgLjIUF1ffP+SOrjfT/SmT8KPzn3JsfKL
X-Gm-Gg: AZFdTZcrkaedaBTIJ/6zAnsWPN3h4gNANGYxx9IOCKrmWOzcsk3J5bd9HUQ1SkBQGSO
	o9wjPMAqTQr2FhgFKaR+AkBy+9KlQfBbVjxH/YA6iDvcX1KJ8f8COvnMQhjFFEYgmgwE+NvRMPQ
	8ZlkteIAFM3ZKQeI4TfKFYz8CkLKB4pV+IMlkRKESR5Fb8TTPtGqqIrksIXVal8YpHvi0a8Fadz
	dNeSQiY7dvZLv+XeKmqzb1etyusBH63Wt0TQl0mVZtPnQ==
X-Received: by 2002:a05:690e:140f:b0:67d:b78c:71f5 with SMTP id 956f58d0204a3-6805010a764mr2619302d50.57.1797027596231;
        Fri, 11 Dec 2026 14:19:56 -0800 (PST)
X-Received: by 2002:a05:690e:140f:b0:67d:b78c:71f5 with SMTP id
 956f58d0204a3-6805010a764mr2619287d50.57.1797027595546; Fri, 11 Dec 2026
 14:19:55 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <dDIXfrdZh-y7n5R7OFObc94Q4BgjSbQsAM4sU1NE7TrnVDTgwqPwfBnlrHhzB5BbzuPp1jG1f3SAsXizIY7hPTrvXiEjho5Vils6q_BXO6U=@proton.me>
In-Reply-To: <dDIXfrdZh-y7n5R7OFObc94Q4BgjSbQsAM4sU1NE7TrnVDTgwqPwfBnlrHhzB5BbzuPp1jG1f3SAsXizIY7hPTrvXiEjho5Vils6q_BXO6U=@proton.me>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 11 Dec 2026 23:19:44 +0100
X-Gm-Features: Aa3M54o5RW8jMAgt6mMTdu1zF8pvu7emPT1-3hOWcdZeubUQUQVxbfBTv0dDDXs
Message-ID: <CAHc6FU7=N=dqwwZp-rSK758cts7fTCv=_i_ciP9mz+RCgHYZuQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: validate lf_depth against inode depth in get_leaf()
To: contectforbusiness@proton.me
Cc: "gfs2@lists.linux.dev" <gfs2@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RO4hV5khNMY-f-86yxaizwHe48XDo2wKUSku15RAY1o_1797027596
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Vaibhav,

On Fri, 11 Dec 2026 at 16:28, <contectforbusiness@proton.me> wrote:
>     i_depth is validated when the dinode is loaded
>     (fs/gfs2/glops.c:453-463: gfs2_consist_inode() + -EIO for
>     di_depth out of range), but lf_depth read from a leaf block on
>     disk is never compared against it.
>
>     With a crafted or corrupted leaf carrying lf_depth > i_depth,
>     BIT(dip->i_depth - lf_depth) underflows to a huge shift count.
>     The shift is undefined behavior, and on x86-64 the masked count
>     truncates to len == 0 in the u32 destination, so dir_e_read()
>     never advances its hash index and readdir spins in-kernel.
>     gfs2_dir_exhash_dealloc() likewise never advances and repeatedly
>     processes the same leaf. dir_split_leaf() performs the same
>     shift, and its !half_len guard runs only after that shift and
>     after new_leaf() has allocated a block; a larger depth delta can
>     mask to a non-zero wrong len and bypass the guard entirely.
>
>     Validate lf_depth centrally in get_leaf(), which already takes
>     the dinode (dip) and through which every lf_depth reader obtains
>     its leaf buffer: dir_e_read() via gfs2_dir_read_leaf(),
>     gfs2_dir_exhash_dealloc(), and dir_split_leaf() (get_leaf() at
>     fs/gfs2/dir.c:1030, before its BIT() use). Reject
>     lf_depth > i_depth with gfs2_consist_inode() and -EIO, following
>     the di_depth validation in gfs2_get_inode() and the existing
>     depth-inconsistency handling in dir_split_leaf()
>     (fs/gfs2/dir.c:1053-1056).

Function gfs2_get_inode() does not exist; you probably mean gfs2_dinode_in().

>     Legitimate images are unaffected: kernel-written leaves always
>     satisfy lf_depth <= i_depth (dir_make_exhash() starts at depth
>     0, dir_split_leaf() returns "can't split" when lf_depth ==
>     i_depth, and chained leaves inherit the head leaf's depth), and
>     lf_depth == i_depth remains allowed. No Fixes tag is included:
>     no introducing commit is proven.
>
>     Testing: reproduced in QEMU (GitHub Actions run
>     https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
>     guest-created exhash directory with one leaf byte patched to
>     lf_depth=9 (i_depth+1), mounted read-only -- the unpatched
>     kernel reports a UBSAN shift-out-of-bounds at dir.c:1569 in
>     dir_e_read() and readdir spins; with this patch the lookup
>     fails fast with -EIO and no UBSAN report. checkpatch --strict:
>     0 errors. Harness: https://github.com/thisisforlearn/kproof
>
>     Reported-by: Guikun Yang <yangguikun19@qq.com>
>     Link: https://lore.kernel.org/all/tencent_B367A2067C2EA3845289BED747449C264D09@qq.com/
>     Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
>     ---
>      fs/gfs2/dir.c | 7 +++++++
>      1 file changed, 7 insertions(+)
>
>     diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
>     index 52248d7..2375aab 100644
>     --- a/fs/gfs2/dir.c
>     +++ b/fs/gfs2/dir.c
>     @@ -768,12 +768,19 @@ static int get_leaf(struct gfs2_inode *dip, u64 leaf_no,
>         struct inode *inode = &dip->i_inode;
>         struct gfs2_glock *gl = gfs2_inode_glock(inode);
>         struct gfs2_sbd *sdp = GFS2_SB(inode);
>     +   struct gfs2_leaf *leaf;
>         int error;
>
>         error = gfs2_meta_read(gl, leaf_no, DIO_WAIT, 0, bhp);
>         if (!error && gfs2_metatype_check(sdp, *bhp, GFS2_METATYPE_LF)) {
>                 /* pr_info("block num=%llu\n", leaf_no); */
>                 error = -EIO;
>     +   } else if (!error) {
>     +           leaf = (struct gfs2_leaf *)(*bhp)->b_data;
>     +           if (be16_to_cpu(leaf->lf_depth) > dip->i_depth) {
>     +                   gfs2_consist_inode(dip);
>     +                   error = -EIO;
>     +           }
>         }
>
>         return error;
>

I have applied this to for-next, with some additional cleanups, but
next time, please send a properly formatted patch.

Thanks,
Andreas
