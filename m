Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276240;
	b=wCVM4HZzTlc+y5nHZJJzWxWXeqe0wRJ3HR6O4O8n4Gton7RyhymKZghPNvo3OI+iShwh
	 NbWw8JfYiSjQbSLxp9rfJOrmuQcZuINvzERMYAh1EDCgL6FgAcFe/mFL2n2wZ6OoWa9Ex
	 34YsfB8o/TRAlQ7M9sndmPKZX88QcOAhfvDWj1xjCGRe6+lReAAe/v8RL7xN6/LP5jIbY
	 tVpVsnC6asWg8OSbU8EaI9BCSZaqxzSZ0hCyShqWEJJGqQxhQX9bbdJLUczlABHzbbTMa
	 14RDrvzdCMVzhbUBPNvSp15mqgSb++fBLJMwUiyLC5vRp1BDdxdLvOl1VCmLuwa6rVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=EZQRruVvgK+JZxwL3rdNwR7eyvBjlWZvcAKR5ovSir8=;
	b=O52VowYiwukPsLHPH9VoIQ/uVCtAMv8/S1MtyE2doyTd5wW0TkPqQmqXFTvUiA4Pl7Ps
	 w9HY+xo+uTnZztFPZmxWVoGRv4lrBYYMOqHi0e/WPPswbp2cH659cRueeMw51hyaVWdwU
	 Y7rxeenEu4hT2OrdwOxNlS3mR1gZepkLso9bIfAoT3cVOJu9eAAi1/L0pwObE8q7rXDg1
	 YOz4UbQw1CmGS53XJeot5rkfgJ+2XG7gXBM2z99plN2vpA+tkSQTnUXUMtg8yUkUoDcw3
	 KI3DBnpKfxoKGBLbKZaS/yUz6frat6tOPIYCo5aojxizd1f+bA3lGL5cKNsqfm8NlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=pAgj6uc8;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD1C606A31D;
	Mon, 14 Dec 2026 19:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=pAgj6uc8
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 7AA6C21051;
	Mon, 14 Dec 2026 21:23:50 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=EZQRruVvgK+JZxwL3rdNwR7eyvBjlWZvcAKR5ovSir8=; b=pAgj6uc8ic0a
	url8YZeH+KUOsm1ft7j6DCK+yNjVEZgXAnfm0hexNrgGkGP5q38KVM2/UOMw28Qj
	pevu5PVEpW5BNVhRnV/vIQDmBQXJlg/ZY0jUxpfV/f0BHWalykTclajBLUx7XBHR
	oi0Yzl0my9eGtdgQEzgB/1k75tlxjA+VecYacYP5piV9zIjkEKAmkBaBrpSL8eEr
	MYCBm4txAPtXfRKCuTHNPMlqWSEAw4auT9AVb3QMT1Xnu8su60KwNJlLLVYfz4X3
	lWehUGsv5VNWMOE6C0XzOxpM9P/+oIa9AHGSv1kX9D6UHpHkigJktug/xxrvGyq5
	ANV6xY+ATgCloWw0Q4POu/fHqq6yPr4SY/qTC6PEcAXMXV2AdXEUuWzFlcZ3qRcq
	1G4/6BdjyUKWdz/HaH6g/movxtt5nn52tfmzp9PxFSSDV8aUztZ6gFLtLwHlJx9P
	5EC3RH0Dbj19AOObVtzGfONAWEZknWQPHEisJby4PmN72VEZSEImjIjFFSabCvad
	OgdPyrT4/FCz3W23hE2KfwZ/Bu0ReI6unOZZXwz3hQg4NglD6ykIU0ywBDV63F+w
	rB+GJjYItpkenYR+DTfdFGYni8USkTyRSrVJZcxk6uCo+OUt6b0Ne5J7/VbX84c+
	M0EeP0iehGsXedFcwJxxN/f06D242Jg=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Mon, 14 Dec 2026 21:23:50 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id DC53B60A46;
	Mon, 14 Dec 2026 21:23:49 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BEJNdLA100521;
	Mon, 14 Dec 2026 21:23:40 +0200
Date: Mon, 14 Dec 2026 21:23:39 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <jamessawyer@protonmail.com>
cc: James Sawyer <james@jamessawyer.co.uk>,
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
In-Reply-To: <KH7C9O0oFuHqQNi2sIgI1H2AXmRKnSfdlXXi8RnpIOrLhFG4q2ID6o1P47BNVukevd-xQ9cfL5HObpjBb_Swce3cnB4kIyy7nVQQBSmfq7U=@protonmail.com>
Message-ID: <49e6508a-d080-3b52-a8c1-ee83b634e255@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg> <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com>
 <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg> <iiUcJ8R98oat71GqiuPE0x7yI4D1VeU8mdjyeKtHRb1omnHvlTl9IaKR4xxE9x3M0WE0lnBCT650NnEkCr-GQESnJz7zxSZ56DeGrBetEO8=@protonmail.com> <4431e955-630e-3463-f9b4-09838f3f8c4d@ssi.bg>
 <KH7C9O0oFuHqQNi2sIgI1H2AXmRKnSfdlXXi8RnpIOrLhFG4q2ID6o1P47BNVukevd-xQ9cfL5HObpjBb_Swce3cnB4kIyy7nVQQBSmfq7U=@protonmail.com>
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

On Mon, 14 Dec 2026, James Sawyer wrote:

> Hi Julian,
> 
> On Fri, 11 Dec 2026, Julian Anastasov wrote:
> > No, we should keep the ignore_df. We already have MTU checks
> > for the original packet and send ICMP error. With your patch we will
> > have correct MTU check for forwarding. Later, NAT or other hooks
> > can modify the payload and exceed the PMTU, even the wrong (for
> > forwarding) dst_mtu() value in __ip6_finish_output()->ip6_skb_dst_mtu()
> > and ip6_fragment()->ip6_skb_dst_mtu(). As we mangle and can create
> > expectations, we do not want to drop. May be we should set IP6SKB_FORWARDED
> > in ip6_forward()/IPVS and check it in ip6_skb_dst_mtu() instead?
> > This will match IPv4.
> 
> Agreed, ignore_df stays. I have v2 as two patches on net-next plus your
> "ipvs: pass correct sk to update_pmtu and on tunneling":
> 
> 1/2 ipv6: set IP6SKB_FORWARDED in ip6_forward() and use the forwarding
>     MTU in ip6_skb_dst_mtu() when it is set:
> 
> 	} else if ((IP6CB(skb)->flags & IP6SKB_FORWARDED) && !dst_xfrm(dst)) {
> 		mtu = ip6_dst_mtu_maybe_forward(dst, true);
> 	} else {
> 		mtu = dst_mtu(dst);
> 	}
> 
>     ip6_skb_dst_mtu() moves below ip6_dst_mtu_maybe_forward(). The xfrm
>     case is excluded because __xfrm6_output() calls ip6_skb_dst_mtu() on
>     the bundle before xfrm_output() clears IP6CB, and the forwarding MTU
>     of the bundle has no IPsec overhead in it.
> 
> 2/2 ipvs: v1, plus:
>   - NAT/DR set IPSKB_FORWARDED / IP6SKB_FORWARDED.
>   - Local clients (NF_INET_LOCAL_OUT) keep dst_mtu(), as before v1, so
>     that maybe_update_pmtu() still passes the learned PMTU to the socket.
>   - Tunnels: only the inner check uses the forwarding MTU. The outer
>     header is not marked, like an IP tunnel device, so a learned PMTU
>     still applies to it and IPVS fragments the outer packet. I did this
>     because ip_vs_in_icmp_v6() does not relay a PTB from the tunnel path,
>     so for IPv6 fragmenting the outer packet is the only thing that keeps
>     the tunnel working when the path MTU really is lower.
>   - IPv6 xfrm dst keeps dst_mtu(), as you suggested.
>   - ip_vs_in_icmp(): AF_INET check, and relay
>     min(max(reported, ip_rt_min_pmtu), ip_dst_mtu_maybe_forward()).
> 
> Tested on net-next (82560a7ce5dd) + your patch, KASAN, in network
> namespaces: base, base + 1/2, base + 1/2 + 2/2. The attacker is on
> another subnet and sends one ICMP quoting a made-up UDP datagram from the
> director to the real server. Client packets are DF UDP:
> 
>                                       base       +1/2       +1/2+2/2
>   plain IPv6 router, PTB 1280         PTB 1280   3/3        3/3
>   IPv6 router -> ESP tunnel, 1440     PTB 1422   PTB 1422   PTB 1422
>   NAT v4 forged 1000 / v6 1300        rejected   rejected   3/3, no frags
>   DR v4 forged 1000 / v6 1300 (*)     rejected   rejected   3/3
>   TUN v4 forged 1000                  rejected   rejected   3/3, outer frag
>   TUN v6 forged 1380                  PTB 1340   PTB 1340   3/3, outer frag
>   TUN v4 real 1400 hop                relays 1480, then 1380  relays 1380
>   route "mtu 1100" (v4), "mtu lock 1300" (v6), real lower link
>   behind the director, local clients  unchanged in all three
>   KASAN reports                       0          0          0
> 
> (*) For DR v4 only when the ICMP arrives before IPVS has cached the
> route to the real server. With a cached route the base kernel ignored a
> later exception (ip route get showed "cache expires 598sec mtu 1000",
> but 1200-byte packets still went through), so the cached dest_dst does
> not see a new exception for an on-link destination. I have not looked
> further at why.
> 
> Two things from these tests:
> 
> 1. With a forged PTB below 1320, IPv6 TUN currently drops every client
>    packet without an error: the tunnel MTU drops below IPV6_MIN_MTU and
>    __ip_vs_get_out_rt_v6() goes to err_put. 2/2 fixes this for forwarded
>    packets, because the forwarding MTU is used.
> 
> 2. 1/2 changes one thing for plain IPv6 routers. An unlocked route MTU
>    ("ip -6 route add ... mtu 1300") is ignored by the ip6_forward()
>    check today but enforced on output; with 1/2 it is not enforced for
>    forwarded packets. "mtu lock 1300" still is. IPv6 keeps a learned
>    PMTU and a configured route MTU in the same metric, which is why
>    ip6_dst_mtu_maybe_forward() only trusts a locked one. Keeping the
>    unlocked route MTU would mean looking at the fib6_info for exception
>    routes. David, is this change acceptable, or should forwarded packets
>    keep an unlocked route MTU?
> 
> Not addressed: a real lower MTU on the IPv6 tunnel path. The PTB quotes
> the ip6ip6 packet, IPVS does not relay it, and no tunnel device learns
> from it, so the client is never told. That is the same before and after
> these patches.
> 
> How do you want to route this? 1/2 is net-next, 2/2 depends on it and on
> your patch. I can send both to netdev as one series, if Pablo and
> Florian agree, or 1/2 first.

	The changes sound good.

	Currently we have many pending patches for IPVS and
I'm about to open two ipvs trees to speedup the processing.
If you prefer, you can send your net-next patch but I'll take
any IPVS patch(es) when I'm ready.

Regards

--
Julian Anastasov <ja@ssi.bg>

