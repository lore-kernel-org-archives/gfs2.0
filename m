Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099761;
	b=c+xXybrINk2irGPVgN1GR9m2WeAf626gPWvn+zoCp88SAVNflhxP5JhqApMU+ORxYYz/
	 0H16syZUOGTdtpMXdpfuMkeKGlsZmR+KoKGrJ1uKonOMFiLNcbSCB9ffbxOowsUn4b+AN
	 cTuVeZ9VvqUPZAHyyyfGOpRun1xTmqVxZxTDai11hTdpgxg2MGCW26q2JdKo/HxtxaMst
	 wzGtjcNdbPA6bJrEakkGpmI/CggeCkXmH2ZWak17QxWAXz+SV4Jvzson8iz4LMLLeNYaK
	 oB6sl6zMDSiHOTbVuMnllGlalDkOyAMOZSwPrn15HwSS4peZJ5O4WtcCyIRVS1022cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
	b=zvvTWikdJDdkLPlM58thPihK883SRGJycYbL3xL2Ug1t2EPC/Yz71q3IR4mqld3jicmR
	 uYDODgVfTFo4FL11+3M/UfHjcNSP9I62gtZLXMaQoQAU2Gj6XORzx1fE586Vc3IcsQVWj
	 j9Ldz/9ARSauhnqlGDjV8KkkCLNhHwZo69IYZoyLSYX8N94bSE9oupoOr8vxhZ2krK+pS
	 V2HFeJrKaPsxWTxoNBfDMSARxxImdZXQOxlVc/1uFapXpUGOX63Mwtc2uDlJ6+0D+1RHt
	 LCZqSQV9llPnZ6y2F+HhP10cYTDPEv3eKz15RHnvP0HGw8xcCHnqKK1qeosQQGSrk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJvRsAF+;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B18606A31F
	for <gfs2@lists.linux.dev>; Thu, 24 Dec 2026 08:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJvRsAF+
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f72a5670c5so18014245ad.0
        for <gfs2@lists.linux.dev>; Thu, 24 Dec 2026 00:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099761; x=1798704561; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
        b=GJvRsAF+iLQYSEV+97iCQuxnIBdAIPPcAgyMx4OF56q+fMYAUdIPUlqpxXonl+WSLH
         xrPdedOD4usOwHTJjBmO5/HuXY2BtQff2TutcZmLp9ayZ8NCOsMhHPcVandmfNM0wIiI
         3dFUd6rBzrUYA/xRqP0qeEKir70U7Uv0xhUmV3pZeQK5HIw9H+OQU92AsFklZUxmqjH+
         sQNkvw5jdNfDi8p4TnyoG5zTyNQuZiDJy6FlUejYd+D+Ojzyhj5XvIsg3K4RnIooYI9h
         KSUHVCjphhSd29yqo08X5bU5cMJxuC/TXmhxCh3Cpjev1jW0liZiEZxz4blB38aoLleh
         aGKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099761; x=1798704561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXz8k7CQ/zU9mF3XtNr7NCbQsUGSevF8uos1f9Fohvw=;
        b=Irdmt3PyJDgiORT71mKH/M01/DR6nczMTFNQEjf/3yoXrNyR2w2Shliptyeww8wfJm
         wOLoDKSOi5yY/bFGDw5Hi64VVaL3niXBb/EOZO6Uxf7+unkEqW2cH4JuHvWGIIUnAiVH
         3GgEl1PYeN3bvVvNotOx1ZkBUBqEUGrJBTJzV2vSyJlnTm9tb3wziugdvcgZEC7Za2//
         rR1Qb2dTPu5v4UQo/9LTh7IsvjErpKvE8/esbZ2zv15jvDWcKZmV+Y3P/w3L6gOxwgSG
         HAFV+FjPl7kma1T0mA6M8nu3hbswi/+G6L6aIHCbasVOchWZwTRoIxstfX7i6bTS83Hf
         zbGQ==
X-Gm-Message-State: AB4q+uE0uiC2ZZDuESqt7P2+cOQPgo/aRpuHLIHeCXfl5iVGcPXOJjxi
	4YeBoMngspOZcvIJXmZRLL2TDVfraqfO014KJZAFkj0WkFf1L7g9Zn/5
X-Gm-Gg: AZFdTZdIgUkpNUfXC1lPEn5ruVVgORMLRvW5My0xlLgW9H1hPK7BKOahpEoY9nDlPIf
	/p5sEJn0Kr9sjz9tmqiYyoqpbazK6/+tHiNjbqmbYb16Emq5pC+unph1bi7RAYvdNo1jys2cbxv
	evBghJtuQdMUj7Pngsyx3pV1aV6F0G/PxbW92+e1Z2s5IS+J4PUUIKMlMFgIgHVnvGKHiQUlUr8
	vWDQAksIqQRoRAWyrtUpnmrkFwqt94NaXo0RWxtr9Badum6kZ/3K/OOtlCR5s6WvG2StmY53cPu
	ZLrcA4lPlER/BRCcXDUyVfGEw2pXCG32zkwu2C19f2TLUB3AqK5oeHQaFHck5YdIJOON9ifV6x6
	S5op1S1ODbEmuN8oMmLFYZxZXY3qGuwoC+3qQjQdz3LHc8K9CYl6ZnW7THWg06yLxXxefzr8Bhn
	ptY/OMY/CtJuuf8gGPC85GYaU8sR9ZCByXfo0PJ4Hh9yig4bI0RCv/iNgH0aNzggJbrMrIQjfIm
	Sj4b1TDvDtb5x8NOjVBEC3EY5LrAtMWp8ylX2dJouLPK+w8hgjY5QyLLXskIms7Dc5CpVrg4Vsr
	71N31Pzz86NFp+rhJenxxUEUPztyCz35WGfGJvssIb+F2v+5tgczxgPsAYjMOssWEm+Flfb5nv3
	GsCL73lU6M08Yxljg4afmkWagZfk6Hp/Y57jS/TYVsAvewIX30+09EK2BU54onVQ99/6fHnRg9V
	PPmOyF+3orsyGb1B9EqR4QaczHzwG8
X-Received: by 2002:a17:903:19e5:b0:2f7:273a:1420 with SMTP id d9443c01a7336-2f772382427mr77421635ad.51.1798099760054;
        Thu, 24 Dec 2026 00:09:20 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm55923105ad.44.2026.12.24.00.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:09:19 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	aisec@cuc.edu.cn
Subject: [BUG] gfs2: gfs2_meta_ra() ignores read I/O errors, causing mark_buffer_dirty() warning in gfs2_quota_init()
Date: Thu, 24 Dec 2026 16:09:16 +0800
Message-Id: <20261224080916.3325498-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi Andreas and GFS2 developers,

Using our customized syzkaller-based fuzzer, we found a reproducible
WARNING in mark_buffer_dirty() (fs/buffer.c:1001) triggered via
gfs2_quota_init() (fs/gfs2/quota.c:1449-1516) because gfs2_meta_ra()
(fs/gfs2/meta_io.c:479-516) returns a non-uptodate buffer_head after a
failed read. We verified this on unmodified mainline Linux
7.4.0-rc6-g07aa4b02beee (zero fault injection, Not tainted; also
observed on linux-next-20261211).

Root Cause
----------
Unlike gfs2_meta_read() (fs/gfs2/meta_io.c:300-308), which waits for
I/O completion and rejects failed reads:

	wait_on_buffer(bh);
	if (unlikely(!buffer_uptodate(bh))) {
		...
		brelse(bh);
		*bhp = NULL;
		return -EIO;
	}

gfs2_meta_ra() (fs/gfs2/meta_io.c:479-516) allocates first_bh via
gfs2_getbuf(gl, dblock, CREATE), submits bh_read_nowait(first_bh,
REQ_META | REQ_PRIO), calls wait_on_buffer(first_bh), and returns
first_bh unconditionally without checking buffer_uptodate(first_bh):

	wait_on_buffer(first_bh);
out:
	return first_bh;

Because gfs2_getbuf() (fs/gfs2/meta_io.c:145-151) allocates an
uninitialized page-cache folio using mapping_gfp_mask(mapping) |
__GFP_NOFAIL, any read I/O failure (either a real storage error or an
out-of-bounds block pointer in metadata) leaves first_bh non-uptodate
with stale/uninitialized memory contents.

In gfs2_quota_init() (fs/gfs2/quota.c:1449-1516):

1. gfs2_quota_init() calls gfs2_meta_ra(gl, dblock, extlen) and only
   checks if (!bh) (lines 1449-1451).
2. It then validates the stale buffer contents with
   gfs2_metatype_check(sdp, bh, GFS2_METATYPE_QC) (line 1452) and
   parses quota_change entries from uninitialized/stale page memory.
3. If the stale page happens to hold a valid GFS2_METATYPE_QC header
   with a duplicate qc_id, gfs2_quota_init() zeroes the duplicate slot
   and calls mark_buffer_dirty(bh) at line 1497, triggering
   WARN_ON_ONCE(!buffer_uptodate(bh)) in mark_buffer_dirty()
   (fs/buffer.c:1001), followed by sync_dirty_buffer(bh) at line 1513.
4. Even for non-duplicate entries, the stale quota_change entries are
   installed and later trigger a secondary assertion warning
   ("!qd->qd_change") in gfs2_qd_dispose() (fs/gfs2/quota.c:129) when
   gfs2_quotad fails to sync them back.

The same missing uptodate check affects the other two callers of
gfs2_meta_ra(), neither of which checks for a NULL return either:
- gfs2_dir_read_data() (fs/gfs2/dir.c:307)
- gfs2_replay_read_block() (fs/gfs2/recovery.c:51)

Suggested Fix Direction
-----------------------
1. In gfs2_meta_ra() (fs/gfs2/meta_io.c:513-515), after
   wait_on_buffer(first_bh), check if (unlikely(!buffer_uptodate(first_bh))),
   call brelse(first_bh), and return NULL.
2. Add NULL checks in the callers that do not already check the return
   value:
   - gfs2_dir_read_data() (fs/gfs2/dir.c:307):
     if (!bh) { error = -EIO; goto fail; }
   - gfs2_replay_read_block() (fs/gfs2/recovery.c:51):
     if (!*bh) return -EIO;
   (gfs2_quota_init() at fs/gfs2/quota.c:1449-1451 already checks
   if (!bh) and fails with -EIO.)

Reproducer (zero fault injection)
---------------------------------
To make the stale-page reuse deterministic with a single image and a
single mount, make_case43_img.py patches quota_change0's first block
pointer to out-of-bounds block 1000000 and fills the non-head journal0
blocks with GFS2_METATYPE_QC (type 14, format 1400) plus two duplicate
qc_id=1000 entries. During mount, gfs2_find_jhead()
(fs/gfs2/lops.c:506) reads journal0 into page-cache folios,
gfs2_make_fs_rw() (fs/gfs2/super.c:138) invalidates j_gl to release
them right before gfs2_quota_init() (fs/gfs2/super.c:148), and pinning
mount to CPU 0 causes gfs2_meta_ra() to reuse one of those recycled
pages immediately after the out-of-bounds read fails.

Note that real read I/O errors on quota_change0 blocks hit the same
missing buffer_uptodate() check without requiring a crafted block
pointer.

1. Create and patch the image:
   truncate -s 16M gfs2_clean.img
   mkfs.gfs2 -O -p lock_nolock -j 1 -b 4096 gfs2_clean.img
   python3 make_case43_img.py gfs2_clean.img gfs2_case43.img

2. Attach and mount on CPU 0 (reproduces on the first mount):
   LOOP=$(losetup -f --show gfs2_case43.img)
   mkdir -p /mnt/gfs2_case43
   taskset -c 0 mount -t gfs2 -o lockproto=lock_nolock "$LOOP" /mnt/gfs2_case43

make_case43_img.py:
---
#!/usr/bin/env python3
import gzip
import struct
import sys

src = sys.argv[1]
dst = sys.argv[2]
oob_blk = int(sys.argv[3]) if len(sys.argv) > 3 else 1000000

bs = 4096
data = bytearray(open(src, "rb").read())

# 1. Locate quota_change0 dinode and patch its first block pointer to OOB
first_qc = None
for blk in range(len(data) // bs):
    magic, mtype, pad0, mfmt, mjid = struct.unpack_from(">IIQII", data, blk * bs)
    if magic == 0x01161970 and mtype == 14:
        first_qc = blk
        break
if first_qc is None:
    raise RuntimeError("No GFS2_METATYPE_QC block found")

needle = struct.pack(">Q", first_qc)
dinode_loc = None
for blk in range(len(data) // bs):
    off = blk * bs
    magic, mtype = struct.unpack_from(">II", data, off)
    if magic == 0x01161970 and mtype == 4:
        pos = data[off:off + bs].find(needle)
        if pos >= 0x80:
            dinode_loc = (blk, pos)
            break
if dinode_loc is None:
    raise RuntimeError("quota_change0 dinode not found")

dinode_blk, dinode_pos = dinode_loc
struct.pack_into(">Q", data, dinode_blk * bs + dinode_pos, oob_blk)
print(f"Patched quota_change0 dinode blk={dinode_blk} off=0x{dinode_pos:x}: {first_qc} -> {oob_blk}")

# 2. Find highest-seq log header in journal0 (GFS2_METATYPE_LH = 8)
lh_blocks = []
for blk in range(len(data) // bs):
    magic, mtype, pad0, mfmt, mjid, seq = struct.unpack_from(">IIQIIQ", data, blk * bs)
    if magic == 0x01161970 and mtype == 8:
        lh_blocks.append((seq, blk))
if not lh_blocks:
    raise RuntimeError("No GFS2_METATYPE_LH blocks found")
head_seq, head_blk = max(lh_blocks)
print(f"Journal0 has {len(lh_blocks)} LH blocks; keeping head blk={head_blk} (seq={head_seq})")

# Fill every other journal0 block with a valid GFS2_METATYPE_QC header plus
# two duplicate quota_change entries (qc_id=1000). gfs2_find_jhead() reads
# journal0 into GFP_NOFS pages, ignores non-LH blocks, and then
# j_gl->gl_ops->go_inval() frees them right before gfs2_quota_init() calls
# gfs2_meta_ra() on the out-of-bounds block.
qc_hdr = struct.pack(">IIQII", 0x01161970, 14, 0, 1400, 0)
qc_dup = struct.pack(">qII", 1, 1, 1000)
qc_page = bytearray(bs)
qc_page[0:len(qc_hdr)] = qc_hdr
qc_page[len(qc_hdr):len(qc_hdr) + len(qc_dup)] = qc_dup
qc_page[len(qc_hdr) + len(qc_dup):len(qc_hdr) + 2 * len(qc_dup)] = qc_dup

replaced = 0
for _, blk in lh_blocks:
    if blk == head_blk:
        continue
    off = blk * bs
    data[off:off + bs] = qc_page
    replaced += 1
print(f"Filled {replaced} journal0 blocks with GFS2_METATYPE_QC + duplicate qc_id=1000")

open(dst, "wb").write(data)
gzip.open(dst + ".gz", "wb").write(data)
print(f"Wrote {dst} and {dst}.gz")
---

Decoded Dmesg (unmodified mainline 7.4.0-rc6-g07aa4b02beee, Not tainted)
------------------------------------------------------------------------
[   12.312643] gfs2: fsid=loop0: Trying to join cluster "lock_nolock", "loop0"
[   12.312652] gfs2: fsid=loop0: Now mounting FS (format 1802)...
[   12.318113] gfs2: fsid=loop0.0: journal 0 mapped with 1 extents in 0ms
[   12.319067] gfs2: fsid=loop0.0: jid=0, already locked for use
[   12.319075] gfs2: fsid=loop0.0: jid=0: Looking at journal...
[   12.331197] gfs2: fsid=loop0.0: jid=0: Journal head lookup took 12ms
[   12.331275] gfs2: fsid=loop0.0: jid=0: Done
[   12.331296] gfs2: fsid=loop0.0: first mount done, others may mount
[   12.333174] mount: attempt to access beyond end of device
loop0: rw=8400896, sector=8000000, nr_sectors = 8 limit=32768
[   12.333365] gfs2: fsid=loop0.0: Corruption found in quota_change0 file: duplicate identifier in slot 1
[   12.333543] ------------[ cut here ]------------
[   12.333545] WARNING: fs/buffer.c:1001 at mark_buffer_dirty+0x201/0x270, CPU#0: mount/358
[   12.347527] Modules linked in:
[   12.348314] CPU: 0 UID: 0 PID: 358 Comm: mount Not tainted 7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.350466] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.352396] RIP: 0010:mark_buffer_dirty (fs/buffer.c:1001 (discriminator 1))
[   12.377365] Call Trace:
[   12.377938]  <TASK>
[   12.378459]  gfs2_quota_init (fs/gfs2/quota.c:1497)
[   12.379593]  ? __pfx_gfs2_quota_init (fs/gfs2/quota.c:1568)
[   12.380683]  ? _raw_spin_lock (include/linux/instrumented.h:55 include/linux/atomic/atomic-instrumented.h:1301 include/asm-generic/qspinlock.h:112 include/linux/spinlock.h:188 include/linux/spinlock_api_smp.h:191 kernel/locking/spinlock.c:173)
[   12.383098]  ? __pfx_wake_up_bit (kernel/sched/wait.c:154)
[   12.384270]  gfs2_make_fs_rw (fs/gfs2/super.c:148)
[   12.385780]  gfs2_fill_super (fs/gfs2/ops_fstype.c:1275)
[   12.386796]  ? __pfx_gfs2_fill_super (fs/gfs2/ops_fstype.c:1097)
[   12.391111]  ? sb_set_blocksize (block/bdev.c:239)
[   12.393416]  get_tree_bdev_flags (fs/super.c:1821)
[   12.398521]  gfs2_get_tree (fs/gfs2/ops_fstype.c:1331)
[   12.399695]  vfs_get_tree (fs/super.c:1881)
[   12.400605]  ? security_capable (security/security.c:674)
[   12.401663]  fc_mount (fs/namespace.c:1282)
[   12.402489]  path_mount (fs/namespace.c:3941 fs/namespace.c:4017 fs/namespace.c:4368)
[   12.408983]  __x64_sys_mount (fs/namespace.c:4381 fs/namespace.c:4608 fs/namespace.c:4585 fs/namespace.c:4585)
[   12.412427]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   12.413313]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   12.429442] ---[ end trace 0000000000000000 ]---
[   12.430535] mount: attempt to access beyond end of device
loop0: rw=8390657, sector=8000000, nr_sectors = 8 limit=32768
[   12.430553] Buffer I/O error on dev loop0, logical block 1000000, lost sync page write
[   12.430593] gfs2_quotad/loo: attempt to access beyond end of device
loop0: rw=8400896, sector=8000000, nr_sectors = 8 limit=32768
[   12.430605] gfs2: fsid=loop0.0: warning: assertion "!qd->qd_change" failed - function = gfs2_qd_dispose, file = fs/gfs2/quota.c, line = 129
[   12.430614] CPU: 1 UID: 0 PID: 362 Comm: gfs2_quotad/loo Tainted: G        W           7.4.0-rc6-g07aa4b02beee #1 PREEMPT(full)
[   12.430619] Tainted: [W]=WARN
[   12.430620] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   12.430623] Call Trace:
[   12.430624]  <TASK>
[   12.430626]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
[   12.430691]  gfs2_assert_warn_i (fs/gfs2/util.c:303)
[   12.430699]  gfs2_qd_dispose (fs/gfs2/quota.c:129 (discriminator 1))
[   12.430705]  gfs2_quota_sync (fs/gfs2/quota.c:508 fs/gfs2/quota.c:1372)
[   12.430708]  gfs2_quotad (fs/gfs2/quota.c:1627)
[   12.430766]  kthread (kernel/kthread.c:436)
[   12.430771]  ret_from_fork (arch/x86/kernel/process.c:158)
[   12.430832]  ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
[   12.430837]  </TASK>
[   12.430850] gfs2: fsid=loop0.0: gfs2_quotad: sync error -5
[   12.442743] gfs2: fsid=loop0.0: found 1 quota changes

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
