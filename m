Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886831;
	b=jGCFn8z5Ka4S+mZt0UstkEZNNEXE2najgGGbiv3bcj6tIj1TbxqeqT9x+4TC5jPZacKf
	 +xAX4u3j5x849ZrwZ4R+cyVCH1R0ROLBxjBBXJo4Seo/e6gfge1oFflOG/n28MgNBjhO1
	 7S1S8VP1+XwcM7Oei3EXYIzTCBukPtO9laaxDb/UQ4ybara79eYGOSC+itTxDB8d9o+j7
	 lKywxRlPmgRnke+xVV5y1CysvPEzQF9UM93NM6kszCW4PNyvYBKVhWCOH9RvT3J6c3sFs
	 6KGDLDkPuCiufGwtgwlBWD7MOfcwLlLil4g5ZLqO+/AJmAaYV6JTysrJn2sCeuYawxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886831;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
	b=lSfa7VqMKHtd0EDLkKv2BCseBWVQzlRiKfQa07dXOpb99kHHsVQTMD90yJjBnA/ZVGyc
	 9ZAv1B1PeJYU7uy5XLvGwWX/crl1blHOLigW4DB1ngYkPZJFSzlT6O4WAKU0fGKlfcdRg
	 Yr+AGHyc8LHFuYrK+FH8KBA8MQLk3PbBFDhkjnJ5uhyaaYPNNSeo5fmlLw3iNkRbnMipa
	 bfhKR8QAxWh0thuR6KKEOXqnSvN9ah8B7Y4SWt/F996PyJZ2X1D0bXCWsgYuHxbUd5/mn
	 eVJ3XeQAT26eyV0LaOzX+YFsWjfwEzbjdCyzu6RgP+vwTWdlehIJ53zWjicYbiHZ1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="CN/G/pHZ";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB8D606A68E
	for <gfs2@lists.linux.dev>; Sat,  2 Jan 2027 10:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB8D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CN/G/pHZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798886829;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
	b=CN/G/pHZb7/r94f2BwheeZATWK9l5ftAgSrM2lsw2+fIRWVT044jyKvXdAlelspT2s/CCA
	qEDzmoT/EKhUf8yEgvIdgwQWqiEyU9BQJVeiNsAAidUPEbO1A61XrvW6B41+KYlKPpQ4AQ
	iwYQXiFjz6JM3s4JBq0NY3ZACAoRs/U=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-JEbkjoC-PsKY52kJ-z31dQ-1; Sat, 2 Jan 2027 10:47:05 +0000
X-MC-Unique: JEbkjoC-PsKY52kJ-z31dQ-1
X-Mimecast-MFC-AGG-ID: JEbkjoC-PsKY52kJ-z31dQ_1798886824
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3cdd8d67113so6566371fa.3
        for <gfs2@lists.linux.dev>; Sat, 02 Jan 2027 02:47:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886824; x=1799491624;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
        b=hnADSYyyqlLrsWBQRwusnNxJbH6IpCdPWMgpmrlM9GpKWCN0U2xfcDboXJtWEXTjdf
         rEW+CNyknfovayL4I1RVKbgPRvDYrnUWJMy8a/GkQtSU92U80jWKT7Xe18RAmr3axhhP
         +fIbkLZjbgYFdOxDDOUr4kav+tqk1MyR2NuSLN/Gc4z+yWCDRGrWdD5nijKn5ipYtqf8
         Emr+PRQQMgUO6C2KXUkpQ4UriEtmKkAS4QMFL668tHRuCIE4hxTLGjtIzAHI2izq4ZZG
         8YN9aBgJC30OGnEqExTnyjE+RDcP9cO03o5V+PnA1b5pDWRjoN7TJHN919zjzezThy6I
         6syw==
X-Forwarded-Encrypted: i=1; AL+hErED5+yPGPa4FdP5kjSd38euI038Jcjg+3iWHpc8Cgm+mnZSVJKro+mkR/j1V2zcHau5LBpX@lists.linux.dev
X-Gm-Message-State: AB4q+uEXPc4zzxEz90mkcx554xEFlurf5ZcXuNy6UW/5hRb77xzhY+MV
	tSuG++5wCNoTVRV4YZYgf5KRFVlU7Z1vjSeuZ+VPn2aCcnEjAX3DyecdJ1KNW45C8UoDCU2q4b2
	fkvUOqcXt5XeNPeXsC7MhyZUoW92b1rWWLSVXJhT9uv1SBEMqFHramHajZK0I16up5YcY1rjCDb
	hSNZoIAX4b3JdQ8yZCEHoW5AopPla35PEdPMavfg==
X-Gm-Gg: AZFdTZf3+oFpib4sDVKWL5beB5+rmwGyJEc82T3V/XGgL8I9IBYl98S+HW+tm2sbYZv
	QFdvICk72g/J6MxNza/RNENTomNPmLjZXo9m84bg/mSiIKb/lj1CuSyQtJr3brqDz5YyzozcOiL
	KSTP/Hn0SIOfqQTYx1k7fnwd4uZO+xRKvqWuzvpdtstc8knJLP03ysS3ZhHXnErQ4sp617WvocB
	zTwCd87RNeuVa+AqUGBqpLiLyOkmn6ElzCcGaSg7rXyhd1BgzO6diglSmYhwLxjPutJZcolesnD
	Rcl+iPUE58Ns4mMw
X-Received: by 2002:a05:6512:3c8f:b0:5c5:6ee5:f1d1 with SMTP id 2adb3069b0e04-5c5a3d06a94mr7392861e87.43.1798886824306;
        Sat, 02 Jan 2027 02:47:04 -0800 (PST)
X-Received: by 2002:a05:6512:3c8f:b0:5c5:6ee5:f1d1 with SMTP id
 2adb3069b0e04-5c5a3d06a94mr7392855e87.43.1798886823866; Sat, 02 Jan 2027
 02:47:03 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
In-Reply-To: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:46:52 +0100
X-Gm-Features: Aa3M54rdOtbJLXopoKUmqNTDf0gID09ODETayxZc2RztEo64LnNw6EyeC-BDMtc
Message-ID: <CAHc6FU5JrF+SnCPkup8io7t0JkONk0NenoTovDtMmST1gURM+w@mail.gmail.com>
Subject: Re: [PATCH] gfs2: hash the quota id instead of struct kqid
To: Josef Bacik <josef@bacik.io>
Cc: Alexander Mikhalitsyn <alex@amutable.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: aD9dcE8VGHAbssvA9OjOvd-n7nzkUAWMMo_lwZnfvlc_1798886824
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 21:23, Josef Bacik <josef@bacik.io> wrote:
> gfs2_qd_hash() hashes all the bytes of struct kqid.  That only works
> because it doesn't have any padding.  If somebody makes kuid_t bigger,
> there'd be padding, and the same id could end up in different buckets.
>
> Hash the id and the type instead.  No functional change.
>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/gfs2/quota.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/quota.c b/fs/gfs2/quota.c
> index b2984fb7b35c3..ade7e341be3fb 100644
> --- a/fs/gfs2/quota.c
> +++ b/fs/gfs2/quota.c
> @@ -88,7 +88,7 @@ static unsigned int gfs2_qd_hash(const struct gfs2_sbd *sdp,
>         unsigned int h;
>
>         h = jhash(&sdp, sizeof(struct gfs2_sbd *), 0);
> -       h = jhash(&qid, sizeof(struct kqid), h);
> +       h = jhash_2words(from_kqid(&init_user_ns, qid), qid.type, h);
>
>         return h & GFS2_QD_HASH_MASK;
>  }
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-gfs2-quota-hash-1ce700f487af
>

Applied, thanks.

Andreas
