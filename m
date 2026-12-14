Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252813;
	b=jm/0tSCM7AljAaUiAW7yx4aVB2Up+OWvplBtBsfVXqL+TKKVsQGyTDIcyIaVr9Zirjtm
	 ERLEtTD9NPc4XoJNhuuTACp5pIWA4T7SWniDpCBdiLNMnRN4/eXR2I07k4unupppUym2O
	 7kOZNwTkstXvJPo/TS0OuB/rywP0EE7XOKRCAT3LqFP2gjsU+W9Lu5l4lBDJkA6tqipuD
	 pkYh6T48TkNnam8+m8QRe2+dOkU16yom9lhhBAZa9I9k34rMIcBXrkEOR2Aso25YY0F4r
	 8A9HtmfFcp6EXJ12vlkpVxV3xSToZ0TEPtKPnWCg/kf598ypmzaZ8eXSzasZTNjfCKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
	b=elVExwOsG6obpy6oALIgsXjegK+FT/0G4tjf80xoF+jk7uoixU3byCGx6u+sUk5W2QSN
	 CwR3sn33DyjCIXHSspJZu38TFs5+AL9WyVVjeDw0KPG7J+exrOFrPA4fBn7QzCLqy+o2o
	 n27ThrTJcACm/sFB14e75Wv8Z2P8Sw9mG7Mt8FOIXg6TCgJji1ndalQqv4HOCPsKctflX
	 j1diiG1/CyB02DELpFscdGd5uJ00Q5KFfFhzGFY2oUEn/T/IRWlWPfVGLoatpO2DQrnom
	 T6PbbSYrZhbXY2Ch24xL1hwDZuoaTQT1Z13/RHKfxU1fckfzAmWDb+p/8wlS1Ng/r/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=c51AiePA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F13606A32C
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 12:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F13606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=c51AiePA
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86448194350so1844716a34.0
        for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 04:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252811; cv=none;
        d=google.com; s=arc-20260327;
        b=cuOq+nG6guZTuOZqHatekLzMyIs5SRiuplMIiX8qbbwZ36bNVWVAeFF68AXkj34tFF
         ZebBOkv1My4ehPRaT269dZDm18H4zb9sIOQyy5A2EVTkYkjeX0dGRN51LwmDq0nRH/ii
         Qt24yLMZRMi8N7kc9PPGpd6cLe3yKxPKUsm+R8O/osXqqMPkshoNqEi542Sp3DcpRCqu
         95V4LQTkZyca3RA6MHTRLiSFkSqHTMxlvkc0Yrdeq5t+EaEuyPAgOvEk6oJ/zeGRUALU
         BLP/zbCRAXm+bnvomO+ve0NOThk+NKGQYJ6/5VzFFTc0e/g7ln0WEfC1F2Q7QPTy1xFX
         Rt9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        fh=/POe1tgpyvpMwlSLnpXorcMpCwlAWaOHHONhRpqy4ws=;
        b=rZHUvG0S6J9ImENoPknivUXdIQC7b6N2OHVdUAGyllohcLggsAq/v6u8W6D/LNqm44
         TwgEzpu6VhTTMFJLM4y6hYvLopct9if8Pt9kNDb/sCbRVknWP95AsMTeE4sSP19v8mCX
         a6UWey6YoHY1sTt8uV9iBFRQJ7JWKg/fzLiYbrSOD3+uOTg1YR3k8cvFIeYKZ9iu/aD0
         USJlOnw1J7fa5VRtYmz9JqzvWpGlII8QV+gNUmzXqCWK1JUcHdTnEddDwjf8uKOJrDAG
         BcjropR3sgcwPI6qGwU7B//JULY0vKAjm3rh1BwEeq70Lry3slO58tgmc4QHmUQ2OByi
         k5HA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1797252811; x=1797857611; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=c51AiePA0wCmfbOWc7MNAGm9uk00Qih+c5/GfnWt7HbI6eOLu0K0gv9t2ieBVCSMA0
         PoYBqH7JluZADohXE8ja8/F91WR61VydsiIS3/lxoshz6vl4qnmD8pMk7TCp1njnI5cg
         1F3mUoPOp2Yz8mu5Oq9Gbis5DkLbuXY4gY8lHBiPcvjkKjtpYAfpeNni4ghPZ84QtVqe
         AeQMvCMHscWw/0cmZVn/MjwGKmlPk1FHu6XCBLrsO3RSbeMSGLgtq197NbmYYwN6299f
         Pq/QVeMWsR9+nVNgUvnBsi1nohJrutIe/ye2tCN50+z8wmynWjdiL4DXJoY1HXAT9lh+
         83MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252811; x=1797857611;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=Fd+bTYIBIXaXEKA7F51xKy7bN6B/x3X6/zZCx5rfNJZOoCSIFDy1oXG7eV643Liggt
         wnNZQzniEpXGr46RdxjoQPR4yF+nLH2HYeaI63a6WiRJbZqMSOfTVgLCnGX2MSDk3atd
         Zug9+LWguNVZVgJUJvcR0fINO0t7SkIfrN3uMFN4K4bMrWAuFzBwkHdYsj9RP77lPkXD
         71WKFjF7Cp2T4Q2V3ILgPzdSD67HKb0HIFeTol1oZZUhHLVpQW5Wkk0XtlsAZXiT6fH8
         yHuM5RjZfLO+sLbillWVYINVe5pdn5Jy1F1EI7hgGuLecIEUuTcu+9QTt6bp+sh0XR3v
         ZvCA==
X-Forwarded-Encrypted: i=1; AL+hErGZjrmj6Qx81itLSLqBvc39tY0jOWo9yj3wmJgub6GGU0+fvoQML2Vv7W6qpE6N7pyCKIwm@lists.linux.dev
X-Gm-Message-State: APuU4Z9rbSZNLyhZVwMQgPdK23v2MZ8dJ5E7pA5lan6xNB12lt6Wew8/
	3lAkDo/yF/ugHmf7HJMyVsWl7t0Rcvp5wLMPmT2AffhbBrfyf7LMVd2bLxayS34zlBxkdUGJ+OR
	psyR6XzH7+tBchp5myfZY/BbCXk72OekdFKQHDrh9Iw==
X-Gm-Gg: AZFdTZc50CDY0EWJAMV3NSa2OgfiCiG30vfkxfKPMXLV330bznTbNs+kSpzx/SalOX6
	OcI+DUCfkGGT1X9ZDcdvq4EbWdgQ5iVdVdJpivrug5FYfyHr+ViYw1qgybSQLDhWJUV93WsWu4u
	H7Cgw1IDHltPg/bv4QreCSGahe/ADDT5D4meBY3/zCw+pBFjM+7Ual+B/eSjDJ1OhpSk3OX8FQD
	VmqLQPZgIbTbNohG2a4QE2Dm7fvMyXKTA20L3fFc38vx4J6tDjJqb+j+rvRCdB2WugLWZjqJQUE
	86KWsYzQKzQu5iydKrnphRDCrRnMXRIHi5LCwjeTngnWVslpD1GU3uIiJ3eGrP0PA/KvN9OuaPa
	XlpY+bfuTXmxrGPC7ZKuUit1+qLdNVQD8imCm+8uqhqcwUzvionYyT6QMy1L8yOZpBrmgbccZRp
	1i1C5KXnh0T9ugfQ8=
X-Received: by 2002:a05:6830:4422:b0:862:cae6:db61 with SMTP id
 46e09a7af769-86474fd0ba4mr7139891a34.20.1797252811086; Mon, 14 Dec 2026
 04:53:31 -0800 (PST)
Received: from 28045428014 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:53:29 -0600
From: Daniel Norberg <dano@modal.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:53:29 -0600
X-Gm-Features: Aa3M54oNTvSn79MQs9oT-SV5jqt9WqJYHkYZelWOPcvw1gmMplNNbuYrF_4SHGU
Message-ID: <CAEh-714PKm5K4SRxn2eV=bNY2++-8-A4kTrKMz2+AHefDHadiA@mail.gmail.com>
Subject: [RFC PATCH] splice: avoid blocking filesystem freeze on an empty pipe
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A pipe-to-file splice can sleep in pipe_wait_readable() with a
superblock write reference. FIFREEZE waits for that reference. If
the pipe producer needs to write to the same filesystem, neither
can make progress.

For regular files using iter_file_splice_write() directly, let the
iterator drop the reference before waiting for input. Do this for
both do_splice() and backing_file_splice_write() since OverlayFS and
FUSE passthrough take a separate reference on the backing file.

Probe the pipe with SPLICE_F_NONBLOCK. Only retry an empty-pipe
-EAGAIN on a blocking splice. Return EOF or an error without waiting
for thaw. If data arrives, release the pipe mutex before reacquiring
write access and recheck the pipe in case another reader drained it.

Keep the locking contract of the exported iterator unchanged.

OpenAI Codex analyzed the hang, wrote the patch and changelog, and
wrote and ran the tests.

Fixes: 14da9200140f ("fs: Protect write paths by sb_start_write - sb_end_write")
Signed-off-by: Daniel Norberg <dano@modal.com>
---
Could GFS2 and NTFS3 use iter_file_splice_write() directly? GFS2
would keep only the per-write allocation hint. NTFS3 would defer
its restriction check until ->write_iter(). How should remaining
wrappers recognize callers such as copy_file_range() that already
hold freeze protection?

Checking the pipe in do_splice() races with other readers. Retrying
every -EAGAIN could spin. FUSE returned -EAGAIN from a write with
data still in the pipe.

On v7.4-rc6 with CONFIG_PROVE_LOCKING, FIFREEZE ran while splice
waited on an empty pipe. Stalls fell from 10/10 to 0/10 per path on
ext2, ext4, XFS, Btrfs, F2FS, OverlayFS over ext4/XFS/Btrfs and FUSE
passthrough to ext4. Closing the last writer let the pending splice
return EOF before thaw. New calls on frozen ext4 still waited.

On both kernels, GFS2 (lock_nolock) stalled FIFREEZE 10/10 times.
NTFS3 and fuseblk reject FIFREEZE but stalled device-mapper suspend
10/10 times each, including fuseblk with passthrough enabled.
No lockdep warnings. A reproducer is available privately.

 fs/backing-file.c |  7 ++--
 fs/internal.h     |  2 ++
 fs/splice.c       | 86 ++++++++++++++++++++++++++++++++++++-----------
 3 files changed, 70 insertions(+), 25 deletions(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27f0..3a720408b 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -356,11 +356,8 @@ ssize_t backing_file_splice_write(struct
pipe_inode_info *pipe,
 	if (ret)
 		return ret;

-	scoped_with_creds(ctx->cred) {
-		file_start_write(out);
-		ret = out->f_op->splice_write(pipe, out, &iocb->ki_pos, len, flags);
-		file_end_write(out);
-	}
+	scoped_with_creds(ctx->cred)
+		ret = splice_pipe_to_file(pipe, out, &iocb->ki_pos, len, flags);

 	if (ctx->end_write)
 		ctx->end_write(iocb, ret);
diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40..f58b6c191 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -269,6 +269,8 @@ ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
 			    size_t len, unsigned int flags);
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags);

 /*
  * fs/xattr.c:
diff --git a/fs/splice.c b/fs/splice.c
index 5397ded64..df9d800c8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -568,23 +568,10 @@ ssize_t splice_from_pipe(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

-/**
- * iter_file_splice_write - splice data from a pipe to a file
- * @pipe:	pipe info
- * @out:	file to write to
- * @ppos:	position in @out
- * @len:	number of bytes to splice
- * @flags:	splice modifier flags
- *
- * Description:
- *    Will either move or copy pages (determined by @flags options) from
- *    the given pipe inode to the given file.
- *    This one is ->write_iter-based.
- *
- */
-ssize_t
-iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
-			  loff_t *ppos, size_t len, unsigned int flags)
+static ssize_t do_iter_file_splice_write(struct pipe_inode_info *pipe,
+					 struct file *out, loff_t *ppos,
+					 size_t len, unsigned int flags,
+					 bool manage_freeze)
 {
 	struct splice_desc sd = {
 		.total_len = len,
@@ -603,6 +590,11 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	if (unlikely(!array))
 		return -ENOMEM;

+retry:
+	if (manage_freeze) {
+		sd.flags |= SPLICE_F_NONBLOCK;
+		file_start_write(out);
+	}
 	pipe_lock(pipe);

 	splice_from_pipe_begin(&sd);
@@ -614,6 +606,23 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 		int n;

 		ret = splice_from_pipe_next(pipe, &sd);
+		if (ret == -EAGAIN && manage_freeze &&
+		    !(flags & SPLICE_F_NONBLOCK)) {
+			/*
+			 * The producer may need to write to this filesystem.
+			 * Wait without freeze protection and return EOF or an
+			 * error directly.  If data arrived, take the locks in
+			 * order and recheck in case another reader drained it.
+			 */
+			file_end_write(out);
+			sd.flags = flags;
+			ret = splice_from_pipe_next(pipe, &sd);
+			pipe_unlock(pipe);
+			if (ret > 0)
+				goto retry;
+			kfree(array);
+			return ret;
+		}
 		if (ret <= 0)
 			break;

@@ -696,6 +705,8 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	splice_from_pipe_end(pipe, &sd);

 	pipe_unlock(pipe);
+	if (manage_freeze)
+		file_end_write(out);

 	if (sd.num_spliced)
 		ret = sd.num_spliced;
@@ -703,6 +714,26 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

+/**
+ * iter_file_splice_write - splice data from a pipe to a file
+ * @pipe:	pipe info
+ * @out:	file to write to
+ * @ppos:	position in @out
+ * @len:	number of bytes to splice
+ * @flags:	splice modifier flags
+ *
+ * Description:
+ *    Will either move or copy pages (determined by @flags options) from
+ *    the given pipe inode to the given file.
+ *    This one is ->write_iter-based.
+ *
+ */
+ssize_t
+iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
+		       loff_t *ppos, size_t len, unsigned int flags)
+{
+	return do_iter_file_splice_write(pipe, out, ppos, len, flags, false);
+}
 EXPORT_SYMBOL(iter_file_splice_write);

 #ifdef CONFIG_NET
@@ -863,6 +894,23 @@ static ssize_t do_splice_from(struct
pipe_inode_info *pipe, struct file *out,
 	return out->f_op->splice_write(pipe, out, ppos, len, flags);
 }

+/* The caller does not hold a write reference on this file. */
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags)
+{
+	ssize_t ret;
+
+	if (out->f_op->splice_write == iter_file_splice_write &&
+	    S_ISREG(file_inode(out)->i_mode))
+		return do_iter_file_splice_write(pipe, out, ppos, len, flags,
+						 true);
+
+	file_start_write(out);
+	ret = do_splice_from(pipe, out, ppos, len, flags);
+	file_end_write(out);
+	return ret;
+}
+
 /*
  * Indicate to the caller that there was a premature EOF when reading from the
  * source and the caller didn't indicate they would be sending more data after
@@ -1300,9 +1348,7 @@ ssize_t do_splice(struct file *in, loff_t
*off_in, struct file *out,
 		if (in->f_flags & O_NONBLOCK)
 			flags |= SPLICE_F_NONBLOCK;

-		file_start_write(out);
-		ret = do_splice_from(ipipe, out, &offset, len, flags);
-		file_end_write(out);
+		ret = splice_pipe_to_file(ipipe, out, &offset, len, flags);

 		if (off_out)
 			*off_out = offset;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
