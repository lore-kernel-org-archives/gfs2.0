Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829500;
	b=u1iCL9eJDhgMBWzrH+C8Vu8JG3CZRq3kZQYiD9vQ2XSBadzYWhqiQ3ms7qHheY32WT1Z
	 VrDfJRoJydO4gCLQCoSxLVedJePiBsaiJ/ycyGbfSP0uB72h/8OMUo5g1Ka3tPWip4m9l
	 JN1sdC4YRYBiiOcG1UUOTRuBQfHuOQwbB8o12rcawcLtid9cecfJ/UbO5+XUKzy/OpcUQ
	 1sarkID8DY9vLfDypkOKAQqAZfSH4e7z1OUzy68MumD9jJCfKZr35/jvRzhxIHXDGxMac
	 3BAiKJNYIYIxinNEYtYNboB0Sh2QjnKC0MOzpEgf/H0l6Q+5dSpXTZKr5xywO1n4Acg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829500;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YxlK/J0IJ1sMIM9p4j4d7O0jb/tTpHH1dyfvcB5Ivo4=;
	b=QX27VzcTFzNmRSMFniljYukJFiFVVfpSK+7UiDhXCID0EWfYSZcpZcZQBMgKzeG/F2Zf
	 ooaMdmuwROVtetoTE15ivmfnK+GZC7UHim+Xcu1w3sgMtXgxLJk8sWvNgkjsUe3VX/QdG
	 pvdRTN7dZGrj1IklxerorBjKme/FOWJBXGIq7dUrBPGpXCKJ1M/8C/NNBfdsghR1ePEb6
	 CKkDcDWKMrIOt0HK9i83+GlbWxdw11vhlavOjE2ZgmM7FsvcFLuJav7PX3EOgSLZEK8vt
	 ml3VfUYFTgjeV4HsIlbzgDWDiuiPG1Tk+PQzNAZfdqSLhmmvc7QO/qEL/ArwMuMcJvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DFC606A33B
	for <gfs2@lists.linux.dev>; Mon, 21 Dec 2026 05:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DFC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S13;
	Mon, 21 Dec 2026 13:04:57 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev
Subject: [PATCH] gfs2: add smp_mb__after_atomic() before checking
 sd_log_blks_needed in gfs2_log_release()
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S13
X-Coremail-Antispam: 1UD129KBjvJXoWxJr18ZryxGw1DKw1xWw17KFg_yoW8XF4kpr
	s7Kr15GF1DWr4UXa9xKr1Fqw1kKF95CFyfXr48Wa13XFZFqasIva17uwsrJFn3ArsrZr1U
	Za4UCasrJryUAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

Insert `smp_mb__after_atomic()` after `atomic_add(blks, &sdp->sd_log_blks_free)` in `gfs2_log_release()` (`fs/gfs2/log.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/gfs2/log.c:473`

```c
{
	atomic_add(blks, &sdp->sd_log_blks_free);
	trace_gfs2_log_blocks(sdp, blks);
	gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
			atomic_read(&sdp->sd_log_blks_free) <=
			sdp->sd_jdesc->jd_blocks);
	if (atomic_read(&sdp->sd_log_blks_needed))
		wake_up(&sdp->sd_log_waitq);
}

/**
 * __gfs2_log_try_reserve - Try to make a log reservation
 * @sdp: The GFS2 superblock
```

Analysis:
Dekker missed-wakeup defect in `fs/gfs2/log.c:468-474` (`gfs2_log_release`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
--- a/fs/gfs2/log.c
+++ b/fs/gfs2/log.c
@@ -466,6 +466,7 @@
 void gfs2_log_release(struct gfs2_sbd *sdp, unsigned int blks)
 {
 	atomic_add(blks, &sdp->sd_log_blks_free);
+	smp_mb__after_atomic();
 	trace_gfs2_log_blocks(sdp, blks);
 	gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
 			atomic_read(&sdp->sd_log_blks_free) <=

