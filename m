Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301442;
	b=24Af+V76AFYOsFEFhntru7qQB0CTky5//vyyI98Hr6zK8mv+HXyqupP8SY5hHTd7xUYs
	 ENsu2VQvMMP9qpC5BqWcNF5awRf0XG4IhYaClJHskxl9uNnBZIhnPoG6IAIaIni5a5Pme
	 2qdWaEqJf15nW1RXaC8IBaxK1Ax85JlRk7MhCiWzEjFJ+/yJ1PnXCNFPDVuZci8x17L4n
	 0XUY4n22Ng+CbsyH1ugH0HU3eWG7szjuEN+RDuRlEfxrbAmd27kbA47h+TUnHXqFipPgC
	 5o1J3kIEVpR12rJouewFHNJm9Y6CHtK3qu9xA6opPnXZHOiZCP6HQnygmqZXEzmS31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301442;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=b62ttaTqGnFQb4ou7VAxBHZhjo9O4M0qRk5f9ssY/Hs=;
	b=uOEVZeJnejvaWjs4RbCNR+qlJHX1kyRwD15YSoQj/PCB133jVaEQCyf+LalyUw41bKmP
	 2KKlhsXDZIH2AiNUIHvtCyWK7eqDhwQK2n2UxH1MN/gqmvbFhSnTrS+Y5T8ecto6Ec9Ku
	 pFQ6rSF/PVsx1lTi2pvOXfD0G5PYJBTHevCcxeVqVDaTWCzjjAQ9BjxsSXC0YhzvNQ6Wc
	 t2/aRd5+eb/Hard55QjqPJ0JNnWPPHU5VgqmA/4cetWU5elZLShGpDBTd+7hvtf/yoLWV
	 p1L6BSdGkkhai47OsgqJHk66KMkeT74B6z8WOkYyhq97MhOS0SoH8DMZRooN4SIHZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 892CF606A31D
	for <gfs2@lists.linux.dev>; Tue, 15 Dec 2026 02:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp2.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpLT06ZMDzg1cV;
	Tue, 15 Dec 2026 10:23:48 +0800 (CST)
Received: from maildlp2.hygon.cn (unknown [172.23.18.61])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jpLSy5kKXzg1cV;
	Tue, 15 Dec 2026 10:23:46 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp2.hygon.cn (Postfix) with ESMTPS id 1BE7C3392CE9;
	Tue, 15 Dec 2026 10:22:00 +0800 (CST)
Received: from hsj-2U-Workstation (172.19.24.226) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 15 Dec
 2026 10:23:45 +0800
Date: Tue, 15 Dec 2026 10:23:43 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: Christian Brauner <brauner@kernel.org>
CC: Andreas Gruenbacher <agruenba@redhat.com>, Christoph Hellwig
	<hch@infradead.org>, <viro@zeniv.linux.org.uk>, <jack@suse.cz>,
	<axboe@kernel.dk>, <gnoack@google.com>, <paul@paul-moore.com>,
	<jmorris@namei.org>, <serge@hallyn.com>, <legion@kernel.org>,
	<aleksa@amutable.com>, <libaokun@linux.alibaba.com>, <ebiggers@kernel.org>,
	<djwong@kernel.org>, <sandeen@redhat.com>, <zhongyuan@hygon.cn>,
	<fangbaoshun@hygon.cn>, <yingzhiwei@hygon.cn>, <wujianyong@hygon.cn>,
	<shijie8@gmail.com>, <wangfengyu@hygon.cn>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-block@vger.kernel.org>,
	<gfs2@lists.linux.dev>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
Message-ID: <ayCkr6j7Oma1HxrG@hsj-2U-Workstation>
References: <20261201064639.811114-1-huangsj@hygon.cn>
 <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
 <CAHc6FU5L5oc7gnsDZb-TwMDYhg1Ha9Oi5qUyB_0hCtSbFGz5Dg@mail.gmail.com>
 <20261214-zupft-beinbruch-arztbesuch-4483b55a9075@brauner>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214-zupft-beinbruch-arztbesuch-4483b55a9075@brauner>
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)

在 Mon, Dec 14, 2026 at 12:47:50PM +0100，Christian Brauner 写道：
> On Tue, Dec 01, 2026 at 12:36:48PM +0100, Andreas Gruenbacher wrote:
> > The problem is that in some of those loops, we need a custom
> > precondition checked while the inode is locked. In the
> > for_each_inode() implementation from this posting, that precondition
> > is macro expanded. In a writeback_iter() type approach, that
> > precondition needs to go into a callback, and that is a really, really
> > bad idea we should rather avoid. A "simple" writeback_iter() interface
> > simply doesn't work here.
> 
> I don't think a callback is that bad here. It's also what Jan could get behind
> on v1 (cf. [1]). That way drop_pagecache_sb() can keep skipping inodes without
> pages without a pointless __iget()/iput() roundtrip. It isn't a callback that
> does the actual work for the caller.
> 
> > On top of that, we still have evict_inodes() with a
> > for_each_inode_locked() type loop with an additional precondition that
> > is checked before the inode is locked, and hook_sb_delete() with a
> > for_each_inode() type loop with the same kind of precondition. We
> > could leave those as they are, or we could complicate the iterator
> > infrastructure to make it fit those cases as well.
> 
> Leave them as they are for now. They look at i_count before they take
> i_lock and Jan already said that evict_inodes() is special enough to
> leave it alone.
> 
> > So what's the conclusion: that we don't really want to change things
> > at all? Or that we want to change things towards a filesystem specific
> > iterator construct as a first step towards eliminating the inodes
> > list?
> 
> Neither. Let's go back to the plain iterator I sketched on v2 (cf. [2])
> that v4 implemented but without the cleanup class and without the
okay.

I will remove the cleanup class and the flags for v6.

Thanks
Huang Shijie

> flags. So it takes s_inode_list_lock, grabs a reference to the next
> eligible inode, drops the lock again and hands the inode out:
> 
> 	while ((inode = sb_inode_iter_next(&iter))) {
> 		/* inode is referenced and unlocked */
> 	}
> 	sb_inode_iter_end(&iter);
> 
> with the optional ->eligible() callback from above as the only extra.
> 
> [1]: https://lore.kernel.org/all/wrknznlm52ffratfpdoe3otqhkgyd45vgmvtjkixrvurwpplyu@sfpz3yiwhidy
> [2]: https://lore.kernel.org/all/20261120-mitverantwortlich-drehbaren-kantholz-241300d20168@brauner
> 

