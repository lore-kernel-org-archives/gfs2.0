Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019626;
	b=uDfeZNO1FweDsWR+dmhzrTE2jzM7NYszP3MqOJzvYWKreOAXGVD2iOn03R3FOtZ43uzE
	 e7EetcGdDXEr5g8ssLpy6tui97+Mf6zSqa1lyzSRI82OAA8cGOOnBLw4VvSjzsRXQtnzS
	 zxa0y21r2AVZDyxMKNw2eNmFXlJYYvHXS9ta3jcL026Kx95ciIGz5pGDClvhPxm1LIOQz
	 eXSu56kBPEzwdRVFWGPgepj+LXtSgfH2ML1SGgEXQh9O5EgF2hCQaTeut/WKQ3Xf+BkUS
	 U9GZgcHJSxmljbNxoNKIKm78xAezgYxp63fSFP0yNbSFFMtq0ParOmxEeVEIXRy9yWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019626;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
	b=ZELIsbOmKXQE6dsbsa0Na43P4E7hjq3/STXjCCdui1nCKo8CfczA4vbLzdUDPdi/YAep
	 J0BcKqoTqDGiheZGVpPwPzKBhbhl1B30oyIJjkX//qDk8F5V5s3rbxaQADf4iljjdKHh7
	 Cqs4CmUGHbywGcp/5Qcvlt5vaOdxD9JMd8bkQBfTeAFg7f+2ksAEqNczf+Wb+Oc8IBKGX
	 Z7UMpWoVlYOtobyT0hqem66KXuV5/nBbYEh8usgc2dbQhIPhGtw6EIYuz7ZP5mHbAb8s9
	 vCB4xUAwNP7YEeDgZSPcbnWoN4+nH5ECGtLp1D4QAqaIMfRlGy/Xc0fx+j38Cbf4tKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQMPWAXK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386F8606A31A
	for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 20:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YQMPWAXK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797019625;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
	b=YQMPWAXKghJ4Hne5ockFOvRo0lCipB9fRRkRFoPNjZEZsg8qy4yp3O9dQGnqiY+DZFz5OO
	CJCbQ1dE5w1foqF9Os9I81cPFcyTChJSVzU2xRN0EFqGZKXujFhDmRWe0hrWPGFHKa9MUx
	+ZNDk+uNX2FAdnGsI8KA7EC6yfdh6iw=
X-MC-Rep: binary re single
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-350-L32ygo4APCOEeoXqZ8htyQ-1; Fri, 11 Dec 2026 20:07:03 +0000
X-MC-Unique: L32ygo4APCOEeoXqZ8htyQ-1
X-Mimecast-MFC-AGG-ID: L32ygo4APCOEeoXqZ8htyQ_1797019622
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso2034965eec.1
        for <gfs2@lists.linux.dev>; Fri, 11 Dec 2026 12:07:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797019622; x=1797624422;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0yHTRuP/GkB75aS3QKlC8GkgaSytZiL5d27KSyp9Z1c=;
        b=rqazF1stg128bvxTcUR5ZmUPZFNrwtWauV41YdlGL0HezU7LqBHEnXRS7jWKnKZvjJ
         jNwyNYbJotAUIOa6M9nNPSB9vU/xqE8ARzUBdBF9Xy8gElCexc7/SdfiqTuvoEs04m/B
         LjLs52Q0ZZp9oRXaBavRh/y4Xc+q3gREMtAUw6LIJfyum6cUosfq39dmIg+eJgRuWvuc
         E3oEoL3W6koYJEbs5KHRdqUerPNjq4gHWYdp1w/bclLofYInxXdlJGaPrvpWFLpsNe85
         hpfa2AgMWbK+rKTtc+crzzL8LAzUGfSBmLHc8hexyVL7c4R/voI0b1KbVIh/SV1IvVHv
         0z+w==
X-Forwarded-Encrypted: i=1; AL+hErGiZKliq2TQg65VXNEoZdO8udBAfVYZyzp9l3sZQE+YCUjpj+aC7NDeunwjRXCqwqbhza2Y@lists.linux.dev
X-Gm-Message-State: AB4q+uF0EpKeboS+tSYEXovyBkLCpoU5GO12yZ8r/c+Fc/uP8yBZD/4I
	Fn0iJJf1OIr7Binf6y6I5RFd1AjVoYuSyVSKRJ7f8zk5t/0DIRPzxMJTA4z/t5Av6GLvrj3UTWs
	hIdwPHKX85n9vYm6/2AHhGwPsnb5vbn2or3H1T/M5rt/72MHp+Ep8piS987HSLsM+yoZptQy/yp
	7vYmPJRESGS75Y9J/GPPlcVfnUN23T1w==
X-Gm-Gg: AZFdTZfjEHDct1gC9jfpe5qLdUfQsiAkONbYl1OnEqnGVVgrHdV4kdXbAdi7i/jpFl4
	y5HrbADZm3NDyXfSBSZUfaBrIgt5YyvXJheT5a2QK21J+VsnUAleIYG1g+omjbSdJypP+6afuEf
	ZaSU7mAQTRno5pgnhfnQZUxSX2JIqKmsbOZ1OYoo0oGQpZHFlMZGW9dO3f
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389e35d918cmr4458830eec.16.1797019621614;
        Fri, 11 Dec 2026 12:07:01 -0800 (PST)
X-Received: by 2002:a05:7300:4355:b0:386:c6f9:b56d with SMTP id
 5a478bee46e88-389e35d918cmr4458792eec.16.1797019620916; Fri, 11 Dec 2026
 12:07:00 -0800 (PST)
X-Mailing-List: gfs2@lists.linux.dev
List-Id: <gfs2.lists.linux.dev>
List-Post: <mailto:gfs2@lists.linux.dev>
List-Help: <mailto:gfs2+help@lists.linux.dev>
List-Subscribe: <mailto:gfs2+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:gfs2+unsubscribe@lists.linux.dev>
List-Owner: <mailto:gfs2+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com> <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
In-Reply-To: <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 15:06:47 -0500
X-Gm-Features: Aa3M54oGx0tukrPiaLFmqwI6X9Nx6_Fe5G31zK-DU1JOU2uNxpZhUcSFNC7-h94
Message-ID: <CAK-6q+hpU10ufBFtpVYdD_mqkb-s2AcUDk09FQqsZM0ggs_tiw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dlm: check the slot count of a status reply
 against its length
To: Mar Dominguez <mar@talkjune.com>
Cc: David Teigland <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yAP-zcPCu6l_x23WKEPXXP2zUQshvPgYYK9DsvaCP3U_1797019622
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 9, 2026 at 6:50=E2=80=AFAM Mar Dominguez <mar@talkjune.com> wro=
te:
>
> dlm_slots_copy_in() takes rf_num_slots from the low nodeid's status
> reply, which receive_sync_reply() copied into ls_recover_buf, and walks
> that many struct rcom_slot entries after the rcom_config without
> checking them against the reply's h_length.  rf_num_slots is a 16-bit
> value from the wire, while ls_recover_buf is DLM_MAX_SOCKET_BUFSIZE
> (4096) bytes, room for 251 slots.  When no listed slot matches a member,
> the search for that member reads every entry: a reply that claims more
> slots than it carries reads past the message, and one that claims more
> than 251 reads past the end of ls_recover_buf, up to about 1 MiB with
> 65535.  If an entry there holds a member's nodeid, the 16 bits after it
> become that member's slot.
>
> In addition, dlm_slots_copy_in() previously read rf_generation and
> updated ls->ls_generation before checking that h_length covers struct
> rcom_config or validating num_slots and the slot array length.  Because
> dlm_recover_members_wait() ignores the -1 return value of
> dlm_slots_copy_in(), a truncated or malformed reply could overwrite or
> zero ls->ls_generation even when rejected.
>
> receive_rcom_status() sends a struct rcom_config and as many slots as it
> counts in rf_num_slots, so a reply from a correct node always carries
> them.  Check that h_length covers struct dlm_rcom + struct rcom_config
> before reading rf fields, and validate num_slots and the full slot-array
> length before updating ls->ls_generation.  h_length itself was checked
> against DLM_MAX_SOCKET_BUFSIZE when the message was received.
>
> Found and written with an LLM coding assistant.  Tested with KUnit
> tests on UML with KASAN that pass crafted status replies to
> dlm_receive_rcom() and then call dlm_slots_copy_in() as
> dlm_recover_members_wait() does.  On the unpatched tree a reply that
> claims 252 slots triggers:
>
>   BUG: KASAN: slab-out-of-bounds in dlm_slots_copy_in+0x39f/0x680
>   Read of size 4 at addr 0000000080417000 by task kunit_try_catch/28
>   ...
>   The buggy address belongs to the object at 0000000080416000
>    which belongs to the cache kmalloc-4k of size 4096
>   The buggy address is located 0 bytes to the right of
>    allocated 4096-byte region [0000000080416000, 0000000080417000)
>
> With this patch that reply is rejected, as are replies truncated before
> struct rcom_config, replies with zero slots, and replies that claim a
> slot more than they carry, leaving ls->ls_generation unchanged; replies
> that carry their slots, up to the 251 that fill ls_recover_buf, give
> each member its slot as before.  Not tested on a running cluster.
>
> Fixes: 757a42719635 ("dlm: add node slots and generation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mar Dominguez <mar@talkjune.com>

Acked-by: Alexander Aring <aahringo@redhat.com>

Thanks!

- Alex
