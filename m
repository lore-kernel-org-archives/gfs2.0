Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255219;
	b=OmqndF6DWNT8Ttn0UQfeCqJYTGZn9eTXIrvicZccKBT+RlBtZmbjQeuCx7xrO57FoR36
	 nyM8OTgw0s7vjHVcHRWiahttk2OmaweDvplJaNwF6xKb+f3G3QHR9sBq3HidGq5kAv0YF
	 QEiRiO6yXQttC0ONZ88J7rjLMIuTLJ/lVi4yE12/CnD4BUt+8+f70AFfyik4K/FMgmWTi
	 M+deNyfkaS0OIZ+SxfCdenF/zyKzl8cGqyvhbLenjtSpudCZLWc3LyhdihQluZBZGuLGp
	 bf04OM+coETuvmfO7Xi8lsrVY2DP4+/vCOWamXB6L4MdpVBMb4ashywhZC0Ios6Qvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255219;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cVk4Qb6WGlAaXuYqPs072Krs0YC5wPbSiGNtD2keqKg=;
	b=xDPZQnU1gsqxUJ1QUifxvuqiu5KwNX3GUMwXIRhV+gK3DTs/rKyk6kVAp2HTLvAX9HZ0
	 23Z1KEVkK+n1A7jo7MJhvU2m3FOSunSWW1CpHIA5OMzb/uDlDvJLLb6aiUQsPuTlPny18
	 IuPhyJLfmRAJ5XkGBK5XoJrDgn6ATdD4ChfjHJ/YyEOWT//dSZcqwbSw70Jkq0GaQca8l
	 6ICy1vqJOgospHqPVW3Yk6fkQXAFq8s77yXLmRtbbtQ/9Yo8hi00f4qQnaVEwgB7plGD3
	 z/kJOODIKME8YauLJJdw0AqOZID6GdjSmeSAgpzuSjhyT2Ie+kRdjW8CbYVG4GajO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hv0wurUy;
	arc=none smtp.remote-ip=79.135.106.97
Received: from mail-10697.protonmail.ch (mail-10697.protonmail.ch [79.135.106.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84200606A327
	for <gfs2@lists.linux.dev>; Mon, 14 Dec 2026 13:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84200606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Hv0wurUy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797255215; x=1797514415;
	bh=cVk4Qb6WGlAaXuYqPs072Krs0YC5wPbSiGNtD2keqKg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Hv0wurUyShKLU3gjIQjQTEYj8ygpntNwkgFsX3UNIv7Fjc8HrqrbkuAUjzEjvrGzj
	 MwEG4/smaZ8sMFuVnkwf4eETxheAJkF7y9EtldR6GVjlk4OfeEjMrCU2AkD7GeMcvN
	 Satzvud7igz1UaEEPXDHkzQ06b+lopBQKDhRYPFNXOB1sGBeg9rkpUT9MZ7q0vE84L
	 +NKv0HE6S22tObEQD6tJvxQYkY2jslChtYmIEB0DXgfs7BL5Zs+ObjAfmQripedSFm
	 F7Vdo5LKPdYYoTNB+ouBzxic4HGOGlKu+joKdewloaQ9CNNx0n75vFg8oh61DDugUf
	 H+HQKCmXsWBSA==
Date: Mon, 14 Dec 2026 13:33:27 +0000
To: "agruenba@redhat.com" <agruenba@redhat.com>
From: contectforbusiness@proton.me
Cc: "gfs2@lists.linux.dev" <gfs2@lists.linux.dev>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] gfs2: validate lf_depth against inode depth in get_leaf()
Message-ID: <OfpseO0c8tYC3p3d5tgu1h8t-bc2iQ3BttfMx2D-oul1l4RSy-QKbUdxXIU4pYZTr-qVPIwsvIhIKHFaK0gyDDX2qTNVMxXC48jbn5m5B6w=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 7eddddf9b2d2aae896eeb65f8fbe76a0357168dc
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

i_depth is validated when the dinode is loaded(fs/gfs2/glops.c:453-463: gfs=
2_consist_inode() + -EIO for
di_depth out of range), but lf_depth read from a leaf block on
disk is never compared against it.

With a crafted or corrupted leaf carrying lf_depth > i_depth,
BIT(dip->i_depth - lf_depth) underflows to a huge shift count.
The shift is undefined behavior, and on x86-64 the masked count
truncates to len =3D=3D 0 in the u32 destination, so dir_e_read()
never advances its hash index and readdir spins in-kernel.
gfs2_dir_exhash_dealloc() likewise never advances and repeatedly
processes the same leaf. dir_split_leaf() performs the same
shift, and its !half_len guard runs only after that shift and
after new_leaf() has allocated a block; a larger depth delta can
mask to a non-zero wrong len and bypass the guard entirely.

Validate lf_depth centrally in get_leaf(), which already takes
the dinode (dip) and through which every lf_depth reader obtains
its leaf buffer: dir_e_read() via gfs2_dir_read_leaf(),
gfs2_dir_exhash_dealloc(), and dir_split_leaf() (get_leaf() at
fs/gfs2/dir.c:1030, before its BIT() use). Reject
lf_depth > i_depth with gfs2_consist_inode() and -EIO, following
the di_depth validation in gfs2_get_inode() and the existing
depth-inconsistency handling in dir_split_leaf()
(fs/gfs2/dir.c:1053-1056).

Legitimate images are unaffected: kernel-written leaves always
satisfy lf_depth <=3D i_depth (dir_make_exhash() starts at depth
0, dir_split_leaf() returns "can't split" when lf_depth =3D=3D
i_depth, and chained leaves inherit the head leaf's depth), and
lf_depth =3D=3D i_depth remains allowed. No Fixes tag is included:
no introducing commit is proven.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
guest-created exhash directory with one leaf byte patched to
lf_depth=3D9 (i_depth+1), mounted read-only -- the unpatched
kernel reports a UBSAN shift-out-of-bounds at dir.c:1569 in
dir_e_read() and readdir spins; with this patch the lookup
fails fast with -EIO and no UBSAN report. checkpatch --strict:
0 errors. Harness: https://github.com/thisisforlearn/kproof

Reported-by: Guikun Yang <yangguikun19@qq.com>
Link: https://lore.kernel.org/all/tencent_B367A2067C2EA3845289BED747449C264=
D09@qq.com/
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
=C2=A0fs/gfs2/dir.c | 7 +++++++
=C2=A01 file changed, 7 insertions(+)

diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
index 52248d7..2375aab 100644
--- a/fs/gfs2/dir.c
+++ b/fs/gfs2/dir.c
@@ -768,12 +768,19 @@ static int get_leaf(struct gfs2_inode *dip, u64 leaf_=
no,
=C2=A0 struct inode *inode =3D &dip->i_inode;
=C2=A0 struct gfs2_glock *gl =3D gfs2_inode_glock(inode);
=C2=A0 struct gfs2_sbd *sdp =3D GFS2_SB(inode);
+ struct gfs2_leaf *leaf;
=C2=A0 int error;

=C2=A0 error =3D gfs2_meta_read(gl, leaf_no, DIO_WAIT, 0, bhp);
=C2=A0 if (!error && gfs2_metatype_check(sdp, *bhp, GFS2_METATYPE_LF)) {
=C2=A0 /* pr_info("block num=3D%llu\n", leaf_no); */
=C2=A0 error =3D -EIO;
+ } else if (!error) {
+ leaf =3D (struct gfs2_leaf *)(*bhp)->b_data;
+ if (be16_to_cpu(leaf->lf_depth) > dip->i_depth) {
+ gfs2_consist_inode(dip);
+ error =3D -EIO;
+ }
=C2=A0 }

=C2=A0 return error;
