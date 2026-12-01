Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117161;
	b=Y46n2DOiFF2hInWdp1LJzzfRfXgUN8stPmUOeSbsJOdv/mo0HP4mRQqqTIVRCagyLjd2
	 Agl55uL9gW8tzYYy5ycR9M0XStSTLhbel4PAK947dwpUHTbICTxYo92nBhIx/bJOrfdXe
	 ++YkMlbFi8DzmP79iMVIsuDRyuenBG9xJg4PgPcLzP9M80BUWRGHQDBjqSFuM0o3ZYBJc
	 mXa+KrBRQNVGJjXLvmStV2mQxhSN2rzjMcbDd1/9Wf1d/ftyjqKQoRhoHKaHYzqkorJN9
	 +0cSDSa5wgj2w0WR0NNKMs+XHlbf10HS2xx/Ei5uyMlbSwK9WJgw/bkiZXUlZ71+EgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117161;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=Fi1YxxT386PsNQ/YDK+Ig9PS1rDR2myNVykpN8XCgl4=;
	b=r6SZrB6R+DPJgjMUdabzJNc5zu3gAKp+eatnJwFU1+T//1KDySnDFWwrSrhyVQAjyHuh
	 P46JRrM9dY4P0JnftdvfHXJQvInISDoGwcBz32tGyDt+d3EFVt/0kAYK1Ly9eGXXELF2v
	 9+c28qw3kTZD+9G/zb6p4Tge+PVv3++RX1giSs/dzId/zfT1qgAb3yRKMIQUSCyH5F0kO
	 3I/ih2SPSJpUyZJ7tJSosiO2Ex1EhpHR3g0yY0KO6p3MdPIy1nb7nmVw5+w97cEODn49+
	 aXJQ14BQD/bOF9i4KpiIi2uWwFCrAfJkf0lN5OlGFAfbT75lqNCEy32/U7MNO1EzqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1881606A691
	for <gfs2@lists.linux.dev>; Tue,  1 Dec 2026 09:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1881606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdwVP5cDfzVcBZ;
	Tue,  1 Dec 2026 17:25:49 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jdwVM26XzzVhfS;
	Tue,  1 Dec 2026 17:25:47 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 0F945DC01;
	Tue,  1 Dec 2026 17:25:42 +0800 (CST)
Received: from hsj-2U-Workstation (172.19.24.226) by cncheex04.Hygon.cn
 (172.23.18.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 1 Dec
 2026 17:25:42 +0800
Date: Tue, 1 Dec 2026 17:25:40 +0800
From: Huang Shijie <huangsj@hygon.cn>
To: Christoph Hellwig <hch@infradead.org>
CC: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>, <jack@suse.cz>,
	<agruenba@redhat.com>, <axboe@kernel.dk>, <gnoack@google.com>,
	<paul@paul-moore.com>, <jmorris@namei.org>, <serge@hallyn.com>,
	<legion@kernel.org>, <aleksa@amutable.com>, <libaokun@linux.alibaba.com>,
	<ebiggers@kernel.org>, <djwong@kernel.org>, <sandeen@redhat.com>,
	<zhongyuan@hygon.cn>, <fangbaoshun@hygon.cn>, <yingzhiwei@hygon.cn>,
	<wujianyong@hygon.cn>, <shijie8@gmail.com>, <wangfengyu@hygon.cn>,
	<linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-block@vger.kernel.org>, <gfs2@lists.linux.dev>
Subject: Re: [PATCH v5 02/10] vfs: add for_each_inode()
Message-ID: <aw6SlPikZMznuJ6O@hsj-2U-Workstation>
References: <20261201064639.811114-1-huangsj@hygon.cn>
 <20261201064639.811114-3-huangsj@hygon.cn>
 <aw6GYtXXhsLm3Eox@infradead.org>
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
In-Reply-To: <aw6GYtXXhsLm3Eox@infradead.org>
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)

在 Tue, Dec 01, 2026 at 12:33:38AM -0800，Christoph Hellwig 写道：
> On Tue, Dec 01, 2026 at 02:46:31PM +0800, Huang Shijie wrote:
> > Walking sb->s_inodes requires taking s_inode_list_lock, grabbing a
> > reference on the next inode, dropping the lock and then working on the
> > inode.  That sequence is open coded in several places, each with its own
> > subtleties around the inode state checks and the reference count.
> > 
> > Add a caller-owned cursor wrapped in a cleanup class, so that the
> > iterator goes out of scope as soon as the loop ends:
> > 
> > 	for_each_inode(inode, sb) {
> > 		/* inode is referenced and unlocked here */
> > 	}
> 
> I know you've gotten contrary feedback, but all this CLASS and macro
It seems I did the work in the wrong direction..

> magic is a complete nightmare.  Compared to a simple interface like
> writeback_iter() this adds tons of gluecode that makes the code really
The v4 code is like the writeback_iter():
   v4: https://lore.kernel.org/all/20261125091157.1822521-1-huangsj@hygon.cn/

Could you please comment on the V4 code?

Thanks
Huang Shijie


> hard to understand, even more so when in backtraces after a crash.
> 
> All for the tiny "benefit" of allowing a break or goto out of the loop,
> which isn't even needed in the usual patterns.
> 
> 

