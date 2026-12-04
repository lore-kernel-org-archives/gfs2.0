Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367345;
	b=EnlASMixMoxGhbN6/8P3bClVvYSTxL1b1uqSVDqA8rmnwIBfZ3QNXUDYhHNn9y/LbW/X
	 2UNXgYJ6TlDz2W/gMGu4/8lQCTAFvgOd2SkQfKXnj1SNLJ9Ene0iJvHhDqFKMjE8N4QLn
	 Zlfsg4BBYbdxYQNI6oe43KtCMRp1vvz9my1Kad9J3REvkRiUZdAap+tqlNZ8ubKgveeXe
	 bdpgDtIh+BC0pz3yzyi+vkE75mbjMgH7459kjylaTK+yX7jD4c0Q7RYLtQkQbkqXpT/aL
	 s/025HHrl3hyA6/uxboLRoo9dravxPsASZzx63sgI3V34xlCpSv5g7w2fTwTbzRCCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367345;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=tKdH8CyJp2+WD9pqtqngXl27tV/c0zs0kJRaaDnHsgM=;
	b=Kdz0YRh64L6WpT1cw5Gn6wEEiqLo9OxPvbuwkJOax5c4rDaxgnI+tZT38shpDkrFIrAL
	 guULjmsaEC5m3I6gMC6IZOPGuW2T9AZwTk/LNBmEUP/PCES7ccJ7hyNAcGWZ2L92l4q26
	 6FvjQA04dcoonGJqpzJSJwlQ+iMf0CyXYH3Mw2stDxbG2Qn5oMiKXPwWdXgns1SUnK153
	 iz9foPfi5UP9gtqPfFqJAnrJDEEC7a9a8a0uswhaoOAnaKeg2iItxB4aNsDi6j4uEsTv+
	 Ce/M86mXiX4m54jvfJtzQS5j3G+XmApSMJKHpAXYzl0V24MADasm+aLLo1uGlABGJJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="GrG/+s8H";
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D26606A322
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 06:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D26606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=GrG/+s8H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796367335;
	bh=tKdH8CyJp2+WD9pqtqngXl27tV/c0zs0kJRaaDnHsgM=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=GrG/+s8HzfDK49DZgVyvNAlyFRcps8EuqNB+FTav05zzY48hfTcWg8GkZFAOObjPI
	 13iX7TsFeXW8SZlrkgq7podeBEr0edSWqKUD+lT68MKxyuxwMmK5tZ5CTZroTP2T9e
	 ZD5ihCy34O0Wo5LHbjdcJiKYyOm/jd3GfiMBjplQ=
X-QQ-mid: esmtpsz19t1796367328t713dd831
X-QQ-Originating-IP: LFQnxLGHCcMO41zkZoBAbRyeKLBiSAEJmOd+ojTZp8w=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 14:55:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9632337295446979104
From: xuehaolin@uniontech.com
To: sashiko-bot@kernel.org
Cc: aahringo@redhat.com,
	teigland@redhat.com,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Fri,  4 Dec 2026 14:55:23 +0800
Message-Id: <20261204065523.763111-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261204031608.719430-1-xuehaolin@uniontech.com>
References: <20261204031608.719430-1-xuehaolin@uniontech.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MT22RekSGZMxXE8PgX9dx7rB8F9u3eRRXQz4tcF+r4FXbM4DOtQkXu+j
	ssG6ZV4WsrJWs171mZp8hy9VXi7FKHjkEVxmbYV+W+is/Wmhq28QrAcIc7fbLBPnVYaaTnd
	4tie7lU7FxsG6+8VXsDibHbcEtRLqycx770yJj+u+atePZq8Dlj2F/ekvoSxofncxV+B/iz
	LmMmvSZvtHuK8BP8T9tUtY4KWoQcsuMXtztYRtL2DlwICEGbw7E8vUvPbhi767YaVXGTvWr
	rt/+EBVzKF43XzSPWptD2BimOXF7N6cbmo2qY8rTY8MDH9mDYQfxUyBqhgZVhhPj/Vw7Kj+
	ftHGoeRuR6mlBBxowALq8svrAYRlHHPKTffcyyhNUiXEUrYPVVFbqXxY2HAJ9GEXzuBw7b0
	EvkHUeWMI/cNSt5/PvGQDAe2BJ228a4qiepTbcoyBNjqNXLES6Iz/ecVGNlwDL+Xln/cUp+
	3q53pjj3ouvawNdZIEDAuECeL2EiTBMXYNUn370J/sU7pQUC2vnD1uefMf+1W5nDPEwrPQp
	HYHRkKFOLE3ITEmISWMNTHcKphGuTdshCBiHWePREEC2kv9RzuBf30ePDx1yd6kXnTdYk2P
	E5mt5+MsGKE4JKe9rkMKOt8BGXQyQakTlQC4GX5ajOMlhiswrhPFl7oRi95Hc0ompG+B/qW
	kivYBRxoY+dAd8Zo5aAOO2Zen5qzRK1Map72YRdfCRsxWOOmBc8vRxo9qBeOpIAOIDY6DKo
	VruZxPrfmlL8yeFPV4lvB6K7cyCiTUzgTz38a95mcgqLjopk0w9MFWchb3+31poCKzuahZv
	JXpK8Rw+ZDqPHLOyoBLLfEu+6MkV1vfxNQJBRl2eX9BFz+fsib8xD30YbK/hUPX3PPKOq9x
	Aej0uBvpy0PJF/hYWBfn6LyQQmGR4WygBi2U2D7ijbLdVnaGIrmZIJ8WIIxqlhyYneH2XGg
	jmlsllyQS7IGPJ1Z62cvE+F+Ig/aI56xDD9ucGROmg8ppm/QzGzw1Jc3awa97RVxPDv63wF
	wWbaYaJE87LGIde00iTFPo2IoJ9kQ=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Fixed in v3: the sizeof(struct dlm_rcom) check is now restored in
dlm_midcomms_receive_buffer_3_2() as well, with goto out to release
nodes_srcu before returning.  This closes the rc_type out-of-bounds
read in the 3.2 path, the dlm_send_ls_not_ready() heap echo via
short STATUS messages, and the 3.1 path - all three are rejected
before reaching dlm_receive_rcom().
