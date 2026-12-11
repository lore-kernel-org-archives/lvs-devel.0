Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025560;
	b=qGNf30DZd18N6s9u0gvmSSbGhh49pxztDYbNPF7N2oT6Bzhe8AlEycnsne6Nt4sMj+3x
	 dVgHnIuk7LKNZ+yDhPUWogaE6BNPXHlAAX+wF7cF7huEB50qIqQbq6U4PJmMXk3QbDvdG
	 IOk8NybYuKd/0gEzUAsTx/EZ/N3bQD0ooZZ8D/hEifx/gQsbupL9gld3vgY7rJ5g4oqM7
	 MxYRhXnDRZAODp5TMaganZi0znVl6js8pL4n5AjlLBTmY2MPNSGMSvRR7JEtISldXKIqA
	 pZti0mHRQb+w8Jew8i71hAhbZuOoQszkWWXXVu5Pa4X3sUM9W+bYNxjjIQjwvPCddRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=zVLCeFimIC2mYXIf9tqEZPMFv4tzVt37hu18dpZSD+w=;
	b=sWGFcT8+zyW1QuMeFlJHqHQXRp4wTIfOvfDRH0nmjuh3JhhVQpy3i3GJSNsfVMoQnTe0
	 q9qwmGGyCyuWR4thhdoOXwOxu9tr/ESYv6Nq1Bl2So/6g0wIotztq+6x+fqHM1oFc7TBp
	 z8tf29hkpAi6YGb8aygngdW1eMXZZvyc+ETwX9nCifowrNs3GLQvGjRXV54BKqZQD5y+b
	 mEm1OJXdRTMUQb46s2RMUlDnhRDbYW0mZchSYel7gnpSgoNrpLroL4XkBFMsvJ1kJoFol
	 8A8+MSSnZ13B2aAUfVrdzJaMNUzRWn5L3p0UQN70+ArR2XPQWoEqmoyGcsutEFPownw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=Z06cm838;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547C1606A31A;
	Fri, 11 Dec 2026 21:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 547C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=Z06cm838
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 239762144D;
	Fri, 11 Dec 2026 23:45:56 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=zVLCeFimIC2mYXIf9tqEZPMFv4tzVt37hu18dpZSD+w=; b=Z06cm838kVqh
	zaZWD/yzNa3CRLtJICa4w3UWVNNv9w/OUoP1uUWD6g9RMfBnRiZaDOalV4XG8R2n
	bvXbkEsxVpV2bZ9R/e+x1FmEcYPk8bGLQwMoP+Xiji0PLl7UAHHZ78GuAyWOfqCW
	X4Kv6ucTZh0NiU+74qdLfn+T3e2GoNXMqbl7trNDHUNT/ZPfp0fmjlSXeibzTyp5
	DtXoKGioTKtKU3NIqEehwtEB0R5ec8FRiYRTwqdjcDz93dQRx2iqFCD9oWG2/MMb
	SOod1E0BP0IR0TShUS1dfNIWwIe1E+Pscuee19JOVUykmxieU+LZm4vucwMwk8Ez
	aeikxNJobnH4hA1/1vkZFtf0JYEL0WC0jepacITw8JACSSM8NGzQ71y9y9Reiehs
	eSMd638C/8cDEoubkC0u74KP16of1u7mh1DsAbS6muCeJTJzdbGH2Jml22VvT5cM
	BjDhJBzfv349CYH7GUL1gL/Y5LlDNXJ9wopdCaAs1dYjKEnMWuWVEUlov01zENx5
	uJDPXPCpr3/yCFphZYI3i9f8kBkCDtoMcFGwMt6wIoloD2RqFhVjz9m2oZ3feUT2
	8v+yQ/nxpHL/ETEUCnkHyQxhdo6XTU17xV5b6++rzjlqY4wJgmxqoT8+1FLnS5LY
	k86iSXkGJPLPXrFkW3dSVP066JeZw5M=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Fri, 11 Dec 2026 23:45:55 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id B58F8601C8;
	Fri, 11 Dec 2026 23:45:55 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BBLjmZH105767;
	Fri, 11 Dec 2026 23:45:49 +0200
Date: Fri, 11 Dec 2026 23:45:48 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <jamessawyer@protonmail.com>
cc: James Sawyer <james@jamessawyer.co.uk>, Simon Horman <horms@verge.net.au>,
        Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
        lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org,
        coreteam@netfilter.org
Subject: Re: [PATCH nf-next] ipvs: use the forwarding path MTU for forwarded
 packets
In-Reply-To: <iiUcJ8R98oat71GqiuPE0x7yI4D1VeU8mdjyeKtHRb1omnHvlTl9IaKR4xxE9x3M0WE0lnBCT650NnEkCr-GQESnJz7zxSZ56DeGrBetEO8=@protonmail.com>
Message-ID: <4431e955-630e-3463-f9b4-09838f3f8c4d@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg> <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com>
 <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg> <iiUcJ8R98oat71GqiuPE0x7yI4D1VeU8mdjyeKtHRb1omnHvlTl9IaKR4xxE9x3M0WE0lnBCT650NnEkCr-GQESnJz7zxSZ56DeGrBetEO8=@protonmail.com>
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII


	Hi James,

On Thu, 10 Dec 2026, James Sawyer wrote:

> Hi Julian,
> 
> Thanks. Taking your points in order:
> 
> ip_vs_in_icmp(): agreed on the AF_INET check. One concern about relaying
> ip_dst_mtu_maybe_forward() there. This ICMP comes from a router on the
> tunnel path and has already matched a connection, so its MTU is the real
> one. Once the director stops enforcing the learned PMTU, this relay is the
> only way the client learns it. Relaying the route or device MTU would leave
> the client sending packets that the router keeps dropping. I would relay the
> reported value, bounded by the forwarding MTU:
> 
> 	if (dest) {
> 		if (dest->af != AF_INET)
> 			goto ignore_tunnel;
> 		dest_dst = rcu_dereference(dest->dest_dst);
> 		if (dest_dst)
> 			mtu = min(mtu, ip_dst_mtu_maybe_forward(dest_dst->dst_cache,
> 								true));
> 	}
> 
> with the reported value clamped to min_pmtu, as ipv4_update_pmtu() does.
> That ignores an exception created by an unrelated forged ICMP but keeps the
> value this router reported. Does that work for you?

	Agreed, ip_dst_mtu_maybe_forward() is a max value while
ipv4_update_pmtu() keep it not below ip_rt_min_pmtu.

> 
> xfrm: agreed. __ip_vs_get_out_rt() only uses ip_route_output_key(), so the
> forwarding MTU is fine there. __ip_vs_get_out_rt_v6() can return an xfrm
> dst, so in tunnel mode it would use dst_mtu() when dst->xfrm is set.
> 
> The forwarded flag: this works for IPv4, because ip_skb_dst_mtu() checks
> IPSKB_FORWARDED. For IPv6 I don't think it does. ip6_skb_dst_mtu() returns
> dst_mtu() for an skb without a socket and does not look at IP6SKB_FORWARDED.
> With ignore_df set, ip6_fragment() then fragments above the learned PMTU
> instead of failing with "too big". So on IPv6 the director would still
> fragment.

	Yep, this is bad...

> 
> I checked how plain ip6_forward() behaves, in network namespaces on
> net-next: client -> router -> server, all links MTU 1500. 1400-byte
> packets went through (3/3). Then one ICMPv6 Packet Too Big (mtu 1280) was
> sent from the client side to the router, quoting a UDP packet from the
> router to the server. The router created an exception for the server
> ("expires 598sec mtu 1280"). The next 1400-byte packet was not forwarded:
> the router answered "Packet too big: mtu=1280" (Ip6FragFails 1,
> Icmp6OutPktTooBigs 1), and the client then kept its later packets to
> 1280 itself. So the ip6_forward() check passes, but ip6_fragment() fails
> the packet against dst_mtu() on output.
> 
> So for IPv6 a forged PTB already changes what a plain router forwards. To
> match ip6_forward(), IPVS NAT/DR would have to send PTB rather than
> fragment. Doing better than that needs a change in the IPv6 output path
> for forwarded packets, which would be a separate netdev patch. For v2 I
> would make IPv6 behave like ip6_forward(): no ignore_df for forwarded
> IPv6 in NAT/DR, so the client gets the same PTB a router would send. Is
> that acceptable, or would you rather keep IPv6 as it is in this series?

	No, we should keep the ignore_df. We already have MTU checks
for the original packet and send ICMP error. With your patch we will
have correct MTU check for forwarding. Later, NAT or other hooks
can modify the payload and exceed the PMTU, even the wrong (for 
forwarding) dst_mtu() value in __ip6_finish_output()->ip6_skb_dst_mtu()
and ip6_fragment()->ip6_skb_dst_mtu(). As we mangle and can create
expectations, we do not want to drop. May be we should set IP6SKB_FORWARDED
in ip6_forward()/IPVS and check it in ip6_skb_dst_mtu() instead?
This will match IPv4.

> rp_filter: understood. It only helps DR/NAT with real servers on internal
> subnets, and it could tell an attacker which subnets are internal. I'll
> leave it out of this series.
> 
> Plan for v2: forwarding MTU plus the forwarded flag for NAT/DR; the
> forwarding MTU for IPv4 tunnels and for IPv6 tunnels without xfrm; and the
> ip_vs_in_icmp() change above. IPv6 egress depends on the test.
> 
> Regards,
> James

Regards

--
Julian Anastasov <ja@ssi.bg>

