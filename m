Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275419;
	b=SbGU3dA/z2M+JPzFdmLN4MX5uHL+WHWNaYDIwv0fnx+d13D+WvT7MUYXMaSKLQEY2y9U
	 tPknG6MOmxmz7dBQaeS0ibBuHQMblUUkpA0Dzx9f9qx3VQxGtFWt2YIRKfNAp6OhrGjbW
	 amhcT6zWMqoXOE7dw5krPVEjVu7hAzmP9Ab2kaaEK5/1oXNnJz9vqP5AXsYUB3+h0Br0b
	 hPKvsaHi9uQXQdU1GyHY38G+gxzK/6BHOd9FqF0HdYGrF6D5wrwYfKESrn3n3WA/QumIs
	 noxPa7yCOSzjAXRxgemPRH9OKu0jd4OuInSlJSWXB+XlflNdphrMA7U8wEz5knKQ1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=jlXOhYaR7codyVAf/CYNZv6o7couaTVgrHE0RwCSUPcqzBLO/27UAvU7JQWx4BVV3RcV
	 vc62KovmotwFB0YV6uGV7p9AZ8CWLyBEliaOaEYfsW9SVW5qbEvii65pXzRFhbHSn87+B
	 +/2GXMkQhzIfYYE/ZKv5Gg8/RaZG9MqNH4Wc21EZYfUY7CwcPLmXzEToBNP24Fa9R+ZXn
	 0C6PYMCixcfQJa1eQ8f5vAtmRroOVi3eTdsCGTJvdACuaAKIsz2KHf8f5XMQ1w617q0+h
	 1InBuoErEBIw4MbaPmFT1JDVOD1rVTRKphtp7+gLf8cnOnSjhvT8OLDwtd+Sj352DmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831F6606A339
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 19:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=R9rxTkwSERwNsdZLOoGFEZHjTm1+UoCX88BXuC31cGBDlOLWBdMXUmB1RTAt2GHu/cLQ/N
	eW3Q3TcNdF9ed0LBRrIzDTzoUECfFnKIlFosfsj+H/8jBp5rswq+2SY5sdtHTPH9mFjhCW
	KxyaM++Esd+mx+n+WOA2EklkRQKF6lo=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-249-K8CoH8_bNRG3VWWXRt8glg-1; Mon, 14 Dec 2026 19:10:16 +0000
X-MC-Unique: K8CoH8_bNRG3VWWXRt8glg-1
X-Mimecast-MFC-AGG-ID: K8CoH8_bNRG3VWWXRt8glg_1797275415
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c041acd09so5569627d50.3
        for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 11:10:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275415; x=1797880215;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=C0hfMB1cC0Uohd4NMgwOdgNZgKyKjeXr+QuJlvgZoHA6LRFu+KRz6wM1+7HWdHYlxf
         5irTmlUuGM+g5jxLd2Q5m6de0tZXIBZ4yACKIh/SfX4S8Lpyf3fhCv25TVL+yrvMvcGq
         QU5KGEINGqoJy7vBwOpFv5BYWY6YnF/t2pZ4TK5zylakaRbSBLY8MlRV3MpK3dr/nYaz
         jAs3+9QxzAxnPZ7IJUsw8ySm+whVFEIstrwLeg8knYGRuc0vCe4qHFwmV6KiT7xYB5QA
         vlGDjhFLeuNp57DEO3O0qfm2EIFMDxtJNPm2GGfbfzaiY1eQWodE7hmOzDgSwyeWyypV
         7iuw==
X-Forwarded-Encrypted: i=1; AL+hErEK2a1csWGmB8tUaRiVEE1kxwPFxBUuywF8/wZq/W85iRi0ZF4gKpYvbXnZQWrPMgqcDEEh@lists.linux.dev
X-Gm-Message-State: AB4q+uFsqMY1adGpAGq4lwKlVOf0Ytl3OoMMr444gvsQJ8AnNZtKejMC
	4ZuUg0QZ+O5hqsxWURIzhFjnB2F1gmw/ihBSftjk9cCpPXMubsdkU4XPaWRX+MsqUs2mWOEJ3Z8
	xdVCNgAopPB62UKNsc3UMM89Tsm/6FBvTDWwV7yOw7N0lJ0pdsw2ACoQOPdZiS2eQGxwJmW9yx6
	7kSuI0TRk+mvXdEC0PyFUqMIpeCqeEyw==
X-Gm-Gg: AZFdTZd1S0KZLq2h9mNAjwZ9JVI6yqI5Gfmumpuy8Bs+ajaryhKBjKH3np4B2pamOFq
	/pbTA0jHfen6wMutOehP/K9q7SKwt7Xl8LcMJKHLJqXEmtX5B1MyrE+2TNrd0+1WLe/ZY2tejJY
	AqQ/l5I7nEdzOgs2rlZLLI/lVLyxYwa/vO4wcpfLBlN7xEAiFEIFxUQDWiMgrtSQRgZ5GMZsY1O
	0kmdgdG4z8KA+tFXpjUfoyzRaoXI4wGri3hDf+VugiqxQ==
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id 956f58d0204a3-68067e16295mr2466117d50.116.1797275415221;
        Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68067e16295mr2466098d50.116.1797275414715; Mon, 14 Dec 2026
 11:10:14 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:10:02 +0100
X-Gm-Features: Aa3M54q81AxzK5q0CBe70u0xA38VaSitncQ2tERB40OCIFM9ArxO8ZAEkeKLYJU
Message-ID: <CAHc6FU7xaLucNpiwT_MXLVU98uozRnKOCHcH4-YcroRN8rQ8Tw@mail.gmail.com>
Subject: Re: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: l6hsn-Ns26J9zQvVOdoAfi55n0HP2tJLbcZnuMuOGcM_1797275415
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:43, Christian Brauner <brauner@kernel.org> wrote:
> Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
> around iomap_fiemap() and faulted in the extent array by hand because a
> page fault on the extent array could take the inode glock recursively.
>
> The extents are copied to userspace after ->fiemap() returned now so
> there can't be a page fault under the glock anymore. Remove it again.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/gfs2/inode.c | 16 ----------------
>  1 file changed, 16 deletions(-)
>
> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 2c2dc459c037..fccfa8d42873 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
>         return 0;
>  }
>
> -static bool fault_in_fiemap(struct fiemap_extent_info *fi)
> -{
> -       struct fiemap_extent __user *dest = fi->fi_extents_start;
> -       size_t size = sizeof(*dest) * fi->fi_extents_max;
> -
> -       return fault_in_safe_writeable((char __user *)dest, size) == 0;
> -}
> -
>  static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>                        u64 start, u64 len)
>  {
> @@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>
>         inode_lock_shared(inode);
>
> -retry:
>         ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
>         if (ret)
>                 goto out;
>
> -       pagefault_disable();
>         ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
> -       pagefault_enable();
>
>         gfs2_glock_dq_uninit(&gh);
>
> -       if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
> -               fieinfo->fi_extents_mapped = 0;
> -               goto retry;
> -       }
> -
>  out:
>         inode_unlock_shared(inode);
>         return ret;
>
> --
> 2.53.0

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>

Thanks,
Andreas
