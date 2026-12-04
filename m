Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352193;
	b=5A+Hx/OTlBNVCvlMWqOhWpxaU1KpQuxtChuLXbyZAhUE4qPH1ZmgLid9qA32hWoVDFW7
	 7T52TR4zeL3egtlHUjnnOkfdCCHQi0PdI2Ij3pH1AEN9YMiwQDHcLFtS84elwmJdGpa37
	 JmLRWGkg2HY3O2IQbJwGduVTXHdhrGvq2ow9+ubG2d8W7tvj83VbIjgV1JI9n9XnmnjnX
	 O47XJxeljqrewXPi4SNYFu3Rpw6ACbNwH+Oe39FyK7yDUmkNVvvGFTfKSS/XYYnQK7xZD
	 G9SMeNqi4e9eD3S1JDj54AgSUgCeq0vmvX6Xi3LHsc4AU4Ljl9ErqcuFh0zOVzaz3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352193;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=NjTJvW907xbDmT4e+Kb9bsQNjADGeeSkDItGx/fdSUI=;
	b=1VyNCIkihjF3Y891FEw+Rwu3d8/rYSPQjjlzBecjS6bjirE2iDAtCx364RnZsLDRNybP
	 CB3qUaclkzg6CwAFPQgRy8feYUKnWEZ7uSc9h4AJWTkVVKPbLYbZmP3O1p+QQ8liHF9n1
	 1EqCxHNpQMTMZRJAvRH+yizQHN9jqsjRoBnySI7clTQ3nUvo6T1X7ZsYMLfCvolLm4f2M
	 G7mk8JK+oWI1Rrp736D53tvWI74X4maZrDdubM6lfc10/gYj/LfyPua9InZtstemRdF67
	 Ex8ap3hejYAWkZfEDNuUHEoS2Eo8wYxQOTIk87TD986j3QYBOX3nLkmKvfGAH2q4hLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Jr9LTNnl;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5290C606A32C
	for <gfs2@lists.linux.dev>; Fri,  4 Dec 2026 02:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5290C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Jr9LTNnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796352179;
	bh=NjTJvW907xbDmT4e+Kb9bsQNjADGeeSkDItGx/fdSUI=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=Jr9LTNnl3xHAlqzzOruYxvehcTXtYprRgNJk5Rb/vnWpiQ3vmsr3mcyw32VPXoayu
	 fvGMrkzdb4xpPAntA8Q0S78zzI53YpbSMCWIpBzL3gDHg/E1exsjC1pMPZJbPnjBkQ
	 plZnVyjDAx1srDZcvxp1lI4Vquf7jvbtcIy0SOVE=
X-QQ-mid: zesmtpsz5t1796352173t6cc4447e
X-QQ-Originating-IP: mozird+5sXkUURQDQRX/xGkJ3dc6E9vkGq1bI2rJfNM=
Received: from localhost.localdomain ( [124.126.19.250])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 10:42:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7821604734610339942
From: xuehaolin@uniontech.com
To: sashiko-bot@kernel.org
Cc: aahringo@redhat.com,
	teigland@redhat.com,
	gfs2@lists.linux.dev
Subject: Re: [PATCH] dlm: fix out-of-bounds read triggered by short rcom messages 
Date: Fri,  4 Dec 2026 10:42:46 +0800
Message-Id: <20261204024246.712872-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <sashiko-outbox-247289@kernel.org>
References: <sashiko-outbox-247289@kernel.org>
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
X-QQ-XMAILINFO: Nr5N425iK0yrd981g98J93rRxKT83Dkq/XzTdjGGQpska9ysnyY5/fiw
	ZwfsbY9B5UTsrn7c6N4salDFtkgo4En835vg4LFphMs6lJWpMmYnGeZIAILHyxPB7mjzhvX
	LuDTxkwpHvVGX/pbOA/j5oL8H3T+oM3c+fHw5pcPvK6Bb1+E1QJOvDEA2oI9XEQH1LZrtlA
	QiB/VCixZ7BFqaot/l4RkzaZZk+6SDwcs2kawAmTOsohwclqqi6AWRaC2ZI+nyCiaQLf323
	P6xHNC57LXtJy6f8lugnkrATZDIEG4oVClxd3BuLfSyq+ECXMZdcT7x6hc+tY4IprfDiDPL
	uuosLHoUdI6tCLJo0nOcu8f4EwJ9zMphLgFu4foixnNFLC7cwMbnwGfFI/7iX1dB3AmtGwG
	HYBhdX+vM0mgJpSwccq8Z0NNQyM+cvIrSndxnqz4Orw/frD1NcSim+sYNK2ilv0TLRQNjet
	oK4kNLkSHxmy0xfB9ysfKn07SvqTxuh8SkJND9TmuEqZ/teDP+czIWX8cetb/HorgJNacz0
	QV2gwRd9O7u36D/Hi3J8Zx5z/adzifzrqMZ8NGc1DtC/Xtr0sBQnz5qjHdO4MjnlQZAD364
	LYiZ9lbPnap+0Au2hOLnIp1K5oCkbAZn5OZC4lh+6K5J9vpmKvbu5bFhKa441TdfoIJZfUF
	heDkAKpxI9WNnMQ+apDr9RrHxVB4pboBQr9N+jdhPeq/zUAmlmGoTvg2z3h7wlMWWeMpsuu
	Ns/WtuJ7GCIevuAy8ml8IS+oBC4ueUyTTyUOrTCL0mdNT55RybgQl9gx/3x3Z28UBRQNiX5
	BGjSV7kW4hDPfjOZ5W7hHaVfYmV0EzAOXI6Qk4Cj04fvBTk9q4mahl6COOj/A3fTdXeL0H5
	jmcGpqcEIm7a4Bx1kV5+U5AlTNDflgUcOJSSBDn6z6hRzOeAKP9Rs4lkhLIBbAunguwBqyi
	b7JrIat3JtFGU15bkyNDLlxWqwrJeqRjOAQ+sa8WfdCeHoJOjz68bMjo+nI659PSDANI7cv
	6CKncHZcoRngEEYlrn6/rwzYu5MgU8X0+fzMRUSQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

- The short-message rejection path no longer dereferences rc->rc_type:
  the guard in dlm_receive_rcom() logs the validated h_length only, and
  the sizeof(struct dlm_rcom) check is restored in
  dlm_midcomms_receive_buffer_3_1(), so short rcom messages are rejected
  before reaching the recovery layer.

- Confirmed via git log -S that 63e711b08160 dropped the midcomms length
  check; the Fixes tag now cites it instead of the original import.
