Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558955;
	b=XpqO9cfnnIVe0X5URGt5eWaljP0vBRrwaJZfSZ6cG4QK675994aYXQ1/j0gqDYR502K1
	 q0JP6C2Yev2vgzYXXuUsVNYGC/wA+DAIQH7tv/0j4EjmrHP2dNFzM7BjhDMjsUIArfu1V
	 9Sr1yXo+A+sJeQjcuYtxGWMrxJckXBgopNRQFn3vYI8wcHyqnpBVYb9zwMAuRcPtcXcQn
	 ah169tlp8GZt6+t1qfUN5gC0//udsOa+GG2wqyzuyAPLo40ZlyagqW5RZmBrdXTpsYWlD
	 92wZjiBr+39KjsA4NRQCZD/2mN99MQjeVFniaxUoJJyRDyl4JSkrNksIM2kBnwGfEOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uUg1iVIJOj+UCASV2fPruh/TCKc59tuI3Zhfm3M4YBU=;
	b=ClfxmknAz0ceHxeNWmw4iayWtCcon7w9+Bkruyfr5WsekpBGqfgIM6pByqSY2kkQS8ds
	 vUX5kHs6AbkvF2XoAItDjlN6veq2nl/X93RTJqx4rYeSg7wgtSEhc7QxtvgF+vluSLBri
	 VxvkL9Td7bWWwrX0doA0gECmGeg5CNbxyFMWRS5NLnIXIVG1iyZOZybXh+615Oo77XlEy
	 tm3f59LX25i8lraps7GD0UXVuxEsJxUhaVD+uH7Pm/vmbONkncG4s8dBcBUisQNK7nE7w
	 RAGdMwM4vzFEzFjWJpcrvlpUFNPZw65IRun0tLaQWgLFejEpUYY3sQ6uAibWiER9/Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yICJDFCY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCDD606A321
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCDD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yICJDFCY
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c554563b826so109881966b.1
        for <gfs2@lists.linux.dev>; Sun, 06 Dec 2026 04:09:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558954; cv=none;
        d=google.com; s=arc-20260327;
        b=bYKI8RU5WqyatFEgrajR0oM1xOuFz6iC2RMZQJeMryfNqF42LK1emz434b8/HIWU6b
         t7WHAsOV+xp2S0FzuX2LBvyNSAmjBSKngt787MmqcuB/qea+vuLrXRqlw5XZWG8KkoxF
         CEi2gRqfNbaoyCPbRzRO3Lrmu94q3f/8elAcGunUlOAJCg5nwa6o5Yjt2NUJ9IQg+fdR
         ueS6mIYL6IwM/CQviPTV4UdkUv7fm0xI72WfUT6QJ+p02jOzyveb5L/lTi0SPLF7wKW0
         LwzlIINw344/eqWW8tU3ttl9fW2v+/Vii/KoQYTCiqxY8GVZRol7pm3Ox/GZDsuyAQAz
         Rngw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uUg1iVIJOj+UCASV2fPruh/TCKc59tuI3Zhfm3M4YBU=;
        fh=vNOJEaGiKo2y3NstD4MsxeSRf6+cHmmEG6on8NPTmJE=;
        b=FD2y8HeDmJvmrV9BNvDp4Yutitsh83qfn6R9HWiEJUtCls7LzQEqVpnbTUMDqqj2pq
         EMFt19vG2YzZaTBom9A+yczmqkQ5Wet5R+wP9rcGpFP3VnPwsmAesAnpr9zYkZw09zBY
         CDwsCrBDWvLTqECQEpxbjW6MAAAEtvjGdx1+0Pm6cIAvlYva5pQklDcY5L26FgyR2umF
         vNObVpsjpbNGmCdsBhpbzKq3NGQPXYZKS4bso5C7xUul6Tth8WF2aQv/JJvVPJWXH4eL
         7VHxrqdeH0ycZBTm7t+v4FmXLkqIodmMU7Wg/e4nKSyV7lmyFXN+7lfJtfEKTCMlrrkQ
         nJVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558954; x=1797163754; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUg1iVIJOj+UCASV2fPruh/TCKc59tuI3Zhfm3M4YBU=;
        b=yICJDFCY6PM4Of1QlZUoVW5/ppqmgxRidOfzIO27x1LV8mtYVnmn+IK3FNLCZRaUvH
         1ZhqlC0kCXhLO51CfbxLc7uvib6D1IfPmmHxhm4mk4T7MP12MlUW6rYx/L5nRCwGwP09
         BgLU8wesSgTjnJnZCgGZcEqo3yOTUBrsx+ujuIZOTvrgaWOthhNiD48GCAStpjW9v2AS
         t5d6IJaFWBhekUfIgA9QBjk2Ss2Mod6Vae7Sqtf3VVCWnKE134sf0PLiGQb2QXZHKHAH
         SBy/cjfXQq525MgYgn57JHAPByfuGTUFlLqQN6umLCgZypnvguhJe7t81aal4NEzjO7Y
         H8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558954; x=1797163754;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uUg1iVIJOj+UCASV2fPruh/TCKc59tuI3Zhfm3M4YBU=;
        b=rOkkUo6H9KjTo5Fx8qQlPH1ejEajd++X92PSp29aBJGwM6WTrQRt6hq6lnZ+SZvSOl
         Q56/fBzJCVe6uLua4xxyIQ/4dk5GPzYOtqPtaKvd6OIigabNn/EJ/0OgPxeETBy2DDSE
         0hHeFBduI275SblzLQ9Hw1XfqveG+LkdMS8ileE6BRadxWxMMps7VZYerXFE/MIlRVJT
         tK0LgMZTeZmbQ6mUjNKZ1b4g8TYWsB+sTsvE39QGhSv2c9e5h/Mg4PHScZMbKF5OBEL8
         /f0IjLeyrbVXRKTlnrGSiokWcduP8Yu9WrRBQaWVIweYXKqEXWa+KhE9rus60I9iD1Da
         livg==
X-Forwarded-Encrypted: i=1; AL+hErEs930C67qOFNoSdlWPzkcGwLheqgeyOXLZpXYhvbEKGZPsk7Nqsum25DAjGO6gCZ7CEVSv@lists.linux.dev
X-Gm-Message-State: APuU4Z+gXt16oFyvBl0Myo2mar4UWe2miz2DtyHpc1lM+eY4dTFVY0Gg
	Pl0GBP0qd5CUw3g+i72lRQU5wSotAKLaUQq8OXC7uggMY6C2VPBVeJN0uVaV7za4EHT+E3yl8UG
	Lf8v6qh0Oap0j/qWlbHA4AcJErbQcrWo=
X-Gm-Gg: AZFdTZcO504u1y3ZfNRlHiUOloZlvulcAF8HqL3t7Twm9veVxeeYTiVaWRf/iXSw5FE
	EG0TQAC7euTD6rnn8oZPoyDlR2O56YoqivL8MPZKNsqeV72A6pKSm32mIt46rgE3sp1eyBMlxXW
	+WJ66pBxUcOKJbwzRdJW/fLOFUEcdk4uuneyUaI0uD5+THwzBGqSdH6zjhIwLEpUIBlOvFhbUH4
	zdJDkrGUfrzchCdTvcsetx4+b7oRnWqa+lg2aCvZe+3iTU/g0KFVkLb2aZSbHZUcWfRefnsxqbd
	aejruos3D23xfxRblHwIKVik3wovh7XM/D514rce2OwOJcp7Zes/8hQg7ir+Jscr84yH3tZ3ejT
	DXmDt4rKCL71vkJ7r3lvLm1RTn6maOMLc2m6FDoiaP7FfXzxDgUOPq1mZsisX
X-Received: by 2002:a17:907:3fa1:b0:c54:8ef8:123d with SMTP id
 a640c23a62f3a-c548ef81406mr227795766b.20.1796558953486; Sun, 06 Dec 2026
 04:09:13 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sun, 6 Dec 2026 20:08:36 +0800
X-Gm-Features: Aa3M54rx1bjRq3Xjt5dzHVtVwanV3cM8vLn8Cg_qhjpOpOdjO5nc6RnM9XuzI9s
Message-ID: <CANypQFa2=8_kKc4KpY=tAdaDq+p8TyL-wtEQPEfp2aewCXbTjQ@mail.gmail.com>
Subject: [Linux Kernel Bug] BUG: spinlock bad magic in iomap_clear_range_dirty
To: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a spinlock bad magic bug in the GFS2
subsystem, reproducible on the latest version of Linux (v7.4-rc5,
commit fe6ff8d5d675) and linux-gfs2 for-next branch (commit
02b63d3f6c2d).

It is triggered by mounting a crafted GFS2 image whose hidden quota
system inode lacks the journaled-data flag with quotas enabled
(requiring CAP_SYS_ADMIN to mount) and unmounting while syncing a
pending quota change.  Below is the kernel report:

BUG: spinlock bad magic on CPU#0, repro.out/9450
 lock: 0xffff888012e2ac40, .magic: 00000000, .owner: /0, .owner_cpu: 316845120
CPU: 0 UID: 0 PID: 9450 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x10e/0x190 lib/dump_stack.c:120
 debug_spin_lock_before kernel/locking/spinlock_debug.c:86 [inline]
 do_raw_spin_lock+0x1bd/0x260 kernel/locking/spinlock_debug.c:115
 __raw_spin_lock_irqsave include/linux/spinlock_api_smp.h:156 [inline]
 _raw_spin_lock_irqsave+0x4c/0x60 kernel/locking/spinlock.c:181
 ifs_clear_range_dirty fs/iomap/buffered-io.c:203 [inline]
 iomap_clear_range_dirty+0x260/0x410 fs/iomap/buffered-io.c:214
 iomap_writeback_folio+0x1a3e/0x2210 fs/iomap/buffered-io.c:2071
 iomap_writepages+0x15c/0x2d0 fs/iomap/buffered-io.c:2115
 gfs2_writepages+0x1ba/0x290 fs/gfs2/aops.c:175
 do_writepages+0x32e/0x550 mm/page-writeback.c:2562
 filemap_writeback mm/filemap.c:386 [inline]
 filemap_fdatawrite_range mm/filemap.c:411 [inline]
 filemap_fdatawrite+0x199/0x240 mm/filemap.c:417
 gfs2_ordered_write fs/gfs2/log.c:730 [inline]
 __gfs2_log_flush+0xc32/0x1d70 fs/gfs2/log.c:1135
 gfs2_log_flush+0x34/0x50 fs/gfs2/log.c:1217
 do_sync+0x9cc/0xc10 fs/gfs2/quota.c:1000
 gfs2_quota_sync+0x359/0x460 fs/gfs2/quota.c:1378
 gfs2_sync_fs+0x4c/0xb0 fs/gfs2/super.c:664
 sync_filesystem+0xf1/0x240 fs/sync.c:56
 generic_shutdown_super+0x7a/0x2d0 fs/super.c:702
 kill_block_super+0x44/0xa0 fs/super.c:1852
 deactivate_locked_super+0xbe/0x110 fs/super.c:558
 cleanup_mnt+0x1ff/0x290 fs/namespace.c:1396
 task_work_run+0x1d4/0x260 kernel/task_work.c:233
 exit_task_work include/linux/task_work.h:40 [inline]
 do_exit+0x6d3/0x2260 kernel/exit.c:980
 do_group_exit+0x21c/0x2d0 kernel/exit.c:1123
 __do_sys_exit_group kernel/exit.c:1134 [inline]
 __se_sys_exit_group kernel/exit.c:1132 [inline]
 __x64_sys_exit_group+0x3f/0x40 kernel/exit.c:1132
 x64_sys_call+0x18c6/0x18d0 arch/x86/include/generated/asm/syscalls_64.h:232
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The spinlock bad magic bug triggers in iomap_clear_range_dirty()
because a folio of GFS2's hidden quota file holds a struct buffer_head
in folio->private where the iomap writeback path expects a struct
iomap_folio_state and tries to acquire its embedded spinlock.

Since commit 2164f9b91869 ("gfs2: use iomap for buffered I/O in ordered
and writeback mode"), GFS2 selects address-space operations in
gfs2_set_aops() solely from the on-disk GFS2_DIF_JDATA flag: journaled
files use buffer-head helpers, whereas non-journaled files use iomap
helpers that store iomap_folio_state in folio->private.

At mount time, init_inodes() looks up the hidden quota inode without
instantiating it or verifying that it is a regular journaled-data file.
Meanwhile, gfs2_write_buf_to_page() unconditionally treats the quota
inode as buffer-head-backed and attaches buffer heads to folio->private
via create_empty_buffers().

When a crafted image clears GFS2_DIF_JDATA on the quota inode, GFS2
assigns iomap address-space operations to it.  During quota sync,
unstuffing queues the inode for ordered writeback while quota writes
attach a buffer_head to folio->private, so the subsequent log flush
runs iomap_writepages() and iomap_clear_range_dirty() on that folio.

Reinterpreting the buffer_head as an iomap_folio_state spinlock and
dirty bitmap corrupts buffer_head fields, triggers a spinlock bad magic
report, and can leave the CPU spinning on the invalid lock state.

To fix this issue, we can instantiate the hidden quota inode under a
shared glock in init_inodes(), verify that it is a regular file with
GFS2_DIF_JDATA set, and reject corrupt images at mount time with
-EINVAL:

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..62375d367cce 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -837,6 +837,7 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
 {
  int error = 0;
  struct inode *master = d_inode(sdp->sd_master_dir);
+ struct gfs2_holder q_gh;

  if (undo)
  goto fail_qinode;
@@ -862,6 +863,20 @@ static int init_inodes(struct gfs2_sbd *sdp, int undo)
  fs_err(sdp, "can't get quota file inode: %d\n", error);
  goto fail_rindex;
  }
+ error = gfs2_glock_nq_init(gfs2_inode_glock(sdp->sd_quota_inode),
+   LM_ST_SHARED, 0, &q_gh);
+ if (error) {
+ fs_err(sdp, "can't lock quota file inode: %d\n", error);
+ goto fail_qinode;
+ }
+ if (!S_ISREG(sdp->sd_quota_inode->i_mode) ||
+    !gfs2_is_jdata(GFS2_I(sdp->sd_quota_inode))) {
+ fs_err(sdp, "corrupt quota file inode\n");
+ error = -EINVAL;
+ }
+ gfs2_glock_dq_uninit(&q_gh);
+ if (error)
+ goto fail_qinode;
  /*
  * i_rwsem on quota files is special. Since this inode is hidden system
  * file, we are safe to define locking ourselves.

The kernel console output, kernel config, and C/syz reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1InX5KnthfFHNIFH2s3j03lo1CLqVF7GV?usp=sharing

Best regards,
Jiaming Zhang
