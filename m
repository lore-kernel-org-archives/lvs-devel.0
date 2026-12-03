Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331819;
	b=TOH2mSbniCwQwJqDgdlQz9oKh2iFs7gNu1iPL9dLfwlUTKxaLF5DMkVfPAH/n5TglluR
	 VIWFHg2nw2neIuu7jU8wSjSzYL1cmIt50Y1lUzRHAwHjY0PjGoVMaweo/TLFeLDng3lGA
	 zc8akN0MVLaHydamN6btcxxoCu/gNYU2f6p3GKO8KrsRPz7K/l0It1kp3QOAF1DvN+xvi
	 t5rWxw0+KPzt3lLbIumlxFfJTIF7KEl7i0uPPoNBEdFugP9zws+M8BiBdMtwaAMBkWicj
	 daSuY4rRCNahWh/8hUWt1sXEKPvyfLC0BaYvnSfg0F+B8Aw5kGcm8B+cDbKro1+b/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=Y2D7EeX4yqa5II8LzA75p1o5PL8jY8E+HVXssXg+soA=;
	b=nYa7ufhYJWd08I8uwrOHaUDCZegwCpdSYK4l+0AMyNQQI8bLBu4OBHCvBTbM4ftJcVRd
	 LKgs3/m2gcagtgDpQH9B1zsK8Bw0qqhtWnMQbKk2yMsN+eK4UJhtbzQvmHr/wB6mfvssc
	 2notv67fKacIxhDy+G+fYjvvYGuF+KvU/I6Mkgw8cvn9ZzyURmsc+rzEwRCn30gSo7cqi
	 JNrqldLe0ySKUdcXwLS7EHsteN3p4eHV3ZoM1dM5UbxZznM6NvPVR/yqfvo9vt/oAxljl
	 nszs3hBUBvG0vYJsxplcM52UJOC1rbfsi1+DOPXjIV9qt2sTZT6ViH04lI4R80OLoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=tVqaIr+x;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FE9606A322;
	Thu,  3 Dec 2026 21:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=tVqaIr+x
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id CAB7E21CCF;
	Thu, 03 Dec 2026 23:03:29 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=Y2D7EeX4yqa5II8LzA75p1o5PL8jY8E+HVXssXg+soA=; b=tVqaIr+x4lhF
	l8lVxe94ciHwiDM9sVnEUovgliG8Vr/CTyUSib5UlO8L4DAfj9FtrSKgD530vNeW
	jFz85cJjwY6wFIQFx1zECbMjbrxj2EK3RfprNgg/sZQDaVcgfUqJbqjjjGsbFRw4
	KnpIDpgVDjGGvH681AqhvPFUbYWV3Dj3bZIgXIknJHwdXCFBFgv0QVhciCQg6Jiu
	J1lQJGmswHIrG+vPkqtKqJi686ke5QPd+sdUY9f8UM3bzORGEoIM78M0Hk6CHXlJ
	uFtHZp9EDGqFWW4C4AQY/lB1sm/Sw1F3vSv7fYo3qcwGASzBM7gp31lhRC6JLr8F
	htj7IMskQYNn/dFrOC7rms4FFXcSk5rWSPNVUDEvj+HGEGa4de+1bo5Vx0YG+nhl
	e+8PyQFT3PjcMl2ihaZ2N+yILIcR3kAy6y5atyClxapUiakF30tMe3yD5rGewih9
	jxBAiKONrgt7C0+RimG28s4CVo5erhyPet6KAA4nSYRks89oK+iStysBYM7TvXox
	NHytCwCbtnPNHJIdfnMh//EkZf+UifD66lOTqHJMFjxDAVwgc023TVZL25XKGIHW
	6J2zCoZphhhSrCnTz1xZRrFhor6AohxLBEyNe3R0jHAVJmc/4jeOGwi3ivYirOLK
	Xqxunr/jBnxZq9e671aipVVl9Ttut+I=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Thu, 03 Dec 2026 23:03:29 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 380E16010C;
	Thu,  3 Dec 2026 23:03:29 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B3L3Iag087182;
	Thu, 3 Dec 2026 23:03:19 +0200
Date: Thu, 3 Dec 2026 23:03:18 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <jamessawyer@outlook.com>
cc: Simon Horman <horms@verge.net.au>,
        "lvs-devel@vger.kernel.org" <lvs-devel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: IPVS: forwarded service traffic honours a forged (unlocked) ICMP
 path MTU
In-Reply-To: <DU4P194MB2971564ED6D50F3D437B05B2A74B2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Message-ID: <ef76e7e5-9040-bd0e-3d26-58dde98f6232@ssi.bg>
References: <DU4P194MB2971564ED6D50F3D437B05B2A74B2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

On Thu, 3 Dec 2026, James Sawyer wrote:

> Hello,
> 
> A behaviour question about IPVS and ICMP path-MTU, with a lab measurement. I think IPVS
> forwards service traffic using non-forwarding MTU semantics, so an off-path host can shrink
> or black-hole a virtual service's traffic with one forged ICMP. I'd like your view on whether
> this should follow the forwarding path's anti-spoofing stance.
> 
> Background
> 
> Since f87c10a8aa1e ("ipv4: introduce ip_dst_mtu_maybe_forward and protect forwarding path
> against pmtu spoofing"), the IPv4 forwarding path ignores an ICMP-learned path MTU
> (net.ipv4.ip_forward_use_pmtu=0 by default), because it can be forged, and honours only a
> locked route MTU. ip_dst_mtu_maybe_forward(dst, true) implements that for ip_forward().
> 
> IPVS reads the MTU through dst_mtu() in ip_vs_xmit.c (for example __ip_vs_get_out_rt(),
> and ensure_mtu_is_adequate()). dst_mtu() -> ipv4_mtu() -> ip_dst_mtu_maybe_forward(dst,
> false) (net/ipv4/route.c), i.e. the non-forwarding case, which returns the learned rt_pmtu
> regardless of the lock. So for traffic an IPVS director forwards to a real server, a learned
> (and forgeable) PMTU is trusted, which the ordinary forward path would ignore.

	The real server IPs for NAT and DR forwarding are usually
on LAN (no PMTU discovery to real servers), so a locked value should
work, only the TUN real servers can be outside and the actual PMTU is
helpful.

> Measured (kernel 7.0.0-43-generic, network namespaces)
> 
> Director r1 in NAT mode, virtual service on r1, real server behind a second router; an
> off-path host that can reach r1's public address but has no route to the inside client.
> One ICMP type 3 code 4 to r1, from the attacker's own address, quoting a UDP datagram
> r1 -> real-server:443 with next-hop MTU 1000 (an ordinary, UNLOCKED value):

	You mention inside client, is "r1 -> real-server:443" an UDP
client connection (r1 used as client address) or an UDP tunnel (real
server in IPIP+UDP+GUE mode)? Or we should read above "inside client" as 
"inside real server"?

	If it is a client connection in ip_vs_in_icmp() the 'tunnel' var 
will be false and we do not call ipv4_update_pmtu(). We simply forward
the ICMP to the real server.

	IPVS calls ipv4_update_pmtu() only if ICMP comes from
the real server IP (embedded address) which is configured as
tunnel peer, as returned by ip_vs_find_tunnel(). And such
ICMP can be forged. Here the admins should know better what
to do, they can probably filter such messages in firewall
when they are sure the MTU is not reduced from some router
before the real server.

	Commit f87c10a8aa1e mentions that the tunnels ignore the
IPSKB_FORWARDED flag and as we see in tnl_update_pmtu() they use
dst_mtu() for PMTU.

	So, there is no other option that IPVS will alter the
dst mtu except if tunnel is used. If all MTUs to the real server
are 1500, IPVS will simply reduce this MTU in __ip_vs_get_out_rt():
mtu = dst_mtu(&rt->dst) - sizeof(struct iphdr) or more depending on
the tunnel type. So, there is no need to use in director routes to
real server that specify mtu, except if some router reduces the
path MTU.

> 
>   - r1 route to the real server: "mtu 1000" (unlocked).

	But who reduced the dst mtu to 1000 if NAT is used?
It is possible in IPVS only if TUN is used. Is it reduced outside IPVS?
May be I'm missing something...

>   - A client's 1200-byte UDP datagrams with DF through the virtual service: 0 of 3 delivered;
>     the director returns fragmentation-needed. Non-DF traffic is delivered. 2 of 2 runs.

	So, PMTU 1000 is active

>   - A forged value below net.ipv4.route.min_pmtu (551 -> stored locked 552) does the same;
>     with net.ipv4.route.min_pmtu=68 the value is stored unlocked and the effect persists,
>     which shows it is the learned value, not the lock, that IPVS is acting on.
> 
> So unlike ip_forward(), IPVS acts on an unlocked forged PMTU, not only on the locked
> sub-min_pmtu case. The gate is only that the director accept the unsolicited ICMP on its
> input path (the default on many setups).
> 
> Question / suggested direction
> 
> Should IPVS treat the packets it forwards with the forwarding path's MTU semantics, i.e.
> ignore an unlocked ICMP-learned PMTU the way ip_dst_mtu_maybe_forward(dst, true) does, and
> honour only a locked route MTU? I have not sent a patch because the MTU value in
> ip_vs_xmit.c is used both to emit fragmentation-needed and to decide fragmentation, and the
> right change is your call. I'm happy to prepare and test one in whatever direction you prefer.
> 
> Related: a forwarding-path fix for the locked sub-min_pmtu case is on netdev:
> https://lore.kernel.org/netdev/20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk
> The netfilter flowtable uses ip_dst_mtu_maybe_forward(dst, true) and is covered by it; IPVS,
> using dst_mtu() directly, is not.
> 
> This was found with AI assistance; the measurements were run in my own lab and checked
> against the logs. A reproducer is available on request and is not being published.
> 
> James Sawyer

Regards

--
Julian Anastasov <ja@ssi.bg>

