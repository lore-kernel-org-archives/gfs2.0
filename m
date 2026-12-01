Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125025;
	b=PJ9WiZiBx+kQXgV9sYkWBUm6ow2ZPpqwiF9dikst8n9Xa7uyh97MFTAiX0hSqaaYd+Se
	 5nbCSYS05McwEBY4e2JxIzLqds8F7A2Vw1/ka9qc3AHwa5oNWKhdECOaS+xUJPmjvWvxb
	 P9RizSq7EIUuJO/2XT0UGEAHF1gTuG+Y4/TQsZDx+9chWqI52NSk1XbhXvWcAo9/fFdk+
	 HMYMhi7wh6EXMgYX4WBRtcM1IfxO++OfaBHjbaDPXyGZ6sThzMcz1QYW5IKBM07ri2VY6
	 YjbVeQEkRO7GXSG/CzYu7W8pIyDE/5MxsrujSnzjf+9f1QfhrEe/383pA/Ap0UHvy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125025;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=dtF2MAL96dT79URADo+1PmDliKTLTykM654ZW+vO2A+KsQ+0qPxWDLP7dMKg1Y1iZnPZ
	 CjdDmt56426A1tBcb6yrq+8ILVfLNzLGrRDQ2WPV39vAF0JDSqxHTEufYpGocy2qA5Wgf
	 T0wd3spNorXDJ8uNW+HoRoQvbK5xbSjHfWgDAeMxmfyQN7qYV4D7/ugHZydeSnEJpIorq
	 O8rQpBs6adYyGlFPBBTT95anF9IoDpDp4q199UQYALUhL9XSbzYRrmZua5a0U5bHs6Ath
	 ymtEZMIibmVcBHCAeAbbXdOjrealnxlh4L0V+X6QUMYFT0WefjfmILHI3dRxAK4XjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gMWb76hN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B96F60A2602
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 11:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B96F60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gMWb76hN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796125023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
	b=gMWb76hNMFwaiCN3+e8xRq9FDX3KHWfeh2Le4ud5zmMA2bC+Id69t5Ddt2TkzrubJXxIWP
	8Z10kFyQJkn0dGqg8cSUTIw4QolxTi0BCwrIZsf4bfgI9IhTVSCI1ryqmc9OCYALo8aW6m
	eN0Z91/yO83r31o8aJb25IG9qVWrxtM=
X-MC-Rep: binary re single
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-35-oE-FVzRXPluH0lk2tQJLHA-1; Tue, 1 Dec 2026 11:37:00 +0000
X-MC-Unique: oE-FVzRXPluH0lk2tQJLHA-1
X-Mimecast-MFC-AGG-ID: oE-FVzRXPluH0lk2tQJLHA_1796125020
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b30ffeb2f5so160195117b3.0
        for <gfs2@lists.linux.dev>; Tue, 01 Dec 2026 03:37:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125020; x=1796729820;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4v8q18aRSxSWl5yK4R+bmYbs7cK8CSS3RVSGoCfwjqg=;
        b=Ugxof6SZONQYuuKhLFw5a29eqcAchUgua0Uy5hJ2DBqetY3SYGd/IirBBKNUwqZNZC
         pbVthCmzi3U9jB8O5yuNW3TP/djlr+c1FuflWTl+oGeRbFZsQQaa7zJEIJdyGtLyxNW6
         DIFM4gMlY8/l/SbFOYI/U73cJichU6bS9/nWrHXYWtmhVepk8H04SJn6i7rzvqoqJ2JP
         2xdBVgUDZvrt0wLR6SViX6Z/Qhc5kM/UU1b0YeMjPEAhEKyF/nKTuqHcK7JmUcg3ZubP
         QWz4Hc/Q6Y90lClQplLc+bVGM2zfR4EV6nCc6++6BZleyqNdIV9Tg6OMOJp3TEGObV0L
         wA6Q==
X-Forwarded-Encrypted: i=1; AL+hErFvxSvmb1kirCo12wwJ7KN1DvCNSz8GlHVOV6H6ZgyfXtrCfi3LLb8BFJdJ9Pf2OlAw8qK/@lists.linux.dev
X-Gm-Message-State: APuU4Z9feeqIEDeTkGURA3dRVoZIS74trbw+xgrVO8Jy2x34fBDsIbDx
	7SCMFgA+Eow9+HipjEoXTeC3KOu7ZZbzHpu/Me8fe/wIZP4nkRiSzJTc0alqiDJ+3YVojar7gfc
	YrcL//A3EFuZTRAsStwxcxN78DP65onVJctN1Tyq/rXnI2cKbXgIalOzLIiiSb8fCPbyjvo8PTi
	aHjU2HNuWOUd4P45CQzy3jcUacGWeQzg==
X-Gm-Gg: AZFdTZelM6tjF+wM4mHbLfO8Ycv6BfwK1FsnXpL7kZ7k0us35WgFz1hfqxBQwKh00pj
	57PiCJr+PUfnhpOaY3+ASafvtsD82WCdMzhjlrezfx+t0+ta6qf9mOP/NXZNbVH3XCJxk/SgRV8
	1JUD004aUuA4Miwby6UdK8JqUVOim1XTWkgugkh9KXuLgfv5DG8EUGZOxuRp6jOIdTbb0+Eu2mL
	rlxAVlCx0CX4F0gnBcmZcZk7dx+tEKi+oq5Fq+BO1aGeA==
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id 00721157ae682-8b5205106b3mr165343727b3.59.1796125020115;
        Tue, 01 Dec 2026 03:37:00 -0800 (PST)
X-Received: by 2002:a05:690c:9a0e:b0:8b5:106d:b5b9 with SMTP id
 00721157ae682-8b5205106b3mr165343587b3.59.1796125019646; Tue, 01 Dec 2026
 03:36:59 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201064639.811114-1-huangsj@hygon.cn> <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
In-Reply-To: <aw6GYtXXhsLm3Eox@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Tue, 1 Dec 2026 12:36:48 +0100
X-Gm-Features: Aa3M54olaBzwcv7WV12CLXW3BK83yvgjO1kGM9YUYdNdRlDBztNhulPAVFS-Acc
Message-ID: <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
To: Christoph Hellwig <hch@infradead.org>
Cc: Huang Shijie <huangsj@hygon.cn>, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	jack@suse.cz, axboe@kernel.dk, gnoack@google.com, paul@paul-moore.com, 
	jmorris@namei.org, serge@hallyn.com, legion@kernel.org, aleksa@amutable.com, 
	libaokun@linux.alibaba.com, ebiggers@kernel.org, djwong@kernel.org, 
	sandeen@redhat.com, zhongyuan@hygon.cn, fangbaoshun@hygon.cn, 
	yingzhiwei@hygon.cn, wujianyong@hygon.cn, shijie8@gmail.com, 
	wangfengyu@hygon.cn, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	gfs2@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DPGYBHcG3IgMPjVpk4vFtoDu5iE-a8keUqjI2VGQd-k_1796125020
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:39, Christoph Hellwig <hch@infradead.org> wrote:
> On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> > Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> > reference on the next inode, dropping the lock and then working on the
> > inode.  That sequence is open coded in several places, each with its own
> > subtleties around the inode state checks and the reference count.
> >
> > Add a caller-owned cursor wrapped in a cleanup class, so that the
> > iterator goes out of scope as soon as the loop ends:
> >
> >       for_each_inode(inode, sb) {
> >               /* inode is referenced and unlocked here */
> >       }
>
> I know you've gotten contrary feedback, but all this CLASS and macro
> magic is a complete nightmare.  Compared to a simple interface like
> writeback_iter() this adds tons of gluecode that makes the code really
> hard to understand, even more so when in backtraces after a crash.

The problem is that in some of those loops, we need a custom
precondition checked while the inode is locked. In the
for_each_inode() implementation from this posting, that precondition
is macro expanded. In a writeback_iter() type approach, that
precondition needs to go into a callback, and that is a really, really
bad idea we should rather avoid. A "simple" writeback_iter() interface
simply doesn't work here.

On top of that, we still have evict_inodes() with a
for_each_inode_locked() type loop with an additional precondition that
is checked before the inode is locked, and hook_sb_delete() with a
for_each_inode() type loop with the same kind of precondition. We
could leave those as they are, or we could complicate the iterator
infrastructure to make it fit those cases as well.

> All for the tiny "benefit" of allowing a break or goto out of the loop,
> which isn't even needed in the usual patterns.

I agree that the cleanup class isn't that important here. It could be
taken out again, but that wouldn't actually improve anything; you
would remain just as unhappy with the rest.

So what's the conclusion: that we don't really want to change things
at all? Or that we want to change things towards a filesystem specific
iterator construct as a first step towards eliminating the inodes
list?

Thanks,
Andreas
