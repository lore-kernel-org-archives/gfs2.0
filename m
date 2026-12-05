Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796489054;
	b=TzqC48iMp8dvdKwoJd3YZwzOYFoU1pVxRUoOd1yGnniGEt16/gmF1naeFY2uPJMdT1sp
	 c8WCjryDYBlWFdVZh+drkcsnO6HtFaJbL2tNWVIhWC0DO77JEBkmGN8vrdo5Wo5RNxD7P
	 ZfpIjtVX67oB2X1QdAdVMDpsQIcirihA3B6P5NcD8jYnYS828fnsBddt2byMNsBOj+TtC
	 ZCTzAQHqSReuDqdRj3U3hsAyhlPVbETJo1UPtazVUrRKHZrPUuOBqW+z2ajVdLZK0AQ2g
	 quGaVAmFtC4Ik01g6GY4/VcCreBjUcjxRvUqTaRq04/646A3pRVUeNUreBbGLLX3abQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bLgDUJ9T24ZVzw+GJaqR4hDs0H5e56iOsrCaD1gyxLw=;
	b=IDA9Bl24kvAiIp5ZHpHG52n0aFGm6DcN6yLW4WP6zeavMKol6ZBe7R5T+t5+5k48nkmv
	 laHOoGdkm1DcN2K7inXsLncC3Qs7psP4u6n8ccuzKJGT/49wRJt4WFOrRKpnpfnQyFm7U
	 DX0WoDX0D3RUx0rVi8HhojoxuDjNf3RLwSeVZOm6ZMp9HqOGPc7T7HCQELjlJoIQalTov
	 83TmQQ27aw6s6Cnn303dFX+VHAzdhT+3NbRhbCeacQeCUE9KDHTWlu5FRCqxrQcmKAPjV
	 1AXWzwry4XqRzz4D31UEDaBSk2vz58IU3e61n5j2dsGogUb3D24twFghT00uDNjPuhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OytpVZek;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA32606A322
	for <gfs2@lists.linux.dev>; Sat,  5 Dec 2026 16:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OytpVZek
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be03dcso19655566b.2
        for <gfs2@lists.linux.dev>; Sat, 05 Dec 2026 08:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796489053; cv=none;
        d=google.com; s=arc-20260327;
        b=W+uQG9hYQ76TP5OVGIT3AMLyIAZkyPsQXSg+KJ/N3N0AQ3KxGmZtgWZTSIu8lsiW3t
         uoCzvgDVvJlt0ML0wMfFhQAhbd6R3iNlye0TNVUVKql4Hr2cmqeJF7dvVj6KBT4M59vT
         lduvghYG4ax/oAD/oNWtCbhl9AYJpmu4Geh7GyCMI0tucsYDktX2B/rJwL1fjqGM1hcK
         WzgpjIvb1lw1MZeAhdG5apZaoNtiYRiyNQM6dDy85FK8qaamkIc5g2OY4C36VkX1jEMb
         BLr6XPZ542rWUhk9iAVCGcaASkd0tqIwLKhbzrsBWelgoVg52kTCbMvZw2XZiYjdcIBh
         EOrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bLgDUJ9T24ZVzw+GJaqR4hDs0H5e56iOsrCaD1gyxLw=;
        fh=OhjCAqb+pGCj/F33NQ9Jq69TVWvhgWoP72XbrdHb/bw=;
        b=l9QQ70JQwP/py4cSpLKq8O4g+Da/0+YsPiUlMNtQa2MDsmW9fyKD6utX2HlTyqDGGt
         0AI1MUCAuXuXPdbF3XYPSNpfrVMGIYXAtmrcc4/OVn0LONM500uMP3TqV72LsxSp+ftV
         ByuRQO+uHbr9PEuVPorgVgOK/RmOPXA0qzf1EhzpG9P21imGfrXjmJLsycUtg9FI6U5n
         EOFfmXMmpd1fwj8qofub0yqKX3EK0MgpYD6csuMBRXNDtd+zIwO9Uaw1ZspEUcG4nooM
         dnZZ6yj1o/L6kq1EGxjcKE+t6wcXz3lb/zSmTlGrDOyFKpN7BO5qOKQqwbtlPLI8UG5G
         sMVw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489053; x=1797093853; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLgDUJ9T24ZVzw+GJaqR4hDs0H5e56iOsrCaD1gyxLw=;
        b=OytpVZek1w0Rx1kib749GWnS1CElr6O5Rmir1Tas4+Wz9PeTtyLRI56NJeF/2SQxGe
         9mbgLWQywYd2q+8IBiq8Q5WfnLLsSmWh4IVXX60XBYved1KHwC0jurW50KUcotzLdqsb
         OMdzo3bncRW/dH8gyg1590NuKvqxmTNxF96Vx6Qp8ITyvAdyZW/k+ebmp4/jJttziKwA
         fIsYF78elh/rHwD/DkViKZx0cKKlvKBgxKdtcSsIJNzlvSqmPXt5V+JySg+DM4DZJ/ds
         Vu2GEJ+oovM3AuOtkCitdDYDlnM420MA6738ciJUHx7SoZ3d7bf2Ow4N8uWxqyrVPuQn
         ePQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489053; x=1797093853;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bLgDUJ9T24ZVzw+GJaqR4hDs0H5e56iOsrCaD1gyxLw=;
        b=rZAMctMkrRk8gvem5cPxgC0efVI3+MWDCXsqxA4EnCmSWOAQij36DYzJPdicxNHUj1
         JGpKRdkoI75dz5Zq/krmf3ZfMB1G3+Me282vd5NfM/GjMuvWfo1Uu2XmHUl4rtrrvd8w
         Q/qHpjVCVN+fcLbGcxlCpQksddVM4uMhq5bRql4TxG4K9HbhX0U3h+KeOrdxviL+hsSq
         ue1mqbHv/oYornBgNmrkf7kHQOnR0lXa3NPDjb+wzlOoDR1pejAHu9RXhmxZiHqOr5SB
         LUI5/K1p5zEQ+MW1MI7JIlX/Z5UC+2CUm9C74bzdGf9LnytaBVESzstT0Ou7zgXctO1y
         V/ig==
X-Forwarded-Encrypted: i=1; AL+hErFnEW8fHEZRTbe7TpuGlfYdU8RWvAWfBu06pZWZNrav63q+9hOwgjOdXv2qMADt68EnuhhE@lists.linux.dev
X-Gm-Message-State: APuU4Z/8GEbPpv9C4LBfMx4UzA8gqfj2BYRJd2obbMWrQygJzpgn+jmX
	jqFQuOMvkMELuyjUmYbb+pFO/Jklid9oIpuPpdh8vtG3er5hv7x8n5qp3wwzY1bVmim4hAxwK12
	EioDCTFRHnu8/IpSyIHvAZtWrpLO/zgw=
X-Gm-Gg: AZFdTZctWLFw3JdqyeapSyCFAWp7agaS6h/JQMZ1zPwd20eRQWr1oD52U9jXgZycUa0
	mSm7VbbHOX9tGZNrE3jQaE8adX8oZa9ZPobDKWcGqjcn08CIu2YJCVo9UQO/jK1ok9X9/30N/QO
	ABKB8n/YuWuz4aYcw4XeJKbVLdf5g5cLeH4AH5z9iUqSEh4VI2tJ1ZpNLRyYc50bBluyT7GHwVy
	Yiz3xQQL3oRXsGQAdaNUc4wKuFksGnB+Wzz5wPpIsOqZn3BcWHII8JT6zt2lt5lnN0Ff+Iwa+Dr
	DM69tOGLySP6VWOvrMuVLHG3kHTpyUz/flp7DmTCtarzNpwfuzweGPX099SAPnXZ3EWy2hFvNcB
	VX+ejjVa7ascCp41q1WlqHe7wlgRIbi/8LkouyROtp8ov9N8hezxAsHIOpc4=
X-Received: by 2002:a17:907:d03:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c52624d3410mr384582566b.44.1796489052397; Sat, 05 Dec 2026
 08:44:12 -0800 (PST)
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
Date: Sun, 6 Dec 2026 00:43:35 +0800
X-Gm-Features: Aa3M54qfOKIs1npnBgOp2Igx57Wo1OmhfCKe4JukW_dQJwTPwi-q0UuJ2MNOgdw
Message-ID: <CANypQFYMFA8zM_PE+0omF7neUmXFJ+iHJLxpkAhWgsx_6ObCcg@mail.gmail.com>
Subject: [Linux Kernel Bug] WARNING in gfs2_getbuf
To: Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a warning issue in the GFS2 subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

It is triggered by mounting a GFS2 image with MS_LAZYTIME (requiring
CAP_SYS_ADMIN), updating file access times in memory, discarding the
cached inode metadata before closing the files, and reclaiming memory
when free pages are below the threshold.  Below is the kernel report:

current->flags & PF_MEMALLOC
WARNING: mm/page_alloc.c:4837 at __alloc_pages_slowpath+0x129f/0x12c0
mm/page_alloc.c:4837, CPU#1: repro.out/9434
Modules linked in:
CPU: 1 UID: 0 PID: 9434 Comm: repro.out Not tainted 7.4.0-rc5 #62 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix,
1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__alloc_pages_slowpath+0x129f/0x12c0 mm/page_alloc.c:4837
Call Trace:
 <TASK>
 __alloc_frozen_pages_noprof+0x3f8/0x450 mm/page_alloc.c:5523
 alloc_pages_mpol+0x241/0x4a0 mm/mempolicy.c:2520
 alloc_frozen_pages_noprof mm/mempolicy.c:2591 [inline]
 alloc_pages_noprof+0xb2/0x2b0 mm/mempolicy.c:2611
 folio_alloc_noprof+0x1e/0x30 mm/mempolicy.c:2621
 filemap_alloc_folio_noprof+0x107/0x450 mm/filemap.c:1017
 __filemap_get_folio_mpol+0x3fd/0xf80 mm/filemap.c:2047
 __filemap_get_folio include/linux/pagemap.h:758 [inline]
 gfs2_getbuf+0x181/0x6d0 fs/gfs2/meta_io.c:145
 gfs2_meta_read+0xfc/0x8b0 fs/gfs2/meta_io.c:272
 gfs2_meta_buffer+0x11a/0x2f0 fs/gfs2/meta_io.c:460
 gfs2_meta_inode_buffer fs/gfs2/meta_io.h:69 [inline]
 gfs2_inode_refresh fs/gfs2/glops.c:493 [inline]
 inode_go_instantiate+0xe0/0x12b0 fs/gfs2/glops.c:518
 gfs2_instantiate+0x163/0x220 fs/gfs2/glock.c:410
 gfs2_glock_holder_ready fs/gfs2/glock.c:1221 [inline]
 gfs2_glock_wait+0x1ca/0x2a0 fs/gfs2/glock.c:1241
 gfs2_glock_nq_init fs/gfs2/glock.h:253 [inline]
 gfs2_dirty_inode+0x285/0x550 fs/gfs2/super.c:501
 __mark_inode_dirty+0x3a4/0x13c0 fs/fs-writeback.c:2751
 mark_inode_dirty_sync include/linux/fs.h:2220 [inline]
 sync_lazytime+0x1ac/0x4c0 fs/fs-writeback.c:1782
 iput+0x1f9/0xeb0 fs/inode.c:2067
 dentry_kill+0x22e/0x9b0 fs/dcache.c:857
 shrink_kill fs/dcache.c:1317 [inline]
 shrink_dentry_list+0x209/0x310 fs/dcache.c:1334
 prune_dcache_sb+0x10e/0x180 fs/dcache.c:1416
 super_cache_scan+0x36f/0x4b0 fs/super.c:225
 do_shrink_slab+0x6e7/0x1100 mm/shrinker.c:452
 shrink_slab_memcg mm/shrinker.c:569 [inline]
 shrink_slab+0x7f4/0x1170 mm/shrinker.c:647
 shrink_node_memcgs mm/vmscan.c:6447 [inline]
 shrink_node+0x2c05/0x60a0 mm/vmscan.c:6489
 shrink_zones mm/vmscan.c:6708 [inline]
 do_try_to_free_pages+0x519/0x1700 mm/vmscan.c:6770
 try_to_free_mem_cgroup_pages+0x30f/0x7e0 mm/vmscan.c:7051
 user_proactive_reclaim+0x4f1/0x870 mm/vmscan.c:8188
 memory_reclaim+0x1f/0x30 mm/memcontrol.c:5210
 cgroup_file_write+0x330/0x8c0 kernel/cgroup/cgroup.c:4426
 kernfs_fop_write_iter+0x3af/0x540 fs/kernfs/file.c:345
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x5d2/0xb40 fs/read_write.c:667
 ksys_pwrite64 fs/read_write.c:774 [inline]
 __do_sys_pwrite64 fs/read_write.c:782 [inline]
 __se_sys_pwrite64 fs/read_write.c:779 [inline]
 __x64_sys_pwrite64+0x20a/0x2c0 fs/read_write.c:779
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The warning triggers in __alloc_pages_slowpath() because gfs2_getbuf()
allocates a metadata folio with __GFP_NOFAIL while the calling task is
already running memory reclaim (PF_MEMALLOC set), and low free memory
forces that allocation into the page-allocator slow path.

When a filesystem is mounted with MS_LAZYTIME, timestamp updates only
mark the in-memory inode with I_DIRTY_TIME instead of writing metadata
immediately.  Since commit 0ae45f63d4ef ("vfs: add support for a
lazytime mount option"), dropping the last reference to a linked inode
in iput() flushes I_DIRTY_TIME via sync_lazytime().

During memory reclaim, tasks run with PF_MEMALLOC set and shrink cached
dentries via shrink_dentry_list(), which drops their inodes with iput()
and enters gfs2_dirty_inode() under PF_MEMALLOC.  To write the updated
inode fields, gfs2_dirty_inode() locks the GFS2 cluster lock (glock),
starts a journal transaction, and reads the inode metadata buffer.

If that metadata folio is not cached in the glock's address space
(because the glock was invalidated or its clean folio was reclaimed
earlier), refreshing the glock or reading the inode buffer calls
gfs2_getbuf() to create the folio, passing __GFP_NOFAIL to
__filemap_get_folio().

A PF_MEMALLOC task cannot enter direct reclaim to free pages for itself,
so a __GFP_NOFAIL request under PF_MEMALLOC can loop indefinitely in
__alloc_pages_slowpath() once memory reserves are exhausted (and
acquiring glocks under PF_MEMALLOC can also deadlock with the
distributed lock manager), triggering the page-allocator warning.

To fix this issue, we can return early from gfs2_dirty_inode() when
called from PF_MEMALLOC memory-reclaim context, matching GFS2's existing
PF_MEMALLOC guards in fs/gfs2/super.c, thus preventing lazytime flushes
during dcache reclaim from acquiring glocks or issue __GFP_NOFAIL
allocations:

diff --git a/fs/gfs2/super.c b/fs/gfs2/super.c
index 04bb4cf787d4..3ec6599a36e6 100644
--- a/fs/gfs2/super.c
+++ b/fs/gfs2/super.c
@@ -497,6 +497,8 @@ static void gfs2_dirty_inode(struct inode *inode, int flags)

  if (gfs2_withdrawn(sdp))
  return;
+ if (current->flags & PF_MEMALLOC)
+ return;
  if (!gfs2_glock_is_locked_by_me(gl)) {
  ret = gfs2_glock_nq_init(gl, LM_ST_EXCLUSIVE, 0, &gh);
  if (ret) {

The kernel console output, kernel config, and C reproducer are available
on Google Drive:
https://drive.google.com/drive/folders/1IOr668NnwVbrX9ZvE0sxRCQ5U4jjyPH7?usp=sharing

Best regards,
Jiaming Zhang
