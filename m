Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556599;
	b=fX/97+IMdVw2YJxSX21HdImKxRrzPIKJ3oF5t22EBFGkLlc568OOkYpim1W6ZG2ZyQWQ
	 GpFpNVPuRoQ88cA0Jz/gzLZ4LksMTuNjX+Yb7E+ZUwJYT1AQfXC4gRowCt4MaW8P14O6S
	 GsTmA3cd1Iaf7oOv0MR3Uon0TkOMT4kwoQle9WlxYixqDpRUzNiPTV5B/HNz3oosxzac+
	 pYliqox6zPOzBIsmbo7leSPGbhN/9TTekNvWXAWh6+XQPhiE8JiOMLxaR3Ref4KRupFFm
	 c4up5lGEiC574h/zd8+Wcru/xy1UpgE+WsdHwY3EI2cd35YtgX6KWzUKS1Ir6bFQHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HZCuJOvGhuwdElXT8YN9WZxOyNd7lJ6/emFf+2DMCBI=;
	b=hfCvCXCWoMd5a/NfQWBXqXTHVKX7CdQHYD1jyuWh15BzIH2D7XukWB0e7xdqFbAY3tWh
	 gRGaTC4X0YUhZPE3pGnHThHeol2x4cufmsKtBD6hef0YLbtkIDLm9sua2l8xz4gNtxHtf
	 uQclY2XhcaqlLOZSQXoG1Q5URNUuhd8Hgc7KFt8b22aVlIMnd8db8USuPQlJOLYmIXbOc
	 8U2B+/EocnScSZxCNAxebl1AaKBNyy7ttB0pgnROkOvUQtQDSxM7AHGM/Tqlicn7BQJ22
	 ZJYBuFiCvjC5dSmTeIAJeJxl3GfPnDZizFXg3B20TaLKISaY0UW2mHx7OL+Orys0o0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lGSRx65J;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFC2606A322;
	Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFC2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lGSRx65J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=HZCuJOvGhuwdElXT8YN9WZxOyNd7lJ6/emFf+2DMCBI=;
  b=lGSRx65JF2Ioi2Pc/2XghZyQVNFFKWoAXqgmtO0i37FKjrwgWlVECd2n
   1uTqxO6BRwMz1tnSvh41fdAeFkbunlo1QRllUWSbIFqIQVNh53MfvFe7c
   XN5eQ9pdjYub8aYcc49ZWIVoqCx8y+nSZHN4qgVmvx3g+cVRBDN4JKokQ
   lDpl8Lex9jQrsCCWzpr6N0EFVfBfSgvrLqjy6GnpnFILnKZlmyZVg332N
   vXl74U3vRLZp/WqqDNC7EqQcPzRUoYwjqUqqnfX05473iOGpxiX7Me/+J
   z4n1qIquk/tVgNWGPyDA9RJ9O8RC0pfmYX4tdOtQ8maQCXbGgFF7h/61A
   g==;
X-CSE-ConnectionGUID: I95GVL72RPSgUAyq9zURzA==
X-CSE-MsgGUID: ko37Sz/3QnSfeb7KYQurzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498755"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498755"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: eJhIZtEwRgivEp/LVR4zRg==
X-CSE-MsgGUID: Ad2wuPkPQHaavwx9CLrRkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14968465"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yZ-0knH;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:29:17 +0100
From: kernel test robot <lkp@intel.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, gfs2@lists.linux.dev
Subject: [gfs2:for-next 18/19] Warning: fs/gfs2/lops.c:866 function
 parameter 'ptrs' not described in 'gfs2_log_descriptor_blocks'
Message-ID: <20261205185858.12IXuXFF-lkp@intel.com>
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
head:   02b63d3f6c2d48dfca57bb39f7ff24cd0643fb44
commit: 0fe8d8e9b2b413f413c6862a1184c6a1f2806566 [18/19] gfs2: Replace gfs2_struct2blk
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205185858.12IXuXFF-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205185858.12IXuXFF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205185858.12IXuXFF-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/gfs2/lops.c:866 function parameter 'ptrs' not described in 'gfs2_log_descriptor_blocks'
>> Warning: fs/gfs2/lops.c:866 Excess function parameter 'nstruct' description in 'gfs2_log_descriptor_blocks'
>> Warning: fs/gfs2/lops.c:866 function parameter 'ptrs' not described in 'gfs2_log_descriptor_blocks'
>> Warning: fs/gfs2/lops.c:866 Excess function parameter 'nstruct' description in 'gfs2_log_descriptor_blocks'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
