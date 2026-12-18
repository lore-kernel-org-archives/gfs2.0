Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619997;
	b=2CVpdcFoxNYBN5xBm/xf5gBtVkAsbWjQAWMIGq1VESMfeL9b0k1659kvTFSTREMkPriB
	 BHCDBi39nHsRsOGgduwx8Q8dwBSJje4bNCyyOqNyB3Wp6hC0YNL+yssBA945RanN6RJpe
	 MRPO/8HdN1aiQ18ZDC3/H1+sXLav2Qo9XRAgdVD2ZRItiA94FuSBXIEX34eEtib9nbaBx
	 4JWxLA2uNFn5uCan3tY+cjoULQdDm5ySiI8y6StqLovE0cx14N21XBWv5c8eWVOHrSr7D
	 g4wcKFEXCAyQyuxL4KeVvXwsqZbFdPFSzCXiiM8NwjtIb9BhwcdLlkHjNvAfEicBlcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619997;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
	b=oBv3xhdhzDlaGTrs2cBBBrl++FUD1flQ3TEroADVCrT55ulnyA3+Z0rZ/eQciRo4aWaf
	 /QAiTxhbzQW185EXE+qrHpmiE012Fwn7pCFyLfHHVoF5ku84zWn+QOGWGVbIrBcwPx/dY
	 2ftQmxm/S4lHc3t/7OQrdDV6m2Zo7yzZ/MrRpOMfwMyYKZjiZGvjx3Iq/2YdPwpAxC5Dk
	 Xv+gPx3UOCCa+RfopUbvnDYy+1+T9DlSAolrR2exc3BV4oISU4e2O9hclk4rDO8PsTavg
	 1m/nsIG8+EeBDptin2cVnrcqTDd0/Espbv2VLQPFjp6zNYSvcFQ90DdYeIKUsGdH/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="f5Z8D+/2";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F6E606A33B
	for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 18:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96F6E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f5Z8D+/2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
	b=f5Z8D+/2z5/Jy1DP2hz0JH4ZBZhceiIac+qUeJ/SofZTMtIndu64DVnbR41ecPI5DFTGxT
	V4oRH/7sIOQJ1G6fqz6ub4sZ3sz7CXWDQtbwTB7nk96CrsK1/w+/G8kGCV+zsEBOVIloOj
	+lgbn1rM+wl7Oc8sINjg40sflE17cL4=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-0oaarqFYObKh1j-XHbQVTA-1; Fri, 18 Dec 2026 18:53:13 +0000
X-MC-Unique: 0oaarqFYObKh1j-XHbQVTA-1
X-Mimecast-MFC-AGG-ID: 0oaarqFYObKh1j-XHbQVTA_1797619992
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so40699181cf.2
        for <gfs2@lists.linux.dev>; Fri, 18 Dec 2026 10:53:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619992; x=1798224792;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vgSxADFQRDPPHS657vKORDweHg5VHRRoQcm8hmQam4=;
        b=ZzsVzAwuEfkJJtCcDvZxrTfi6Ld30VSMMqxyZP/6/qqt0/VEZi2Hdd0RTRbcMxTMr6
         YfaZJXdWpI32QwvG2Xk5qlXwKVVRSY/LTjlSlRvlhVFgsmZyWNDNINfsn8rEoOUrAcUH
         oTqYtGI8sn8FZN59PFSHD4bqt2Pz/WAmbDoSb6rywXXudH/6ODhDhhFwRsGnGDPQ1pjz
         IxLYBSkJ48MgFqaGuawCFH7JJ3TDSdPdHurZ6HPy2FWuZ6/x0Vhpjc8ENBXuFRC6v6/n
         QPIZhRl2uWixHqqOCGnA1hYFkrDVrXOEqMQue0EUezal2B50bAMEmNDftHEUVhLiT/u5
         kN+A==
X-Forwarded-Encrypted: i=1; AL+hErFK8vSNjcydmvHAr0Tr37sRo06Jaq1y6AcnJnDGg2ZjVl3d5fMT+s2Kcvh7ioKUUwHOXL/A@lists.linux.dev
X-Gm-Message-State: AB4q+uHWngzfMqt1b/dztLHJB9BVUZll9phkGAy75VELpIeYhQOlxZL5
	6ELnEdpOh+trwL6w5jfAiDh3DQrm+a+Lw3ORz/0omFaQnGxmDJdgYctXCEnfHVkdsrP04KuLC+3
	4Mo92+SiBUvkL/NMUdkWAiS2qKoBxttEKfeqDaOTrcNabAre8UfBB8eFAnVdz/+E=
X-Gm-Gg: AZFdTZdQTG+bMko8geeKq62oUwhUGugmb4CtAYIVz9H3/JpCUFH/iDirVBrafNsjOL/
	5434VDXlIlDUtG0VdEOR8UHZo2w9YrLfoSLdI0hQzvUxmZYYuPdi2CW2cJczJuycjfXTlyqBUUc
	BJVct002zqKau8HOkcCre4CD6JctUcvXQmk9lJkcWZUqVPYQz239oT8nFS27+Yhv2mfb4eS9Q0S
	oo8MNWjqGy/jTvAfFvIXvMLAVkNvdL2idAgE1YfZ0ovHAL1jn824qgOBeVzri4j57gSdUMAGasw
	rwhnVJhRukWEicJk0C9C5KIhLbC3485MISBULhkYsRhBblzRi6ARZYiEBVuLRI5k7UiBIVLODSP
	GcLUFzGvQoOofr/HVBpcHxVbfKTHMbOwv1j78zim/Cm56P3ZRKicqn/8UjXE2mLJIlYCx3oA82/
	F47gmoSw==
X-Received: by 2002:ac8:59c4:0:b0:560:5d0c:72be with SMTP id d75a77b69052e-5605d0c762dmr45957241cf.75.1797619992065;
        Fri, 18 Dec 2026 10:53:12 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:560:5d0c:72be with SMTP id d75a77b69052e-5605d0c762dmr45956961cf.75.1797619991477;
        Fri, 18 Dec 2026 10:53:11 -0800 (PST)
Received: from localhost ([2600:1701:430:16b0:894e:ad05:215d:9827])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm77037561cf.15.2026.12.18.10.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:53:11 -0800 (PST)
Date: Fri, 18 Dec 2026 12:53:09 -0600
From: David Teigland <teigland@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, gfs2@lists.linux.dev
Subject: [GIT PULL] dlm updates for 7.5
Message-ID: <ayWBFV73KXK320wc@redhat.com>
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JTBgencnL1KgP-jyBR5MbNC_Vq5SKcp1K_RSCmpx4-s_1797619992
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull dlm updates from tag:

git://git.kernel.org/pub/scm/linux/kernel/git/teigland/linux-dlm.git dlm-7.5

This set contains four bug fixes. All but the first are very
unlikely to occur in practice.
- memory leak in configfs code (small but regularly occurring)
- panic from combination of cancel, lookup and recovery
- null pointer deref from racing userspace unlock request
- memory corruption from malformed messages sent by a remote node

Thanks,
Dave


Alexander Aring (1):
      dlm: fix memory leak on active leaving member

Ameer Hamza (1):
      dlm: don't set RSB_MASTER_UNCERTAIN on rsb with no master

Jérémy Jean (1):
      dlm: reject wrapped messages with oversized inner lengths

Yogesh Gaur (1):
      dlm: don't publish a lkb in ls_lkbxa before it has an rsb


 fs/dlm/config.c   |  9 +++++
 fs/dlm/lock.c     | 98 ++++++++++++++++++++++++++++++++++++++-----------------
 fs/dlm/midcomms.c |  8 +++++
 3 files changed, 85 insertions(+), 30 deletions(-)
