Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510650;
	b=j0GUPebB64OfTkZ8InKaIuGzy6JxuvQLOCOv69zOfH72boMgbvemCyWlnweVTIdNRHeA
	 Zx+nTxiAWqpnpPvesgY2qJ2nTfzpiGkdoMtK+8ZxcpI0dQgJOZnA3jIWPK/eXazDQUV+n
	 Gv2qnhQIe1vsaKRrkWtxq4pfASIo8RrcqZ/egQUK8TjzXEXFjfQceFADHJUKpR2OyD8oo
	 v/LFMWUj1SotoT+yGQdSj7xWL7pQznWpCVGJFtUBsR0f1rs0pqOVefzkU6LaybUR0LP1m
	 w2VHtCVoHW6lG1Nvy9Zl0RHlu8H4EE96IJ/QfMHsC8BvcokbpQmingOaM7KAivM1AOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510650;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=HWUTyDolLVAKy/tybmfG1PkW2+QWPnjSh13zJfzg1DI=;
	b=uI59oFosoGvlr+7vD1HIo1hb4LYVO09YhQMtyeRCZPfrHHtOaUAnJ/N/K7QRd0hy5VeM
	 xbqB/uHGfvIcWyPxzJPr36a8F1BCqFMK858zu1z17pH1Q29wNYjh8uQdaKh2RwwxgzLfw
	 CJ1HzzR2y+2BBKk7wiR1ju8iUF1PGDx4f/Hg62lfniyFowMDrvbfn9qejTw8Zx7fkG/hN
	 9C8RQ4wueLxJpP9L6/5z3CXCNfPmbZsCH/J55nlXxArq/FiFbz9MV9CTDJo6PxFZY6/H9
	 mYX+Ly9D50THTpWCe5TuB+1mpe7MCAQNVoEaF3/AAZEqu40WNmmCX7GmvlC5yfFYdng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="hz+AH/Ff";
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F89606A31F
	for <gfs2@lists.linux.dev>; Tue, 29 Dec 2026 02:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=hz+AH/Ff
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798510593;
	bh=HWUTyDolLVAKy/tybmfG1PkW2+QWPnjSh13zJfzg1DI=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=hz+AH/FfWaQ7rUu3ST43moOYz7/+8eLNwUfAKVfQN7Su+WYARBDQOuuyw8l6leU2c
	 21L50ls75Jnw9DWEPCgK+T1KVyKs92axQ7R6MpkZ8DEqxNZBu0KFYZH04pGK6AzHDP
	 MT1YnJe02h5p8/r/N96oGzcgoNAm6EwV7J8QWLZA=
X-QQ-mid: esmtpgz14t1798510587tfc2bd220
X-QQ-Originating-IP: BNOvPIfQ/KrKCbXwpTQ7GR+Xeg2v28fpFwmnMSHU9U0=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 10:16:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 9498523638043516151
From: xuehaolin <xuehaolin@uniontech.com>
To: Alexander Aring <aahringo@redhat.com>
Cc: linux-kernel@vger.kernel.org,
	gfs2@lists.linux.dev
Subject: Re: [PATCH v4 0/3] dlm: fix out-of-bounds read triggered by short rcom messages
Date: Tue, 29 Dec 2026 10:16:20 +0800
Message-Id: <20261229021620.160854-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214020849.550590-1-xuehaolin@uniontech.com>
References: <20261214020849.550590-1-xuehaolin@uniontech.com>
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
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: M6x2tnEVru4e/aFWwxeSCMyk7vVhIuYfnIzMhZcYusPtxT6zQwGblxRY
	AjkJ1qPYNvMmyG/LYBQYjRkP+3A4zHbBuX35Lih+wKgjax+zcfexBwKOJl3W9iNc0/W4265
	9knJtNcS+DDXuLz858nMriKwRPFFA4yuPVfmQnuFh4c8WwtV3LsyKze8Avu91DVToWTsxZl
	Q1vfLTUofKpKD+PBFBR1epdbvWxez6a/G+3kB73r1DmTlD5e915a6MWiPjc5aWCHk77Nq1W
	HtyQLdGN9dN59coIWf+AYbXOgevXPguM6Xiu05ndi0bztnX8q/7JXNkrYTYzNDSXiOzArKN
	QbBqVbQxjt0qdkxddnAyEfLyOFUn2chUhyHkIRxqfBBeFbDz58Oaiu/MpcNUzxlzuwpdV48
	0UuTDiNZZaFmwEq4712DEfcuKzcTfAsBgtHEphbxtNmqv3KE2zo6RF//WQ4p07or5tNMZmY
	X6CqXV5pcLfufi1QsKOhRtlsWaWLaD7kfDhND+UGujkNrkpsDKH+3TBXJlIRnea++ZVqWhd
	ikDLYihoPpGzWuCxpBYuzU/Sdd89I11rkJO7dsWYx2cSbNxN0ku1QS3DXeyjP81HsCNClsz
	W0trgS77My01fjhVE4SlTtaC9Pj0AQsa8/DyjDzJXLtFpBhRxDJhhbMbGa+53Bs39LShm+U
	fTyM7IEcwY2Nm4sBKiPL3KQaB707ArLqgZZn6Q2ib8Wv4n4ay1FBvKekEVga4UKiF4Z5BB8
	tOYh8D4Z532CL4BmRfzPCZz7rWvrp/TSEt3doO8utTsvVqz+eEQ/+p7H1naONKRLCG/F2lk
	a/3ycTQnnD9oVvpqfgyLionos5MaCCMNHR1WulA2Z6eo/5Y3WcdqkeomnH1NxyUZ4Xd+Y5+
	8GDI+QqnJz5KOrfZkiddykVMeLlIxh4EKkGTdB5+iNuYdzGEimK9QQYol4lHP6pKU0fKCO3
	8jcnrkPqHkMOi9gLVUcwxElwdgxXWwp0v597L7Ku5HuNePAtkcLvubgtYp3XuMA6I1c7oIj
	9ifA/6Fw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

Hi Alexander,

Gentle ping on this v4 series. I've addressed both review comments
from your v3 feedback:

  - Split the single patch into three, each with its own Fixes tag
  - Changed _dlm_master_lookup() len parameter to unsigned int
    instead of adding a "len < 0" guard (marked Suggested-by: you)

Please let me know if there's anything else that needs to be changed.

Thanks,
xuehaolin
