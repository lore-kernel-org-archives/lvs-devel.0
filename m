Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474584;
	b=TjGCChCH52ECrrJdMl///I46trvkPOHwmVWVxjlvcoecfe1lzaN95jwA34sVluFoWjml
	 s92YUAJaUZhHGpfwqzvjdr/PN7MwEAquf9lnMpl5hOrZo4sc7quhtQrfwzMKgKflJgkXx
	 d46FpHejLJrp1naepjyo1XtDjOxxCyV+stOnITrOTb52lI5CMZ/w5tQy3XEmMlupbm8JI
	 BcJj1km9xsKLSsn7WGOKVXcFOsv/MLGnYo+D/pLCnyXeu5PbQpVYYRt0CzmluSHzANhg8
	 9JnD+kfCjqxAQUqC1BIoXEPLWD9GZvtCTB2vLTzckeWV2Qbeu78G5pcj3ebxJMfv8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474584;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=RZIXOsei4J4e3boLqJnTrK+mVZE0WGB/OAho7/LPpxU=;
	b=NzMsDtLEgzJo7l3mX8aDZPy5lQWjd0kdjdekCqDfVKTBvM1IBlr6FcOpEVsIeLp7mGKN
	 r+o3XlOgYI6+bHmJpMnnY7LbGdShiMHSKPeppptKca2tSyxgeEKzv/MLZ+YPXq9GXZsTY
	 Psk2JGSKr5Bb9RyTiEn0gEYJqKngWhLUHskw2dm6O0wfe59khqb/hK3woQjp4KSp/JuTN
	 F/YFM0asRs4WsOCA4Y8sgkXSLrSQZubKv2UYIts8ewnJCphog22PlFYk8V2+cnJ0cuV36
	 2ZVCFBOsSitYMSDU1sV+ujRZ+meKcVbeFcZFaH71enm56XFQFwaZF9fmlqDYrONPFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=JYtblURG;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDAC606A31F;
	Mon, 28 Dec 2026 16:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=JYtblURG
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jyhKT2FWVz5xRr;
	Mon, 28 Dec 2026 17:16:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798474573;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RZIXOsei4J4e3boLqJnTrK+mVZE0WGB/OAho7/LPpxU=;
	b=JYtblURGZTaRIoSoT2pF5KxcwfEdYy6jw5cYEJtRkADTP9HLRr9T5bT+kI3Qc8vALXAB/y
	XD+On3DPyRJRxsMQdgm4T+v0aVpiyTMe4i4P66H9SSrZR41sTdUyxXzsULuHkzbihidibP
	FOKUv/1P/xerP1/IkJaYtN8wykei+YM2SfNGji/iBAeypqC0i6rj1CndsFyDt255JC8EsQ
	Gfgae8VQ5ODRIqCDpxAH4bj4MNcEjIEjsbKRCYN57PIRACe64zP23G3Cv80p2j1tM+RH06
	0uZ8d4zFaoazzXeUj1NJ0tIvGGzzolDc8d569Jcz3MePoXpfaHnTqfjTDJvftg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	Julian Anastasov <ja@ssi.bg>,
	lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Mon, 28 Dec 2026 17:16:03 +0100
Message-ID: <20261228161603.778860-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228024749.1312869-6-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-6-lvjunyu@cmss.chinamobile.com>
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jyhKT2FWVz5xRr

On Mon, 28 Dec 2026 10:47:49 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
>  static inline void
> -tcp_partial_csum_update(int af, struct tcphdr *tcph,
> -		     const union nf_inet_addr *oldip,
> -		     const union nf_inet_addr *newip,
> -		     __be16 oldlen, __be16 newlen)
> +tcp_partial_csum_update(struct sk_buff *skb, int af, struct tcphdr *tcph,
> +			const union nf_inet_addr *oldip,
> +			const union nf_inet_addr *newip,
> +			__be16 oldlen, __be16 newlen,
> +			__be16 oldport, __be16 newport)
>  {
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af == AF_INET6)
> -		tcph->check =
> -			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
> -					 ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(tcph->check))));
> +		inet_proto_csum_replace16(&tcph->check, skb, oldip->ip6,
> +					  newip->ip6, true);
>  	else
>  #endif
> -	tcph->check =
> -		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
> -				ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(tcph->check))));
> +		inet_proto_csum_replace4(&tcph->check, skb, oldip->ip,
> +					 newip->ip, true);
> +	inet_proto_csum_replace2(&tcph->check, skb, oldlen, newlen, true);

nit: Both here and in udp_partial_csum_update inet_proto_csum_replace2
is called unconditionally even though oldlen == newlen (and similarly
for oldport == newport) unless an IPVS cp->app helper changed the packet
length. Gating it on if (oldlen != newlen) skips an unnecessary call on
the fast path.

> +	inet_proto_csum_replace2(&tcph->check, skb, oldport, newport, false);
>  }

[...]
>  static inline void
> -udp_partial_csum_update(int af, struct udphdr *uhdr,
> -		     const union nf_inet_addr *oldip,
> -		     const union nf_inet_addr *newip,
> -		     __be16 oldlen, __be16 newlen)
> +udp_partial_csum_update(struct sk_buff *skb, int af, struct udphdr *uhdr,
> +			const union nf_inet_addr *oldip,
> +			const union nf_inet_addr *newip,
> +			__be16 oldlen, __be16 newlen,
> +			__be16 oldport, __be16 newport)
>  {
> +	/* Leave a disabled checksum at zero: only a seed may be zero. */
> +	if (!uhdr->check && !skb_csum_is_seed(&uhdr->check, skb))

The same point I raised in 3/5 on if (!uhdr->check &&
!skb_csum_is_seed(...)) vs if (!uhdr->check) applies here as well.

> +		return;
> +
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af == AF_INET6)
> -		uhdr->check =
> -			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
> -					 ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(uhdr->check))));
> +		inet_proto_csum_replace16(&uhdr->check, skb, oldip->ip6,
> +					  newip->ip6, true);
>  	else
>  #endif
> -	uhdr->check =
> -		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
> -				ip_vs_check_diff2(oldlen, newlen,
> -						csum_unfold(uhdr->check))));
> +		inet_proto_csum_replace4(&uhdr->check, skb, oldip->ip,
> +					 newip->ip, true);
> +	inet_proto_csum_replace2(&uhdr->check, skb, oldlen, newlen, true);
> +	inet_proto_csum_replace2(&uhdr->check, skb, oldport, newport, false);
> +
> +	/* A complete checksum can fold to zero, which the peer would read
> +	 * as a disabled checksum; 0xffff is the same value in one's
> +	 * complement arithmetic and does not have that meaning.  Write it
> +	 * after the last update: a further update with equal old and new
> +	 * values folds an intermediate 0xffff back to zero.
> +	 */

nit: The code is trivial enough that the comment isn't really needed.

> +	if (!uhdr->check)
> +		uhdr->check = CSUM_MANGLED_0;
>  }

-- 
Ralf Lici
Mandelbit Srl
