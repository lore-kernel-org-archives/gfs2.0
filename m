Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046600;
	b=clRRYP4Q7mkZjMU2mBMGN43enVXdIZwTMNDTqst4ACLLZ46AM1/fQ7pqjYEG3htTx4pP
	 61Bo7zAsY5WFQVzZ+z0kceCJkOR5rt1bHbo00G2gPKjl9m0KA6mGhijKFs+0bvgIJwZfn
	 sXUvQ7hA9PkaAzucM7HwdxcHCICJxn0fcl7ZfFZcyL8vFXmz1iRTK/vYHklgoMiOzbrHV
	 Nxm/beFTGdjjaDIwN0AcnuZeoo+YoNAqnEWaqFa2EsIo5BvQs9/arXZej90rC4K9EtHkk
	 +aCpZFAHXI3VMsc3/K02oZcrCFrBF+Tqsvl+LZchsPS9Vy9niGVp/d0+a0juxYSEkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046600;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=fvOb7QKB0WuxSc/gUgwdZErCVqJKnH03qYCjxnxHUfs=;
	b=mgxtSJZbcKaStqhoQqTkyG11eenr5W0SDxv1OyVwKxEbjaXDhavISFU6d9L+9xXDSVm4
	 fHbHJLqs/gjhyKm6oLICuEJwayz4qQ6SfknF5wgouFpxFVZ3+9f7kRGgsrEUEcdujtwlo
	 bbHEsgVWf2idF2iHuxtulctb8n86d4HLo2S3PMgIqHeA7J8CZT31XDbVP+aFXRHozt9md
	 SZUYG6acoIVoedLmok4O9bY7AulU0dF5GDoXrR4NzpWPXgC9f9dHYt1PLlG4GUKH+JcRa
	 NxbUHy/TomeutP5J5ry002TIXxBU0Zp0UPFixjjG72FrGPS8zMsStH+5/Zgb2kFCQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=liBWZsAm;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A640D606A325;
	Sat, 12 Dec 2026 03:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A640D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=liBWZsAm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797046599; x=1828582599;
  h=date:from:to:cc:subject:message-id;
  bh=fvOb7QKB0WuxSc/gUgwdZErCVqJKnH03qYCjxnxHUfs=;
  b=liBWZsAmryiCXxMhRCuKDL2ndcPLJWBfQ5im8eHBi67D93w3G34UCtfW
   +5doH4FoymIh5f1RjrxSbo8MMP3BNQLy/PiAJXW47sWChvP0euIOxOaRf
   BWyH+/qfTEB3gYf3SSHufFNL0LLa3/+OX/505josr+OWGhpPf8ed+jy0o
   W9aPNxZ57Slzkkr1vTJnPK/oIVnJHCLpQhGfDNE9VscEhkUBTExvhvIvo
   XXdqTM4qLrZ/X/hKeTB3C24vZ6GnftOwCwBeVAAdMxXBcfLwkNgBj/r+I
   /sLUgYUk4yH6bLiYYc2GJXWqNcZ9FgvNmSy+tuoRCzLEf3XznFrHqmkgO
   A==;
X-CSE-ConnectionGUID: sU7wQQ2LTs2xBOHXFzBVEQ==
X-CSE-MsgGUID: j55zHmCeQm23Fp/GaiubaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6090893"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6090893"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:36:39 -0800
X-CSE-ConnectionGUID: mgp20MDSRqGMtcECwjgCNQ==
X-CSE-MsgGUID: XakWqZsoR6mDxRk0bK8/BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15920159"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 19:36:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcDuV-00000000263-0kJo;
	Sat, 12 Dec 2026 03:36:35 +0000
Date: Sat, 12 Dec 2026 04:35:38 +0100
From: kernel test robot <lkp@intel.com>
To: Vaibhav Agarwal <contectforbusiness@proton.me>
Cc: oe-kbuild-all@lists.linux.dev, gfs2@lists.linux.dev,
 Andreas Gruenbacher <agruenba@redhat.com>
Subject: [gfs2:for-next 20/20] fs/gfs2/dir.c:782 get_leaf() warn:
 inconsistent indenting
Message-ID: <20261212042922.VyjPleh0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gfs2/linux-gfs2.git for-next
head:   8d870a9d33bb073e92a7b0ce8bfd9a91ef8de015
commit: 8d870a9d33bb073e92a7b0ce8bfd9a91ef8de015 [20/20] gfs2: validate lf_depth against inode depth in get_leaf()
config: arc-randconfig-2200-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212042922.VyjPleh0-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212042922.VyjPleh0-lkp@intel.com/

New smatch warnings:
fs/gfs2/dir.c:782 get_leaf() warn: inconsistent indenting

Old smatch warnings:
fs/gfs2/dir.c:1119 dir_split_leaf() warn: 'new' can also be NULL
fs/gfs2/dir.c:1443 gfs2_dir_read_leaf() error: dereferencing freed memory 'bh' (line 1413)
fs/gfs2/dir.c:1784 dir_new_leaf() warn: passing freed memory 'bh' (line 1778)

vim +782 fs/gfs2/dir.c

   764	
   765	static int get_leaf(struct gfs2_inode *dip, u64 leaf_no,
   766			    struct buffer_head **bhp)
   767	{
   768		struct inode *inode = &dip->i_inode;
   769		struct gfs2_glock *gl = gfs2_inode_glock(inode);
   770		struct gfs2_sbd *sdp = GFS2_SB(inode);
   771		struct gfs2_leaf *leaf;
   772		int error;
   773	
   774		error = gfs2_meta_read(gl, leaf_no, DIO_WAIT, 0, bhp);
   775		if (error)
   776			return error;
   777		if (gfs2_metatype_check(sdp, *bhp, GFS2_METATYPE_LF)) {
   778			/* pr_info("block num=%llu\n", leaf_no); */
   779			return -EIO;
   780		}
   781		leaf = (struct gfs2_leaf *)(*bhp)->b_data;
 > 782		 if (be16_to_cpu(leaf->lf_depth) > dip->i_depth) {
   783			 gfs2_consist_inode(dip);
   784			 return -EIO;
   785		 }
   786	
   787		return error;
   788	}
   789	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
