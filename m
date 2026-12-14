Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283656;
	b=pzNpYgkx6onb96clqwQhtIvBvuUR9FeVfD1K7tmFiYluUpHXHNjwNvchDThQKXGmv0+R
	 lHODXdWNDiKBjyZr9ZyjV5/0eD4bVfSDG80ZWSKqR/H5cIIkgV+TAOt8cE4585S9sXvoX
	 U2cqZTDRHVT86gHUjFPS+2rF3VE0Fl4q+k4mRfnOsDvBJz7s+E0Q1+jJMOTYG+BIIEh6r
	 SferazdXBVhWUQka8az5uLkCI1JBdcqI+LdThmGy4GA0FUpqlSFpZL1CGhia73YnGq00K
	 Sf8Yv8m7rly5E9Tc9v9r0XErTXVvcsfsfMDEk5dVg+aBiBRM93QQPOXhv+BDW71xFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=FLGDMq1XGgefNu8ogwck1jVyxyAtE52H2YwKb2bJC90=;
	b=nnn4SPzRF60r5thsHZcLE3BNTEwSrHWUx9eCgfWi6TsdHsKpD6DqmzphebAhyMDVv2jO
	 06WRK4Gg6GETJV7dikns0aSZO6slYxb2ZRmzFsNx+pFFBjkDs+7prBPtBNjhn5GL3sNN5
	 2ildsS/pO5N+KlMt/hxhIEbfHa6XcomNPdkIvpOPPZy/Z8J+PMLFYFMV7eGJOfc1+AD35
	 UHwdeMS40X2rz+s3yEufmfDLVITViC3jTWvzCdQM2fd97Lw+l9DtLU/6ruhZL17fXX6ML
	 n6ETyg7dgqiPEw5s/WI6n9RF9tQ0tcx9L9WrJ/6/rvfc9ge2m/CuTsQOq9+3yvjmuNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=VhX0zTDR;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B606B606A32E;
	Mon, 14 Dec 2026 21:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B606B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=VhX0zTDR
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 0CE4720F8C;
	Mon, 14 Dec 2026 23:27:32 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=FLGDMq1XGgefNu8ogwck1jVyxyAtE52H2YwKb2bJC90=; b=VhX0zTDRE4jE
	PeMKJuFtrYMPWvt4i5mLYhPI2uhwp660+s+soGwmKh+s4zNkzg/VoxD98iu4dxWL
	wEDq9qWSdNEQ9LpOy5OC7Nnx+Ml9umBzvIltqiWcRNH+5I9Dck7Y8lZ5QPg5VKVE
	gb0hTTcP8S7PEIDFLHoj8RqpjrNTP8bvdV+80PbdJufCw0IRUkP+QIlRsb5SRG+m
	QxPSHJZ678cXxGzLKb1ewuEb6yVQ6GAyvpeNYggAbSVAKIWdMY/9BnT6NC9sbBtd
	C9S8csILz+PXIgrKuo+IdLsID4dYDbvag4jH2BN6j9oEYfkom+MfPmZ/mNeqjlpK
	4V13cXqlmuzXM2BxVLtFHEtzVjULoGgx7Szms3zaHFTDsYGmR25FwQ4kMqaGtybn
	lCQItIubSu95ZgIXMvtlU48hC61AAZD/3uDUkv9rs7sIUB/i5TUdyyFhBRO7fCY/
	5CBUqVCz8/W+f0tREvzgrmQVsFFTj+dSTiPsnv2OIeaY8+FamBiSJqaPU0Kqf6sX
	6H765q0mTo/NI0Ww4Sv5pmu2jmwDvZh69v47W9QkL04YLUQjo8g46K/VLGtnxrb9
	DxJ8PR04ieKRBYRJj+HdGHL8Gx4ZccC+KymN3xlq6xa8NDcCCIgUJmHHUy6WQjaF
	ASTgTgX/04WH3xr6mU4za2RY6pjboYo=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Mon, 14 Dec 2026 23:27:31 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 6E2AD60A46;
	Mon, 14 Dec 2026 23:27:31 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BELRTkh114353;
	Mon, 14 Dec 2026 23:27:29 +0200
Date: Mon, 14 Dec 2026 23:27:29 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <jamessawyer@protonmail.com>
cc: James Sawyer <james@jamessawyer.co.uk>, David Ahern <dsahern@kernel.org>,
        Ido Schimmel <idosch@nvidia.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
        lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates
 for local routes
In-Reply-To: <1KbisKAd2uOBP9U5On8tBgTxhlbvcdom-2qwzVmL2-EGjeKm4BvNiO8e7KYsDHUHT0pMvGeSC89QnXgjvhETAwl1RgsYBr_EkTJTd_W4dJI=@protonmail.com>
Message-ID: <ea612267-7b71-7b19-1f73-1e7a837ed7a5@ssi.bg>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk> <9c594deb-86c2-bbb4-67c4-8e6a87a7dd07@ssi.bg> <1KbisKAd2uOBP9U5On8tBgTxhlbvcdom-2qwzVmL2-EGjeKm4BvNiO8e7KYsDHUHT0pMvGeSC89QnXgjvhETAwl1RgsYBr_EkTJTd_W4dJI=@protonmail.com>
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
> > For the remaining dsts they will get ICMP messages sent
> > from ensure_mtu_is_adequate(), so ip6_update_pmtu() still can be
> > called by udpv6_err_update_exception():
> 
> You're right, and thanks for the pointer. I reproduced it on net-next
> 71a58f7ebc7c with your "ipvs: pass correct sk to update_pmtu and on
> tunneling" v6 applied: an unconnected UDP local client sends 1400-byte
> DONTFRAG datagrams to a VIP that IPVS tunnels to a real server with a
> 1360-byte tunnel MTU. Without 2/2, the Packet Too Big from
> ensure_mtu_is_adequate() puts "mtu 1360" on the VIP route and the
> client's second send fails with EMSGSIZE. With 2/2 no exception is
> created and the second send goes out at 1400 again. IPv4 still worked
> with 1/2, but only because udp_err() also calls ipv4_sk_update_pmtu(),
> which 1/2 did not change.
> 
> That exposed a hole in 1/2. A forged error whose quoted source port
> matches any unconnected UDP socket on the host (0.0.0.0:5353 in my test)
> still puts "mtu 600" on 127.0.0.1 through ipv4_sk_update_pmtu().
> 
> For v2 I would accept an update on a local route only when the ICMP
> error arrived on a loopback device. The check would go in
> ipv4_update_pmtu(), __ipv4_sk_update_pmtu(), ipv4_sk_update_pmtu() and
> ip6_update_pmtu(), which ip6_sk_update_pmtu() also calls. Errors the
> host generates for itself, including the ones from IPVS, are delivered
> on lo. An error from another host cannot be about a packet to a local
> address, because such a packet never leaves the host:
> 
> static bool ip6_rt_pmtu_ignore_local(const struct dst_entry *dst,
> 				     const struct sk_buff *skb)
> {
> 	return (dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL) &&
> 	       !(skb->dev->flags & IFF_LOOPBACK);
> }
> 
> and the same with rt->rt_type == RTN_LOCAL for IPv4.
> 
> Tested in network namespaces on net-next 71a58f7ebc7c plus your v6,
> with KASAN, comparing the base kernel, + v1 and + v2:
> 
>   IPVS local client, unconnected UDP, IPv4  learns 1380 on all three
>   IPVS local client, unconnected UDP, IPv6  learns 1360 on base and v2;
>                                             never learns with v1
>   forged error via the UDP socket path,     mtu 600 on base and v1;
>   quoting 127.0.0.1                         none with v2
>   forged errors quoting 127.0.0.1, a VIP    exception on base;
>   on lo, or an own IPv6 address             none with v1 and v2
>   forged errors quoting a remote address    exception on all three
>   IPVS TCP local client over IPIP           works on all three
> 
> KASAN, lockdep and WARN reported nothing.
> 
> One case I have not tested is VRF. As far as I can tell, an error that
> the host generates for itself inside a VRF is delivered on the VRF
> device rather than lo, so with v2 an IPVS local client in a VRF would
> no longer get these updates. Is that a setup IPVS needs to support?

	Not sure.

> If this direction looks right to you, I'll send it as v2.

	Sounds good...

Regards

--
Julian Anastasov <ja@ssi.bg>

