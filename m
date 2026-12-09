Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850785;
	b=E8BBEfnaA+vLifCWt+U3JzXj46BxrhP9NGgFCO6XWOf+Qw3kANihu3WFSqZSBNOSDeUW
	 eZ0/ZC7IF+q4dqzcCmh95/sk9lPfm+08lVZ1pgGCnlh8yQEwnqHF4TGKKnstmJuVXipVJ
	 qoXOnkkOTfA3BwPoOBIhuoYekk8YzF7keJtKSN2vsGKFWa7U2+FWUueS1QMeJ0w0FkQw9
	 qNY11QUAb0fTN/BS4fa7tLfa36mR97SK/nC/aEWJKJe5v9XvYl+s0VMpXHz85DN4JfWM0
	 jJVbKvTF/okuo3x9trUlB1VPKzNhWe6Jhpsva1dJ36WUWEmahea/Ud9cQlWkpN5uWYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=efbvmO1XFUNt7KuAiFx8I7o/i/aLy72s0tmqIXzrplM=;
	b=wrAYGOxX5wiC6OffldqdMNzo3SHtwYn2qHBo6NQ0p2A6Ke4gqSy8CwyEJ1fIPehars8s
	 QOKAc6bwInKWrCRzBiRER48zEmdhNMcNLyDlzG3lNmV/Q1UGyWCzobLNBXqBOC6pDSUdq
	 eRYdV/v5EIbWYD4uBQoy9dZChH3Psw1eO/QJsPASLgteRso/DEpSZr/pxNSc4NADXnlY/
	 M6vRIlHverR51CYkOv3K6t06Xo78MAoE4SwN93ufqJ5FRGoZ2bmqe1A6fixlZweiDUJT0
	 XicFS6Zx2qEJfgQnSmZmScOVjUX7SiCCoJq806cImBVkEnr0UwKlVXvW9qCXZsYXsSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b="mUK3/xA3";
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C81A606A31A;
	Wed,  9 Dec 2026 21:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C81A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=mUK3/xA3
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id E6D65208D6;
	Wed, 09 Dec 2026 23:12:54 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=efbvmO1XFUNt7KuAiFx8I7o/i/aLy72s0tmqIXzrplM=; b=mUK3/xA3RmQn
	pXKhcimbE3zkCDdLMt7rgqMHzsO/a9ZWvbWsHUxb+WbJCl0PHToykIclyBDXiSRY
	FST5byZVRY2X1EFw9nGg5C1Z0vd5Y8lNjLDYatyTj5w7kgaFFggAAPNn4xBoYF4A
	cNoFLeT4ERYBJ7/uzOpEBMGG/nyTsjPT3/i27qmEXt3tpEE0b+JzWkFZjX6bYINT
	zJtd0GI+in9mx3tvcNyZVL7Zx3mr1kFDEQ07soiLlWjcV66l9hPxm1JHrBGFOZo0
	lVyNxHjW3aa/19qzQ8G5yPQlXWGawvUFH9TIWX0PZZ9D/YPksnyt9+EQQyE79TnS
	p2Xv4IUhANFyLEf/Yprdw+kg4Z7z3Ks7WSSMXwiUUMSxuTFSFF1pHW8fo2+w0NTx
	mhul+UidD1k7YsubzSqhVYNB/ZVSE9HY2H21P/HVkEDCy0eGbwth0AeLUM9cQFcx
	vB4oiElL+7vUYHG7z7gat5jT59zdQNqRkgrDEhCLsOmkMCuJKHzeHV3AzIRIgPeP
	kymneJUfCokfWI74mO+p8m751QIBSnsQwkcX0S4e8k9NKJGIoaOJL8OlMAHoVIO6
	Wi2SqreWqFY9BG2xY3+RrTyD2JpV80lWZP/Tj2p83xZTs1mQELfcOWSFyb3gqpPx
	bXE5U85ktUIi5GI0CRDvp9JEYmUPa04=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Wed, 09 Dec 2026 23:12:54 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 7C981600F6;
	Wed,  9 Dec 2026 23:12:54 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B9LChTw105086;
	Wed, 9 Dec 2026 23:12:43 +0200
Date: Wed, 9 Dec 2026 23:12:43 +0200 (EET)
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
In-Reply-To: <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com>
Message-ID: <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg> <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com>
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

On Wed, 9 Dec 2026, James Sawyer wrote:

> Hello Julian,
> 
> Thanks for the review. I checked the Sashiko points against net-next and
> agree they are valid, so v1 should not be applied as it is:
> 
> - ip_vs_in_icmp(): it records the router-reported MTU with
>   ipv4_update_pmtu() (ip_vs_core.c:1938) and reads it back with dst_mtu()
>   (:1948) to relay a correct Fragmentation Needed to the client. The
>   forwarding MTU would relay the device MTU instead. And because
>   mixed-family destinations are allowed (mixed_address_family_dests),
>   dst_cache can hold an rt6_info there, which ip_dst_mtu_maybe_forward()
>   would read as an rtable. I'll drop this hunk.

	We can still ensure the connection uses IPv4 destination:

	if (dest) {
		if (dest->af != AF_INET)
			goto ignore_tunnel;
		mtu = ip_dst_mtu_maybe_forward(, true);
	}

	This should be the common case.

> - Egress: every transmitter sets skb->ignore_df without marking the skb
>   as forwarded, so output still uses the learned PMTU. v1 moves the
>   rejection into fragmentation by the director, which is wrong for IPv6
>   and for DF IPv4, and costs CPU for GSO traffic.
> - Tunnel and IPsec routes: the learned PMTU there is real (the outer
>   header is ours), and ip6_dst_mtu_maybe_forward() would also skip the
>   xfrm-adjusted RTAX_MTU, as you noted for xfrm_mtu().

	Under CONFIG_XFRM we can check for dst->xfrm to decide if
to use dst_mtu when we have a xfrm route or ip6_dst_mtu_maybe_forward()
if not. This is for __ip_vs_get_out_rt_v6() and matters only for
IP_VS_RT_MODE_TUNNEL.

	For __ip_vs_get_out_rt() we do not use xfrm, so
ip_dst_mtu_maybe_forward() should work. Note that the function variant 
depends on the dest address family, so we can work on IPv6 packet while
accessing dst for AF_INET in __ip_vs_get_out_rt(). And the mixed-family
is only for TUNNEL modes.

> Proposed v2 shape, for your opinion before I respin:
>   a) keep ip_vs_in_icmp() and the tunnel paths on dst_mtu();
>   b) for NAT and DR only, use the forwarding MTU for the check AND mark
>      the skb forwarded (IPSKB_FORWARDED / IP6SKB_FORWARDED) so egress uses
>      the same MTU: no fragmentation by the director, and a real PMTU
>      problem is reported by the next router to the client.

	Yep, we should set the flag, so that correct mtu is selected.

> Alternatively, your rp_filter remark may be the better place: validate
> that an ICMP error arrived on the interface we would use to reach the
> quoted destination before creating the exception. That decision depends
> only on routing, not on socket lookup, so it does not reopen the
> side channel that 4c3499f79f8c and ac76cab50e89 closed. It would cover
> IPVS and ip_forward() together. I'm happy to take that to netdev as an
> RFC with Ido Cc'd if you think it is the right direction.

	The rp_filter check can help for IPVS DR and NAT if the real 
servers are on internal subnet, not for TUNNEL mode with peer
reachable via external interface. You can try it, except if we open the
door the attackers to learn the internal subnets.

Regards

--
Julian Anastasov <ja@ssi.bg>

