Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587244;
	b=fPb5ou+GP8+2vT+cBr44l3H9cA32pHFjeIIjn4b3xlbn+G3vMgmfdSIi9hG+MsbTDaM6
	 0bGfYEv7pd3gR0dThs+0y107tjq/RTgy8dyTf1dyCA6iqG+eUIVx+I19ZPri0lBj/iNXG
	 itwkRe6s6MmNWefWF1XA/yDMjmXs1f73nOR4lRIyaW97Zd09LkBfHiv883tSdZf2L4WHM
	 /GQ2eg2+qP+DPRbdTU5CLMX1Oqwh9Nk7F5r69abbUJTNFLeqeahvqAp0l68R1N/eocvWY
	 vy5ShPk7TjDZkSig1C82Ia/bxAgDwf6GjGvgvpvRfdGSqBcei2Db3lNZR3ceZyc4odw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=kPaU5MsDFxDpTeKtgJMPNq6IDZUy77Y3qjLcmdlJA0g=;
	b=NyJKQ3TK5ssx8LApfT1I2t1/z+9ODigyRnJr2WQU/DdhP6FzyG7E9zO+H2IULbKv1ubz
	 Y1ntNhgSUwy38+fWNNF44GMVpyBMqR6w2Z8Z0yd7amdCVjaX1844FC3G00BKByJRfsGvt
	 0v1UIuucBgpAyrnxYRIQTCnnfjQxU7fn39lwcQmQWOYnfqjEOLfuc+Zz5GlCnYK0VSNWa
	 HN0xTnw6ji5E4oGb7K0YLM30YADbKuxOi2sPbLosAh/3elmmA1e3Ei9x3hx3IcEegokVm
	 TYpz/c5/Gp7Y/7iE48Nf0ak/92aAFvTNITu+cOJzSTxSVXA8eUt9cs0LOKdgJZaaWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=7tI9SD7E;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E26606A31F;
	Sun,  6 Dec 2026 20:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=7tI9SD7E
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 1DC5520FD4;
	Sun, 06 Dec 2026 22:00:33 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=kPaU5MsDFxDpTeKtgJMPNq6IDZUy77Y3qjLcmdlJA0g=; b=7tI9SD7EKJ0M
	h+k9My3b81hW4BldhT2sjUZ53/L4noaXlEw/ZOCJadXAs2Jw/uLt7aw6Tb8b65sf
	s0m4LT29iZkW7w6PZ2PqAQOaxs/qN3Wpp2uNqZUlMo9RmPdVXjUPqHwB05ZQBUp2
	A+0J/CXu8BxiwEy624DSFHctT4DCmQfS2vKB1PnIGSguMQHnLyKh9neC6/VAAvKx
	+tR/yRWq5RQH1eFHGK/RrYATl3FwwbMAXYLl8AcXjxpyMFsiV+BW0y8rkHeJxBdJ
	dG5CJpDzdZn68LExO/CmKxZFEkaCt01/fHs7AhB4dzgpSdY4ycjA85JdzIOO+hR8
	lXiskS+pPL/6LCO1qzzuO4U9NRbb05X0lXyq2srHXMa0FRmfb32OB8ot55XWFCc5
	4gOY8e6rb3I+wBRuUsPz0oVFTpFAJZ7MkhOwPrEpWkTCTYbFLEUHvuCEbdybttJX
	cJ9MSVKo2kXInSGh04T6JhcHb3Xv+JM/IqoHAyRw5DyStaae9k+GYq1DgqXXsvJb
	KWQnULV/WyzQuVvza1z2N8P/7lrYGJ2xIa9BTfM9oEFdgSQcgA7aN0QudNkb8Rg5
	84uyRpBpEn5NgTxQiB7eRTLqQ/rJYh0q9qwbh5rMHHatjfSjSWd4TOkntLftV0gO
	9IuDGZflGizXEz5mpH+lYdY1NcoxkJM=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Sun, 06 Dec 2026 22:00:32 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 8235D6087C;
	Sun,  6 Dec 2026 22:00:32 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B6K0KHb087366;
	Sun, 6 Dec 2026 22:00:21 +0200
Date: Sun, 6 Dec 2026 22:00:20 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <james@jamessawyer.co.uk>
cc: Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
        lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org,
        coreteam@netfilter.org
Subject: Re: [PATCH nf-next] ipvs: use the forwarding path MTU for forwarded
 packets
In-Reply-To: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk>
Message-ID: <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk>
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


	Hello,

On Fri, 4 Dec 2026, James Sawyer via B4 Relay wrote:

> From: James Sawyer <james@jamessawyer.co.uk>
> 
> IPVS checks the MTU toward the real server with dst_mtu(), which returns
> a path MTU learned from ICMP. Any host that can send ICMP to the
> director can create such an exception: udp_err() and udpv6_err() create
> it before socket matching (4c3499f79f8c, ac76cab50e89), and for IPv4 an
> ICMP quoting an Echo Reply did the same before that. One forged
> "fragmentation needed" or "packet too big" quoting a made-up UDP
> datagram to a real server's address makes ensure_mtu_is_adequate()
> reject clients' DF packets above the forged value. The real server may
> be on a directly connected network, because the ICMP does not have to
> come from the path to it.
> 
> Use ip_dst_mtu_maybe_forward(dst, true) and
> ip6_dst_mtu_maybe_forward(dst, true) instead, as the MTU checks in
> ip_forward() and ip6_forward() do, for all forwarding methods. A learned
> PMTU is then ignored by the check unless net.ipv4.ip_forward_use_pmtu is
> set or the route MTU is locked, and a real PMTU problem is reported by
> the next router on the path. For IPv6 the check also ignores an
> unlocked route MTU, as the ip6_forward() check does; "mtu lock" keeps
> one.
> 
> The learned PMTU and an unlocked IPv6 route MTU still apply on output.
> IPVS sets ignore_df, so a packet that passes the check but is larger
> than that MTU is now fragmented by the director instead of rejected.
> This includes IPv4 packets with DF set.
> 
> Tested on 7.0 with the director in NAT and in IPIP mode, client on the
> director's LAN, real server behind a router, DF UDP to the VIP:
> 
>   NAT, forged MTU 1000 (IPv4) / 1300 (IPv6): 0/3 before, 3/3 after
>     (fragmented by the director)
>   IPIP, forged MTU 1000: 0/6 before, 6/6 after (outer packet fragmented)
>   IPv4 route "mtu 1100", IPv6 route "mtu lock 1300": still enforced
>   IPv6 route "mtu 1300" (unlocked): no longer enforced, packets above it
>     are fragmented
> 
> A forged IPv4 value below min_pmtu is stored as a locked exception and
> is still honoured after this change. The separate netdev patch "ipv4: do
> not trust ICMP-locked PMTU while forwarding" closes that case for both
> ip_forward() and IPVS.
> 
> This was found and tested with the help of an AI coding assistant
> (Claude). The measurements ran on the author's lab machines.
> 
> Suggested-by: Julian Anastasov <ja@ssi.bg>
> Link: https://lore.kernel.org/all/085110d4-7f27-7105-ce7a-86c807123bd6@ssi.bg/
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

	Sashiko has some valid concerns:

https://sashiko.dev/#/patchset/20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5%40jamessawyer.co.uk

	Note that xfrm_mtu(), used by IPVS for IPv6 only,
calls internally dst_mtu.

> ---
> The change you suggested in the thread linked above.
> 
> On rp_filter: with rp_filter=1 on the director, the forged ICMP still
> sets the exception. The check applies to the ICMP's own source, and
> here that is the sender's real, routable address.

	What I mean is icmp_socket_deliver() pulls the embedded
IP header without doing rp_filter validation for the embedded
addresses before calling udp_err(). Now that the socket search
is not used to validate the embedded addresses, the route cache
is open to poisoning the internal addresses...

> 
> Packets that now pass the check are fragmented by the director when the
> learned PMTU is lower, because of ignore_df. Plain ip_forward() on the
> same director sent them whole, because IPSKB_FORWARDED makes
> ip_skb_dst_mtu() use the forwarding MTU on output too. If you prefer
> that for IPVS, I can look at it.
> 
> With IPIP and a real 1400-byte link behind the director, clients were
> told 1380 before, by the MTU check once the director had learned the
> PMTU. After the change they kept sending 1450-byte DF datagrams, and
> the director fragmented the outer packets. A route MTU on the director
> gives the old result. The ip_vs_core.c hunk made no difference to what
> the client was sent in this test, so it is build-tested only (W=1, no
> new warnings). DR and the GUE and GRE tunnels are not tested.
> 
> I used nf-next because this changes behaviour for tunnels and for
> unlocked IPv6 route MTUs. I can resend for nf if you prefer.
> ---
>  net/netfilter/ipvs/ip_vs_core.c |  3 ++-
>  net/netfilter/ipvs/ip_vs_xmit.c | 10 ++++++----
>  2 files changed, 8 insertions(+), 5 deletions(-)
> 
> diff --git a/net/netfilter/ipvs/ip_vs_core.c b/net/netfilter/ipvs/ip_vs_core.c
> index f3eb72e95024..d8985a7ab4c3 100644
> --- a/net/netfilter/ipvs/ip_vs_core.c
> +++ b/net/netfilter/ipvs/ip_vs_core.c
> @@ -1945,7 +1945,8 @@ ip_vs_in_icmp(struct netns_ipvs *ipvs, struct sk_buff *skb, int *related,
>  
>  				dest_dst = rcu_dereference(dest->dest_dst);
>  				if (dest_dst)
> -					mtu = dst_mtu(dest_dst->dst_cache);
> +					mtu = ip_dst_mtu_maybe_forward(dest_dst->dst_cache,
> +								       true);
>  			}
>  			if (mtu > 68 + hlen_ipip + ulen)
>  				mtu -= hlen_ipip + ulen;
> diff --git a/net/netfilter/ipvs/ip_vs_xmit.c b/net/netfilter/ipvs/ip_vs_xmit.c
> index ebc6b697ae51..c6c75c9799a2 100644
> --- a/net/netfilter/ipvs/ip_vs_xmit.c
> +++ b/net/netfilter/ipvs/ip_vs_xmit.c
> @@ -395,9 +395,10 @@ __ip_vs_get_out_rt(struct netns_ipvs *ipvs, int skb_af, struct sk_buff *skb,
>  		goto err_put;
>  
>  	if (likely(!(rt_mode & IP_VS_RT_MODE_TUNNEL))) {
> -		mtu = dst_mtu(&rt->dst);
> +		mtu = ip_dst_mtu_maybe_forward(&rt->dst, true);
>  	} else {
> -		mtu = dst_mtu(&rt->dst) - sizeof(struct iphdr);
> +		mtu = ip_dst_mtu_maybe_forward(&rt->dst, true) -
> +		      sizeof(struct iphdr);
>  		if (!dest)
>  			goto err_put;
>  		if (dest->tun_type == IP_VS_CONN_F_TUNNEL_TYPE_GUE) {
> @@ -573,9 +574,10 @@ __ip_vs_get_out_rt_v6(struct netns_ipvs *ipvs, int skb_af, struct sk_buff *skb,
>  
>  	/* MTU checking */
>  	if (likely(!(rt_mode & IP_VS_RT_MODE_TUNNEL)))
> -		mtu = dst_mtu(&rt->dst);
> +		mtu = ip6_dst_mtu_maybe_forward(&rt->dst, true);
>  	else {
> -		mtu = dst_mtu(&rt->dst) - sizeof(struct ipv6hdr);
> +		mtu = ip6_dst_mtu_maybe_forward(&rt->dst, true) -
> +		      sizeof(struct ipv6hdr);
>  		if (!dest)
>  			goto err_put;
>  		if (dest->tun_type == IP_VS_CONN_F_TUNNEL_TYPE_GUE) {
> 
> ---
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> change-id: 20261204-ipvs-forwarding-mtu-412810cdcf2b
> 
> Best regards,
> --  
> James Sawyer <james@jamessawyer.co.uk>

Regards

--
Julian Anastasov <ja@ssi.bg>

