Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810843;
	b=zAOhrLRyaAiO+EF1CFFJsVYWSHHD+vF7gCR8hhluGEiKI4vXODR4S4FACjhWAcrWwZak
	 dLgLKjnf2Y3lyG50ozVsp8AQGV6hT9ShwmN9L8NwgPcCyRHsq3Ymxhoz4vvZoJpHVRXCe
	 HnTybNJhObcVDx4XTkWa+1asF6eoIlYxCTnpl/Hfa7Wm+i7Qmmc4o3+7dyY8L2sFgFlhL
	 3wfEfTGAw7fHCtxcIGXif53HkV9xxMa3kXTAfdX5yvtuVINdkyCnxvb0zWovYbuOcqdk4
	 7IzlVOs1b7ugvjYHIwdxJjYx1nDfPaYCeYdjygujFXazLoxu1PayKGXmDTpZlWt0G8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
	b=oF++2F38+c7IRwKLmP+xluOXKEiPKDaWfoaRdE1n5tBE73FwjX7v6QF6Q223R2CeZZrC
	 /QcNWL7iTnKSWG3x8RZ1+N3hGxY0NL/favwhLgHEst57ZSb0NpE1qDZWenatH+NbaL7bv
	 3lAI+Gqb6n5vs9C3xtaqvzBihmcOQkKLfCYLfvcdYuc/oQifJlE6sHK39IA/1RgStCJTu
	 pPAh1xZ3j60gfuAFj3yhtvJauJFxS8xagpenXh1UWBKp6W10ImdBBmKJhcbU3Q+CvIvgf
	 VRJ6nnG++c/lRLEHsYxK+ebgg5tx/Ghy8rkGQO+aXTPVAOc29s1i14UuUVAtvSWWKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E1F606A330
	for <lvs-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E1F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDs9DETX
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd69954c755so426533a12.3
        for <lvs-devel@vger.kernel.org>; Wed, 09 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796810842; x=1797415642; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=TDs9DETXlrxzKE3EaU2z3iXICEFwyIegHbq9K5fJwOEKVp7OzevAwIiKPNsxXoFjUw
         R/LqX+T2Y1+ZmidTEbtwLHIy/Rc+zhV7TSZ8lAv6QtATmtVIdhX9DQRB2/LTTxZstb3K
         le62DJSQvH3qf+tjn42Aft7xxpAwoYyo8gskYp/SsUuJYkAwztTwepim3mceI6fEwSy5
         sNHHObdZSVTBIAhgKqdeb2e7R7HtHxypenPzAjMn6jc0z5fmOj0WbJCDyUTTl/z+mS9l
         SXFJthaXq/GE0pA0WeG49UqFBb+tgyoZ7EHEXlbui3yxDghDRbsflBL98va1ZY2NbEns
         EVWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810842; x=1797415642;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJWBUUDSwPgY6pQwjQzxuEPQakZL5tiqgFxg1xiqofM=;
        b=TXJ1ABItyvAzeM/3aM4+8PoUBHEiGwWNs6CaIj67VMW+SaqijKK8G4Ywr2Pbaz9u7Q
         mcCj8QxI7ms2iJD1c/KzRz4VKhxnLmOanMki/8o1N2Nb/UU5CPeWvKr6jabtNzLwzqtW
         YknZ44CDYN3RFjeGFSt0/kZeDdOcry5AueXWgQWsR/OHGupyYPlbZPkLFArRDeojTiMJ
         yWf4aQLyQSClKv6LLNWxcvkSi7RtiRwRMrPsJyeWqrPVIUomfWZgcnzUCp4aCnIVYHPx
         KIZIPSqqxSDKk3nvsX0RBNBX7yFJftGr6nVDuDG6U1ze0Ux/LnhlrvbFnZh1KHlAHP1P
         rtyg==
X-Forwarded-Encrypted: i=1; AL+hErFkA0QfsqMgTymcGrz1aD5rJYOfRExEAKqvEoq/pAlTAPScthQRnorzsmmfoKrLbnz3V05SrFJ7uQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBHUSSbAOeeoI7HCjQtQc9LxhQWCU724oaYjJe8RgyyVRA52Mb
	43N8/M+gxOJzQDNR04Gf8WZh2CZyHZ8IiJ0y4dw/87XUbaPn0SDW1DpZ
X-Gm-Gg: AZFdTZfDyieFtVNmxMgAeBWa4hyGph6loTC1eB8GAJeAYmkoWjgYr4LL95NkhKS/FvZ
	H6J3xAJb8hD/YfPnIkHnJSIRyWVfumER/56JAYPh+m6Zhwq0Y/XzhVljmIfCgqQytUOCdCzIG3j
	eBcmz03d36eSELVNsHuIaogG3QmRMAn5xe1Htllxk0/U67wt5Wxk7f5fsdr2E+mAJqee0C3Pw7z
	CL8/FmkbAXnh6dxd8oEp09OTin5dzpB5+GwFd/MxHHA6hkNEPjDOlFbCnYWamP+ndN1ZwlnmlXm
	zazoIIzjZRiHRcAlNShvxkjN6FX9tsiP1MHb7R5vTLTLbwO2OoxIlJnYP2dGbN5lah7Arv6Rfq9
	ZIHQnbwjwip1h8qpeyWkGY3MexmlTq7JPrWPEz5K9WGseJbaxk53WSkgkz1KNYM79VlS9YRsW0E
	eHgkMCpJw8gIXbSFbnAVKqjPFEIiPS8zamxfV+wz77GKMZwUukmPom4gby46YOni7yIo/5c1Z+e
	cpg/LuYrVQXlEC8OsuDtBucmMW53ZCMCNKftSgpUidvAelYlDsJNZEUCEXDRH1Ow8aaG6zRUA0F
	xSv1OsUxO4P+3Osh9FALgW0i0BzMnki7Vqn8jAx9gqhrBmDGPBnuLfU=
X-Received: by 2002:a17:90b:3dd0:b0:3b5:2cc8:23a0 with SMTP id 98e67ed59e1d1-3b86f3be8f9mr2954762a91.41.1796810841788;
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fec1ab9dsm1326227b3a.27.2026.12.09.02.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:07:21 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Wed, 09 Dec 2026 10:07:04 +0000
Message-ID: <334818c18490409784e5c4e378260c4e@kernelpatch.local>
In-Reply-To: <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
 <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
 <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello Julian,

You are right. A HASHED non-SYNC connection can already have a forwarding met=
hod such as BYPASS, and merely ORing the destination flags does not replace i=
t.

v2 now enters the destination-inheritance path for both SYNC and HASHED conne=
ctions. It inherits the forwarding method and NOOUTPUT from dest, preserves O=
NE_PACKET and INACTIVE in cp->flags, and updates the hash through ip_vs_conn_=
change_fwd_mask().

I will post the updated patch as a new v2 thread.

Thanks,
zhuorao
