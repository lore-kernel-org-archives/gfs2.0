Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735465;
	b=B3CkJBFJsmVG248cU2YtAOHNlasdst1zNi0UbvSoyUSvxmLMvkvf0IdcRrKwKfEnYx8H
	 8E6yVD4erQt0Ca/NNUMnIAb5JFXsmuJSq/ios+WjYqnyFFyOLmym2xjkOXqaibjGJ7TcI
	 +JAjh/40YifefqcHlLlT9LbxgxyiEyjcBwyStRHgXjWtwYh5FoKyaBngkmQuIEgYk79UJ
	 w8oZ/wMLMeyNp4npF8CUmPuvBtdFziqSFQaqIj8SOCuvkC+g5jFwxzUacjqsuhicxRarV
	 KqCVW3OhRwNwVtqg15KB4cCdlvFte2eFj6ZH91Rm8dcg+rvNZ31DozKuruM2XLKz6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=sdSdYthaMG2ksY1mHwY/48uLWCdCU1y2QOR4DNLWKRw=;
	b=V1PoihC4FPgn3xSfA/UqOmK+5NQCLMi+75Q391Lr/Cnv72r755a2ELqqcjCaknvwpWi+
	 MQxDaTyBsDXjIqWxi7hT046iEkUzQO5+mY7mPIdictM3lXgqt11MSLzY3cAp8q7eQypie
	 omzApwkdOhOKWw7puYDSIo1hTq/LTZ+k5hbF5FfIYAL+5voJWM5sim9RgvuHv4aLOXaJ9
	 q3ORnAQWYaapEGaTIeU+ybfXWr84kntRIfZJq0/14KpWCssMPZMx73kZfuud4LS5Yrt1Z
	 5eZY5JwyJwk//498ej3spY7ouaMw3Oxd7DDaJtchoj/IBZlrcUozfS75/8x7lF/bWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C46606A31A
	for <gfs2@lists.linux.dev>; Sun, 20 Dec 2026 02:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22C46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-85d630e451aso3974239a34.2
        for <gfs2@lists.linux.dev>; Sat, 19 Dec 2026 18:57:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735464; x=1798340264;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sdSdYthaMG2ksY1mHwY/48uLWCdCU1y2QOR4DNLWKRw=;
        b=hPBPvbeqMMBNEvfIQOrPS/r/y7qdV7uMPU4YQVA0pOJ8AizBSwvuZj0sFjHcQbtEyt
         Z0hK9htsMaLl8oeTAgYS+63TIYoQhieW6uEdNLmNf0ms/CYTTVJmBfnKGtQUq53N3Mq9
         kH2XNxMKUUi++rpOViOdNetUidprIgR8d509Y0FqnUx+qyB13jHlg1AuDuB/WUXZqmH/
         lMgPEB4ipK+0k4OM7b2DeLGlxsO+nSpqIXCdD75nJMur7JovwcsNE5A1grPOqUsm/QRB
         rE7QQ4vfqX/bZd0SVrxYeadeajfVkZVL/nqjFc/5gGlM7jTzBCkHi5/ArXl4SPAdBpCe
         2z8Q==
X-Forwarded-Encrypted: i=1; AL+hErH2h904BAyHCc3jgAztdqTobLfJcJkTViWUgLOkBG1piKlOnbdOdy8B9L+XeYQsgv+e2AOo@lists.linux.dev
X-Gm-Message-State: AB4q+uFuKoeKZOesAwydYTCuxUz8pCn42j/UgCpxsjmp1AQ1IAAUb8N5
	O5FkSZ/Opmc1ZVttUOmU7qdOeR4IxIZRmfYZ4dObC8ui/Gw9Ym89+k+9MHSTFuFAGLMpVvHnhJB
	g897hMloEVCE5ixM0Eg+dgvLxWmodqXlFd1cVPVEG1vTzVbvdRjN1wNOpWD8=
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3448:b0:57f:4406:a223 with SMTP id
 5614622812f47-5853b705a63mr2655811b6e.0.1797735464020; Sat, 19 Dec 2026
 18:57:44 -0800 (PST)
Date: Sat, 19 Dec 2026 18:57:44 -0800
In-Reply-To: <69d2d479.a70a0220.a26f2.0033.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b274428.5704dc2f.1201c0.0008.GAE@google.com>
Subject: Re: [syzbot] [gfs2?] KASAN: slab-use-after-free Read in gfs2_ail_drain
From: syzbot <syzbot+84a21b16aba9f279d96a@syzkaller.appspotmail.com>
To: agruenba@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com, tahernady45@gmail.com
Content-Type: text/plain; charset="UTF-8"

syzbot has found a reproducer for the following issue on:

HEAD commit:    d36794e01533 nospec: hide the resulting array index mask f..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=17a57565580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=84a21b16aba9f279d96a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11d96fd9580000

The issue was bisected by AI to:

commit 864174f976474bfa7b787ec654733febe3b03f84
Author: Andreas Gruenbacher <agruenba@redhat.com>
Date:   Tue May 7 11:48:59 2024 +0000

    gfs2: Don't cache unreferenced glocks

reasoning:      https://syzkaller.appspot.com/ai_job?id=daa5a289-42c9-404d-aa21-bfa3cc720444

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+84a21b16aba9f279d96a@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 864174f97647 ("gfs2: Don't cache unreferenced glocks")

==================================================================
BUG: KASAN: slab-use-after-free in __list_del_entry_valid_or_report+0x92/0x190 lib/list_debug.c:62
Read of size 8 at addr ffff888044f95578 by task kworker/0:4/1381

CPU: 0 UID: 0 PID: 1381 Comm: kworker/0:4 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: events gfs2_withdraw_func
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 __list_del_entry_valid_or_report+0x92/0x190 lib/list_debug.c:62
 __list_del_entry_valid include/linux/list.h:140 [inline]
 __list_del_entry include/linux/list.h:261 [inline]
 list_del_init include/linux/list.h:333 [inline]
 gfs2_remove_from_ail fs/gfs2/log.c:79 [inline]
 gfs2_ail_empty_tr fs/gfs2/log.c:287 [inline]
 gfs2_ail_drain+0x1be/0xb20 fs/gfs2/log.c:946
 do_withdraw+0x10d/0x2e0 fs/gfs2/util.c:125
 gfs2_withdraw_func+0x2ef/0x440 fs/gfs2/util.c:-1
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

Allocated by task 5621:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_noprof+0x2b4/0x600 mm/slub.c:5047
 gfs2_glock_get+0x276/0xf20 fs/gfs2/glock.c:1069
 gfs2_create_inode+0xd9c/0x16b0 fs/gfs2/inode.c:840
 gfs2_atomic_open+0x116/0x200 fs/gfs2/inode.c:1409
 atomic_open+0x199/0x550 fs/namei.c:4384
 lookup_open+0x9a8/0x1ae0 fs/namei.c:4541
 open_last_lookups fs/namei.c:4785 [inline]
 path_openat+0x70c/0x20f0 fs/namei.c:5024
 do_file_open+0x23e/0x4a0 fs/namei.c:5056
 do_sys_openat2+0x115/0x200 fs/open.c:1449
 do_sys_open fs/open.c:1455 [inline]
 __do_sys_openat fs/open.c:1471 [inline]
 __se_sys_openat fs/open.c:1466 [inline]
 __x64_sys_openat+0x138/0x170 fs/open.c:1466
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 16:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kmem_cache_free+0x184/0x660 mm/slub.c:6764
 rcu_do_batch kernel/rcu/tree.c:2650 [inline]
 rcu_core+0x92e/0x1230 kernel/rcu/tree.c:2919
 handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
 run_ksoftirqd+0x36/0x60 kernel/softirq.c:1133
 smpboot_thread_fn+0x5f8/0xb30 kernel/smpboot.c:162
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Last potentially related work creation:
 kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
 __call_rcu_common kernel/rcu/tree.c:3287 [inline]
 call_rcu+0x86/0x300 kernel/rcu/tree.c:3395
 gfs2_glock_free+0x3c/0xa0 fs/gfs2/glock.c:150
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Second to last potentially related work creation:
 kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
 __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
 insert_work+0x3d/0x330 kernel/workqueue.c:2372
 __queue_work+0xd3f/0x1360 kernel/workqueue.c:2562
 queue_delayed_work_on+0x11a/0x1e0 kernel/workqueue.c:2783
 queue_delayed_work include/linux/workqueue.h:715 [inline]
 gfs2_glock_queue_work fs/gfs2/glock.c:198 [inline]
 do_xmote+0x539/0x770 fs/gfs2/glock.c:711
 glock_work_func+0x2d4/0x5d0 fs/gfs2/glock.c:982
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

The buggy address belongs to the object at ffff888044f95460
 which belongs to the cache gfs2_glock(aspace) of size 1176
The buggy address is located 280 bytes inside of
 freed 1176-byte region [ffff888044f95460, ffff888044f958f8)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x44f94
head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x4fff00000000040(head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000040 ffff888033e23a00 dead000000000100 dead000000000122
raw: 0000000000000000 00000002000c000c 00000000f5000000 0000000000000000
head: 04fff00000000040 ffff888033e23a00 dead000000000100 dead000000000122
head: 0000000000000000 00000002000c000c 00000000f5000000 0000000000000000
head: 04fff00000000002 ffffffffffffff01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000004
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 2, migratetype Unmovable, gfp_mask 0xd2040(__GFP_IO|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5621, tgid 5621 (syz-executor274), ts 160694811412
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3499
 new_slab mm/slub.c:3550 [inline]
 refill_objects+0x2d5/0x350 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 kmem_cache_alloc_noprof+0x394/0x600 mm/slub.c:5047
 gfs2_glock_get+0x276/0xf20 fs/gfs2/glock.c:1069
 gfs2_create_inode+0xd9c/0x16b0 fs/gfs2/inode.c:840
 gfs2_atomic_open+0x116/0x200 fs/gfs2/inode.c:1409
 atomic_open+0x199/0x550 fs/namei.c:4384
 lookup_open+0x9a8/0x1ae0 fs/namei.c:4541
 open_last_lookups fs/namei.c:4785 [inline]
 path_openat+0x70c/0x20f0 fs/namei.c:5024
 do_file_open+0x23e/0x4a0 fs/namei.c:5056
 do_sys_openat2+0x115/0x200 fs/open.c:1449
page last free pid 5620 tgid 5620 ts 155426001869 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2971
 __slab_free+0x269/0x2c0 mm/slub.c:5926
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_node_noprof+0x34f/0x600 mm/slub.c:5105
 __alloc_skb+0x1db/0x7a0 net/core/skbuff.c:705
 alloc_skb_fclone include/linux/skbuff.h:1441 [inline]
 tcp_stream_alloc_skb+0x3f/0x580 net/ipv4/tcp.c:934
 tcp_sendmsg_locked+0x149f/0x5940 net/ipv4/tcp.c:1270
 tcp_sendmsg+0x2f/0x50 net/ipv4/tcp.c:1475
 sock_sendmsg_nosec+0x10f/0x190 net/socket.c:799
 __sock_sendmsg net/socket.c:816 [inline]
 sock_write_iter+0x2de/0x3e0 net/socket.c:1267
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x612/0xba0 fs/read_write.c:667
 ksys_write+0x150/0x270 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff888044f95400: fc fc fc fc fc fc fc fc fc fc fc fc fa fb fb fb
 ffff888044f95480: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff888044f95500: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                ^
 ffff888044f95580: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888044f95600: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================
