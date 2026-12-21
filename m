Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829499;
	b=4iFAxlaQrAhFxdZAZRuBJ2pzvEsDJHJbTUOv53Cjuef7iBHvvHZK64IADIAqxaGwa7Z3
	 cDzDwrQTUIma3yk10cuaMBXrRQnZHR8PaxEBJsT+9wmR6G+3G+PqfBjdLSBReqWh22Xa0
	 LqP+Jp4I1M7j0Th4SCKlg7IEQrxoU0sCpgQ0pI/fKme1P8qbPWXmzei27LY17iEln1G42
	 OUr9JpcFKeweWer+wzuYLXKBWmrFwC7ajPbdWVoWh2KE6S0ClyaNhzwZ2nwLn4RRjddj5
	 Z3HZHfHyiWa/Swk6FiSSUK90dhEwYcM/Mf1Bp3fz/C0MgbLR0d3JRdDaKyv/5PsLJVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829499;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=lcHe+r5v861UvyPMyf/UGMOUDDNmx5z7d7V/gI02b5M=;
	b=WyorzKfVRgXBeTdemuL27r2VAIT/qWz6wPYP6jBa2l3M59yRghQq63P07h6q/7Ix/lb5
	 kcSpbBGhbqc3clfuVE8JY3QWtgHhi4dkTbWEyGhbtaxiQVddbqvg6YcLCFZAYLX3JtjiZ
	 P+Ivrv9z7vNpZoJ+btNsIM37WKxIeA0dVaFuvCltK8Bq2C6/oU0E9nTl6Y+Ryy8EJYTxr
	 Y3t8YufgnPc6kaQlUO8Dw+aJMyg6CJTXXTuLDes1KzMDU2LHI9VrrB2m/z5maA9Y2ChMB
	 PLqjTFTgyQMI3+X/qzjq533PObp2v0XlPqnPgxct8XMr7HZWU0jcgNXBRRzDR/0nimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458C4606A33B
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 05:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458C4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S12;
	Mon, 21 Dec 2026 13:04:55 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
Subject: [PATCH] gfs2: add smp_mb__after_atomic() before wake_up_bit() in
 gfs2_clear_glop_pending()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946959.3834726.6501716882243598480@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S12
X-Coremail-Antispam: 1UD129KBjvJXoWxJr17JrWxuFW7GF1fuF4xCrg_yoW8Gr45p3
	W8AFyrCFZIq34DW3ykKr10gw1j9FZ5Cw4vy393u3ZxZrZFq34xtw1SkF4DGw1rAFZ7uFWf
	Ww13Cws3Aas8ZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUgvJmDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb__after_atomic()` between `clear_bit_unlock()` and `wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING)` in `gfs2_clear_glop_pending()` (`fs/gfs2/glops.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/gfs2/glops.c:277`

```c
static void gfs2_clear_glop_pending(struct gfs2_inode *ip)
{
	if (!ip)
		return;

	clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
	wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
}

/**
 * gfs2_inode_metasync - sync out the metadata of an inode
 * @gl: the glock protecting the inode
 *
```

Analysis:
`wake_up_bit()` missed-wakeup defect in `fs/gfs2/glops.c:276-277`.

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/gfs2/glops.c b/fs/gfs2/glops.c
--- a/fs/gfs2/glops.c
+++ b/fs/gfs2/glops.c
@@ -274,6 +274,7 @@
 		return;
 
 	clear_bit_unlock(GIF_GLOP_PENDING, &ip->i_flags);
+	smp_mb__after_atomic();
 	wake_up_bit(&ip->i_flags, GIF_GLOP_PENDING);
 }

