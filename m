Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461240;
	b=tPlFbJylnhZa5H+bd7O/u/We7x4q7zerIdiURSXTJNCPuAEGTxMn34DvqV8l3KmyKpDG
	 tZ0PJC7rleTASL20lK1pFDpq2NIQx82kqUjelm64+auJWUkbnt4adS1NnlEUUKqS8CJzo
	 0RJ8SSe/DbkYf3gj1iBgxOvaIG3PkXPFgYDzzYTxqtOilmRXw+tCQWfY3on6RmvnCrWPP
	 +vt3i+qVk4V15cjoN7JIfjoJGPvy6zWP0hqowaKbKGC9QtunFU0nEin/5IBpnt/2Pr7zq
	 IcwgnBTcDLPD0mVcUyZEAgy3IkJso9Na7gCfqmKfo3jp7a/FGZT/DSdPsaJh6wZG1lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461240;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=FP4sWpGkF5eP7K8QMKD9y33hSVFHu7M6mMWj731IIBg=;
	b=j1ZHzhUgM9fIU0OZ0bAIjRfx7IWtgeLJ+WE+ZFCHQfXDaYSQpnRJXhi7W8EG+NLLEL9B
	 A0nGZDNRkN/BIHrpu8mo1HCT5tUK1w86F5piqhyK6WXBAhPW23YkZhyDWV+kJSMw+jDnl
	 fnDIGs3J9S9tib7+gtFE0IUY4T6QTAhlgllji6RRBCVPiG1Ye7GLQXTv+85gJebESMR/K
	 /x2KqVCIvI/xKtk17e/eszdn8iMIFUDWJiVxoHNLDzAsNTJyV/RRECJsTpNANw9WvDdjK
	 2ljUrYmZqtfliD5kGe4hGac5rvl0BG3b77q+IbgcylNNT3n9TGEobkfw5QhXYpPCjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C2B606A31F
	for <gfs2@lists.linux.dev>; Mon, 28 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4ab4f652f9bso3567285b6e.0
        for <gfs2@lists.linux.dev>; Mon, 28 Dec 2026 04:33:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461239; x=1799066039;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FP4sWpGkF5eP7K8QMKD9y33hSVFHu7M6mMWj731IIBg=;
        b=wU7CIiqUb0P/GunJcN0orwAdx4NvqiH54eELtOOWhc9jr42iaSBxXYsC6wwXlHsmca
         ModvVKPOFVs1ef5brfuDwCYTdMf+i9JzpgIc8x+9RuUX3+/qpcHFYXiSe1wdNru1Ga4f
         lUFShDUaGpzqbPOVBr+IeEE5ll7zyOjbugW8+qeAeXsRyxly6GOr8f3yEwVBDjxD9fLw
         fhsnQGsqthhhzFeYmgjMMqB3uwdWcwR5z+S3F/mjlOasFjck3rHgy9hNJCR7ipL43X0b
         gZc+T8tbTuJyxK5aI5bPLpVG5FfOXtgK1qTrthqJn52OTt2X4szo4HmrdxZ1RbO3A3oT
         HKMg==
X-Gm-Message-State: AB4q+uG7wdGTpxiyFv1Y1eR2iWsYeLcyrF9Pi5abHMMTNBX1k/9X8zGD
	IIMbMM7ae2+y601eRkSqfveCGu4UmWkvN1yVBDc4J02ERC+oXdvWk71mSLQh4WbG3rqih9WWxzo
	p7Znzaj1ClmfD2suo3oTr08Kq6onACikO+8j2zhMKeF47KeNMwoWtm4OiOFE=
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c2cc:b0:588:9171:c765 with SMTP id
 5614622812f47-5899eacb070mr15850367b6e.58.1798461239193; Mon, 28 Dec 2026
 04:33:59 -0800 (PST)
Date: Mon, 28 Dec 2026 04:33:59 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b325737.7f7ffe79.20474.0013.GAE@google.com>
Subject: [syzbot] Monthly gfs2 report (Dec 2026)
From: syzbot <syzbot+list27634b314d0db74eda24@syzkaller.appspotmail.com>
To: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello gfs2 maintainers/developers,

This is a 31-day syzbot report for the gfs2 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/gfs2

During the period, 1 new issues were detected and 0 were fixed.
In total, 17 issues are still open and 56 have already been fixed.
There are also 7 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 165     Yes   INFO: task hung in do_uevent
                  https://syzkaller.appspot.com/bug?extid=b114bbe890d76037877c
<2> 80      Yes   KASAN: slab-use-after-free Read in folio_evictable (3)
                  https://syzkaller.appspot.com/bug?extid=4c7590f1cee06597e43a
<3> 293     No    WARNING in iomap_writepages
                  https://syzkaller.appspot.com/bug?extid=5e659793378ad9e06387
<4> 203     Yes   kernel BUG in gfs2_quota_cleanup (3)
                  https://syzkaller.appspot.com/bug?extid=af4d53576692f8956fd6
<5> 23      Yes   KASAN: slab-use-after-free Read in move_to_new_folio (4)
                  https://syzkaller.appspot.com/bug?extid=9f0d09a59e1e92ee7b43

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
