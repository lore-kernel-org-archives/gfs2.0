Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355068;
	b=DVcGlru7kWDK6B4f6sECdkJqjjBnCbglbPNsjsHdyfnkRrJJCd6OVMrwdPmF2h2UsF1m
	 xmXQoae7jvYXBfvC3xvk4m3pfumtWrClN0x6VGy/5zm09r2+HPtMjIG5y8VU5BuW8HLdn
	 FTpj+cCvAg2i1ig3i+pLJoewUcCBNuWBrU4DcGMgY3Yrx2aWEQMaz75/vc4dbkFmWrtZR
	 y9irIbJHiKf0R33lG3Qja7T9J1WISQAnDgHnDQ4A6Zaal+Sn33rNe6mIENLzjod6razGP
	 HDHPBTxamuz843zcEtbnVBNRB9snvd4QrREpfq3kwF6b8n7Q4U+v4W8xYT4Y+RaErzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355068;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=tKdH8CyJp2+WD9pqtqngXl27tV/c0zs0kJRaaDnHsgM=;
	b=vsli2SRpx073v5bz6yRKXO2TMeX2fccQN8Y1Ol42VdwGK9Ca95GVkCOpw8EGlTOO019W
	 uF7PDjqyqXcffZfj7tahesrchkv4SUgUm3rYEPEPtaK2+88bjlBMRi7WBtJca3U4Gf84q
	 hQXLOG7xSsloJJA/uHQotNlsmU9wlZlXPrDA/IuN8VVGtcv7fyxMlbzxeRoKw2gFiDuW7
	 8385W1ZocNIGkJnzEQxYFUREjFxvFpVN6DIRg2Ax6WMajTx/sBMKnhbkupfz6/LELsk0G
	 unoHhkMpcvo9J63PS5Dgm58DHzIFhVeb3zU03fFZAd+4ulJS05rH8TMRgwopeDAIY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=gUutefNi;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27703606A322
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 03:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27703606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=gUutefNi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796355047;
	bh=tKdH8CyJp2+WD9pqtqngXl27tV/c0zs0kJRaaDnHsgM=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=gUutefNiCsl4gD2hOLM/Y60wK5JzBWQqVxd7MUqOxaybW8A9xRe75+eghig6nMGpc
	 JTqN2edRFvE156mSGH041cB04r60iT8sonOvX4xfXKI3HTZMM7vD9rtH+0s9eAnTLF
	 nHHcmpxfFTya5iB18Sr3N81OQ6zBkV0nv7FcRpgM=
X-QQ-mid: zesmtpsz6t1796355040t827d5310
X-QQ-Originating-IP: dZXF3rmJvrsNiht5NOnvAq7KzBsAawLP6/6q6gDtmEY=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 11:30:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13035280459418218511
From: xuehaolin@uniontech.com
To: sashiko-bot@kernel.org
Cc: aahringo@redhat.com,
	teigland@redhat.com,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v2] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Fri,  4 Dec 2026 11:30:36 +0800
Message-Id: <20261204033036.723012-1-xuehaolin@uniontech.com>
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
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MS6iSnVqcILW+NXThgvVomvClNpDCFv6vjpphXDX/XrNWCbXvAjxbKIU
	Mg176QNrjCQqOa402ncR07o5Wp6zl7F3g8Z7dXpBVqxEnmmJ7siMJ/crxVLWEgqopDiW7GS
	e9CQn3fUbs/gE4Ik4v13zY9IQxCgHO9DoTYYCuAuzVD4TV4Yu6G4p0heXoZJfgcCtl/VMLm
	np3TfVfuw86AQ85pzFgcn7uQ4Z66H8WSikijtF+B1DNGfYTiQb3UasHwmtebUEIPpVLidnz
	AOayxfJAvlnzdNkY1G56sZV4Yqt48prGJfGWm7Y6C3c7+efZNVKKEAZDENBhrBkoxy+Yd7c
	he1k9FLWKJlVbWLdpgLfN+cErm2J/5SikBmf26baMCh8xP6c99J6Zgca/2fu6BxJTPdI4ak
	Cqoc6W0NbXYPGDgRU0LdYBBdo1gza94NWT3ysAjFWxvPUPUvbF0AiUve8zLYqy9FTL9OCCJ
	CKBbJQNUoZTUlgrTBMquB266Atg+HOiVc+zYMoLqJdnWeUw40T0b4TCzC3p+2qfHYE6owhI
	ZGwFf61GO4sWiOr0mBI01h+3b8nqmW/ZFkfhliG8ajbVaaPHiZ3hU9q2iOS5RvjIPlVT5vr
	zTrosmuf+OJsh82+DiFgQNkSh1A6bgcOAee/+I39YG9chKEn/U/m4qqtLx4c61ufn2PcIs8
	TlchuGDMDxdHjf2nRNfNL3Y7qecKdkcyRWX4YmBU4OrujO5yrbH6BdWjUX7IkYB7tO4iNO7
	C3cXMFGZ19yRKp/MyQ99+EfLj/090yy6IUaIB4ACbL92brxH9QuGWW0IvPKZlewpEy2ECZ0
	F4IRtofdMIlFqieXanmeUCmGKfged8G0mKr6PWvHjY7rypC9WGm2e7VQQGjN+JXGo/gn7IT
	ptD7DvtCqsuDG6vGp6ZOig+gKe3lUOZOWI5PtrtkS2W5oE2wVEJW12oo16nSJJ23YrXioJl
	5e7U6pKdm7UdEt8XwqoxMaDEeTpT22KmoQ/5d45k5CFosHPzO6njzu2hipKKvtT/ORqFh/9
	ALvMTKazjnz3w6iQ+YOtYimXX+UvNOCbVfctUPwRF8Iyl/LYG7SaWNarwFyRcmhpjdGa8jN
	g==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Fixed in v3: the sizeof(struct dlm_rcom) check is now restored in
dlm_midcomms_receive_buffer_3_2() as well, with goto out to release
nodes_srcu before returning.  This closes the rc_type out-of-bounds
read in the 3.2 path, the dlm_send_ls_not_ready() heap echo via
short STATUS messages, and the 3.1 path - all three are rejected
before reaching dlm_receive_rcom().
