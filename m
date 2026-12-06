Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796558414;
	b=hVvAhHlR9vVdTRlaDkCUxL6ghrzA6hIWkxpKoT9KngGQwo/iKpB+Q0T0kP1i+zBMoGaA
	 sjqa214umyrMcV52XHFGAnR1w2qWS08efwYO3f1p+YyNcVwfVLGRRFFJQRJlJI/YRyu7I
	 Ip1Gc4SxZZh5Sr/bseOCaYfhYlz89+E+MgwImAskzWFZ29NP9cgwENBZgvsA4XYzZyBmx
	 BdUhSZgLENAfQR/GpikNgpltqQ2eeC4+xvKsv/GqRml8hklNIcU7w/RnpXKugavamFZ4o
	 BaP66xJNusgvI55sQqNMSeGMpJnJ1OXEw5ObSgoyB8HY8eWSDESf7I0C1moWyTfNifg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
	b=MSXEDBlR9dcjac1lK/3k7L7KRKBeAwr3ePzf/Ru5uOS1TMw4mM0wm2Th69qaFhwQpTMP
	 qk3HnnPKTXOlgd1vtWplgjd6DwfSJl4SUMvVC7Bdv++g34mwXdlJSKPsRdUTi87NI0f0P
	 5a+ODayJzauWMgT14+ut/65nD0qrA06X7AzHslLlT5ZtXSIlgJuPu+CfGFIO49i/zPtJi
	 jJ8aZIz1jBm2TvjHOyNHb6Q0ozjtlfv7DqlW8GmBu0XqbxDNaGwDfaHVdsTPBz6UQTYyu
	 l12FIVT60WLFp5PxX8FcbLRNSMyKLXHhQJF5PF6b/rWSSYaycFe9N1iYTdTqBu5xWXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U10+AMHm;
	arc=fail smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D7C606A31F
	for <gfs2@lists.linux.dev>; Sun,  6 Dec 2026 12:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U10+AMHm
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5273da69b9so257665166b.0
        for <gfs2@lists.linux.dev>; Sun, 06 Dec 2026 04:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558412; cv=none;
        d=google.com; s=arc-20260327;
        b=QFH0fi8JM/nN+JsKdG62yWeEdrIB3J7qJCNybhK7HSZAB9yWQEdqbHOMVIT0eZJrDR
         3qkt3fyjk9hTQ0krpHsbQaf1EzlVXgNy9TGFkX4UP8C/6KEH0qs1FASQTHydydPduxfr
         qI9+iv8ADBmUnWRWGWMhafIUbEm37DlL4PCt18Ke8RZtQgKDslJ5HyhUdKo9MfoqXdOE
         T35fTJL+S2wGndlzn0C48WscGCC+sgjGSb/rRRXiDRivKZkxsNUkFqL2OOOECEOLb0TV
         nbCI9eKHeqSNUgW0xYQzY7H6RwsTX1gfAlsfCHOVyJaWqSpfbXwqLniCHBYH6fAN8nBk
         4b2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        fh=fNHjdmzPbogj337KZ6mRsoxOqwqlJ7ic9dFN3tBTihU=;
        b=LvrzPdZfkDsGA7ieD6m9ZKkPFtn3xB3n+CFc47ulUF+ZShf0GSm68Un1FNco2bD1GN
         aklKhnwcPViq7ibq721OpnOM81zmIx/nUAcGek0WGO9nuRc0xvJQyly5TqG+MRTo+9g9
         IRwijcDfQSYI8thAqgcsuwERyHVUHXSM8p898YOiibz8EpwCzWMDoZSBj5bpMt0N5jiQ
         pkORLyUazFwzLLXsEqoCRzh4aavThJQvenVJTkIvxeCI1Q0qRJlQuKoe5CHhRdaqs9aP
         QFPnbfPGi0j3kZB851ych06r81RhF5SrGdJHyUGkKauivVXAfiv5R7KrBa1EGIjF3huS
         UhNQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558412; x=1797163212; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        b=U10+AMHmZgRkX4EpcNo4U89MyktI9BZ4S3fHIdPtFNKVP2UXdTXf+xeEoJIjcr19Mc
         5sQML7YndvF7RuBh1xRszhwhggsXC6yh2DzFY11eBXbGw0EwJ5opNXiGp1ocQU2GUN1B
         fkPJpBxOXiMVlpnOovewX+UuOdalqNaiQoqZMk8n5hFSR7g65eGuIzWvHp7jZoH9g/uc
         AQPHOPb3kR4Vjcwp0IJbSut+nak1TCXGpwYIQGWW4p1eKSzQVviffdnr3k1VXzMNIrhH
         tBWaq1MwzOkPEZ7DlosveMRwyJCa8CY2PAmTBcWp7iunKQ5qnAgV8UQMDKV5jmSxpXBI
         Rp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558412; x=1797163212;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97yQDrkIGVLsXHbiyt/Z65tAkjUHgApEJfhataI9wp0=;
        b=r+8EUH5jcOp5ee5ex0t7AYkzmnbz2l6Li96KUj5UUYZrH4dEEayMA9W4hBwq2qAkZH
         s2Jx4gXEbACusffTj3+CvHsp1vQ20v0N0ddg/W12N+TI56JbpwmI5DkoR3PFyc2zylVg
         Ov7ltraIIxse1hXq840lZ9Oz4TdY4GYORwasnptFLeYkoU3QksSU3y/T34udoHRPvzcA
         u+XwBesNcViVSWirQjGfFzoyBrVLNGawHaSINShlEiqqRpyLLPo2N65RJf9movjaWLOy
         3c8tPfLDwbDPS1dHdRUg9w3adiHAWStTb6mWIK85Iv7v++xJjfSAy9sYORcWkti5GufL
         FJQg==
X-Forwarded-Encrypted: i=1; AL+hErEGyyRqTV872eZNsleG/qz+y5pvBfhQgl2z1ax9KIM0NfsJdtwxvCSy43FWnyxgbcJXRzEu@lists.linux.dev
X-Gm-Message-State: APuU4Z9YgMhG2t+uZalVE4Y1ohq9AhJQLU8Iufa/AeMBUOPfEoLO6h7b
	1la7lNi4Qg8DOGp+lf7QI2DpiUrAZbAGShSqjWu/SsGEyzdyvfql8OMmTTRVSEZySSGMxbsRJU+
	weStHnSGFtDhsohCIu8c2uhEaJ7KpiFU=
X-Gm-Gg: AZFdTZclS9gkUZdCvy7wcxRJ+okykLrET69IZs87Y5GE9XNAX3QWqq6i9RDevGiEmbj
	4DfDmy7Ex9y3A8IKbRUMoYSkuhF7gXOD55QwuxoEdHSbQV8ntDhjn9WNj4AbC3RpjcnpzTtL102
	24IIiYN0CLukylG4VFq0Z49dMwuPB66fRLAUPggzrbzI9TF/rQ+8VBWOBrBtnhT6CxI1pZCz5H+
	rstTkFON7f+BgxsuvJ4qaeKMTSfkwATVWOiH51BvcFlaLz8BMOvHiOiiTprPSMxZFp4hhL07mf6
	kduOY93UCKPDliblzhP4aqZ8sbBhk0oXS7yiK3XrT59XA10aK76Su7EBMVtsZ5laUeh7eu55HIg
	d6JsG4+ttCVGJPOW3XXENzzyFxZ5wAg/wtKQfgA==
X-Received: by 2002:a17:907:ea8:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c526220717amr522493366b.19.1796558412251; Sun, 06 Dec 2026
 04:00:12 -0800 (PST)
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
Date: Sun, 6 Dec 2026 19:59:34 +0800
X-Gm-Features: Aa3M54qb9ltrU-RPfIeBdEkErJb6wMv6esjPsJcBIakn4Zfz6UjMdOg3RZB8GTI
Message-ID: <CANypQFYTi2tsHRJX2i=KMvSXy29ow5v9xj90cB3a5B-Jd5bygg@mail.gmail.com>
Subject: [Linux Kernel Bug] KASAN: slab-use-after-free Read in gfs2_release_folio
To: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a slab-use-after-free issue in the GFS2
subsystem, reproducible on the latest version of Linux (v7.4-rc5,
commit fe6ff8d5d675) and linux-gfs2 for-next branch (commit
02b63d3f6c2d).

It is triggered by mounting a crafted GFS2 image whose journal index
contains a valid journal followed by a corrupt journal (requiring
CAP_SYS_ADMIN to mount), causing mount to fail, and then triggering
memory reclaim.  Below is the kernel report:

gfs2: fsid=syz:syz.0: can't read journal index: -5
==================================================================
BUG: KASAN: slab-use-after-free in __raw_spin_lock
include/linux/spinlock_api_smp.h:190 [inline]
BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2e/0x40
kernel/locking/spinlock.c:173
Read of size 1 at addr ffff888011dc8c60 by task repro.out/9418

CPU: 0 UID: 0 PID: 9418 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x10e/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x153/0x7e0 mm/kasan/report.c:482
 kasan_report+0x147/0x180 mm/kasan/report.c:595
 __kasan_check_byte+0x2a/0x40 mm/kasan/common.c:588
 kasan_check_byte include/linux/kasan.h:406 [inline]
 lock_acquire+0x7d/0x350 kernel/locking/lockdep.c:5916
 __raw_spin_lock include/linux/spinlock_api_smp.h:190 [inline]
 _raw_spin_lock+0x2e/0x40 kernel/locking/spinlock.c:173
 spin_lock include/linux/spinlock.h:347 [inline]
 gfs2_release_folio+0x10c/0x570 fs/gfs2/aops.c:671
 shrink_folio_list+0x21a4/0x4bb0 mm/vmscan.c:1570
 shrink_inactive_list mm/vmscan.c:2148 [inline]
 shrink_list mm/vmscan.c:2344 [inline]
 shrink_lruvec mm/vmscan.c:6243 [inline]
 shrink_node_memcgs mm/vmscan.c:6445 [inline]
 shrink_node+0x1da4/0x60a0 mm/vmscan.c:6489
 __node_reclaim+0x2e2/0x9f0 mm/vmscan.c:8019
 user_proactive_reclaim+0x66f/0x870 mm/vmscan.c:8209
 reclaim_store+0x69/0xb0 mm/vmscan.c:8275
 kernfs_fop_write_iter+0x3af/0x540 fs/kernfs/file.c:345
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x5d2/0xb40 fs/read_write.c:667
 ksys_write+0x149/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Allocated by task 9418:
 init_sbd fs/gfs2/ops_fstype.c:79 [inline]
 gfs2_fill_super+0x131/0x2790 fs/gfs2/ops_fstype.c:1121
 get_tree_bdev_flags+0x411/0x4d0 fs/super.c:1821
 gfs2_get_tree+0x51/0x1e0 fs/gfs2/ops_fstype.c:1331

Freed by task 9418:
 kfree+0x1c9/0x660 mm/slub.c:6930
 free_sbd fs/gfs2/ops_fstype.c:72 [inline]
 gfs2_fill_super+0x1579/0x2790 fs/gfs2/ops_fstype.c:1315
 get_tree_bdev_flags+0x411/0x4d0 fs/super.c:1821
 gfs2_get_tree+0x51/0x1e0 fs/gfs2/ops_fstype.c:1331

The buggy address belongs to the object at ffff888011dc8000
 which belongs to the cache kmalloc-8k of size 8192
The buggy address is located 3168 bytes inside of
 freed 8192-byte region [ffff888011dc8000, ffff888011dca000)
==================================================================

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The slab-use-after-free occurs in gfs2_release_folio() when memory
reclaim evicts a cached GFS2 metadata folio whose owning superblock
structure (struct gfs2_sbd) was already freed during a failed mount.
gfs2_release_folio() retrieves that freed superblock pointer from the
folio's glock address space and attempts to lock its log spinlock.

GFS2 caches inode metadata blocks in a per-glock address space that
stores a raw, uncounted pointer back to the filesystem's gfs2_sbd
structure.  Because that pointer carries no reference count, every
glock address space and its cached folios must be torn down before
free_sbd() frees the superblock structure.

During mount, init_journal() calls gfs2_jindex_hold() to scan the
journal index and load each journal inode onto the journal list.  If an
earlier journal succeeds and caches a metadata folio while a later one
fails on a corrupt block, gfs2_jindex_hold() returns an error with the
earlier journal still queued.

init_journal() then jumps to the fail label instead of fail_jindex,
bypassing gfs2_jindex_free().  As a result, the mount error path in
gfs2_fill_super() frees gfs2_sbd while the leaked journal inode, its
glock address space, and its cached metadata folio remain on the page
reclaim LRU.

When memory reclaim later evicts that leaked folio, gfs2_release_folio()
dereferences the dangling superblock pointer to acquire the log
spinlock, causing a slab-use-after-free read and potential memory
corruption.

To fix this issue, we can jump to fail_jindex on gfs2_jindex_hold()
error in init_journal() and remove the unused fail label, so
gfs2_jindex_free() releases any already-loaded journal descriptors and
their glock address spaces before free_sbd() runs:

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..cb1b8ab65bb8 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -713,7 +713,7 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
  error = gfs2_jindex_hold(sdp, &ji_gh);
  if (error) {
  fs_err(sdp, "can't read journal index: %d\n", error);
- goto fail;
+ goto fail_jindex;
  }

  error = -EUSERS;
@@ -826,7 +826,6 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
  gfs2_jindex_free(sdp);
  if (gfs2_holder_initialized(&ji_gh))
  gfs2_glock_dq_uninit(&ji_gh);
-fail:
  iput(sdp->sd_jindex);
  return error;
 }

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1byykXG3V0npbHD9K5g8SriVDDF0N0rQ1?usp=sharing

Best regards,
Jiaming Zhang
