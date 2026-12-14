Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245178;
	b=QFLw2G9sCq5r8NLFewUTlIpBmuk89leHs0KVzDRUxndh2d4LPB3iK/IqAY8y6U/Ih4eL
	 tQdhQkeJpEWweNIhlZ4cwXyxsFdSRKFuVBpQjieYz/+AtUEV0cYubOZzQnrYRV9KYY348
	 EU0u6rsTo1m8vzibW3wDnDnkP8krYJcxSSt4u5PIh2D+1Z1+ixD7m1tLFe0DFt+sfSy+X
	 uyx1YA13z48TqfA6V1XYi/NHMjXFv3XAQyiYwJTNdjgNcW0IWWRx/YCV4WGBjXLPw0cGA
	 c9CF9K59DNwtCM8P+GY7fdeg3PbdAqE4FzCc3eDZoOCeh/OyttGzrDCRTrIA/UB24Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245178;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bPzaGBFBfqXjom6W+3B3HOeQkQmKgKKbYPZkMb29KgM=;
	b=KyrXzz6Za8tDmvsLNNl8M4gJJKNQUb/azhOaDLZWlksUsZZW07sk500c/VChbuC18V+b
	 ew1pToEd0EtTqyZYhISD4/RHCx3vWXD/e9o8B6IgM7DpKfYkCxTNvvFN6NvciF4deCgsx
	 wfYTdVwSwQz2DecYWWkPrIlD6rKiyelMW7PdIfIsdNhlBTcThKCb9Tv3viEOpMvWvM5kZ
	 srEQOeQbb8oOjHieHVgArAzs1fmn292U2VxMa1zHapa3OvzbCE5uRNuNKcpmJxoSXqKZU
	 ggVvehjsRAiULGEJCINOjti9a9j6vPLyZz0ev1t9AmpE7ZHzbxqk6iLTMEUjdo0cIwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="KhSn/jOZ";
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F09660A260F;
	Mon, 14 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F09660A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KhSn/jOZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797245174; x=1797504374;
	bh=bPzaGBFBfqXjom6W+3B3HOeQkQmKgKKbYPZkMb29KgM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KhSn/jOZ0jTJoyr22CHAzj0nEm+jNwbRrCWSdHFduCbvyWHEx3wrkn9OHlM7gUc7C
	 kUPWyzwMgBkDvWjsJVIdH85c8BVyi7E0OpzsVqX0BlPHv79DqzKps8IpCGoCZHBhg0
	 jzwSvbjEUEFK44qHxijngnzO7V276m2daIBOmCmgPFAQ54pUg2m+fM71/4JRswsuZe
	 Gvvu6w98pnRFBihNVi9Gye40XkEqcKocKOcmsvt1sEmpAomSgHaQ2b3gD0qRODQFA8
	 8T8jUzgdPMPaC2XqaUFa3KO7G86XKMaCJStxaCgJ0T61s3Lw67gu2Onj120qSm3LO2
	 g1rxavUrttU4A==
Date: Mon, 14 Dec 2026 10:46:06 +0000
To: Julian Anastasov <ja@ssi.bg>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH nf-next] ipvs: use the forwarding path MTU for forwarded packets
Message-ID: <KH7C9O0oFuHqQNi2sIgI1H2AXmRKnSfdlXXi8RnpIOrLhFG4q2ID6o1P47BNVukevd-xQ9cfL5HObpjBb_Swce3cnB4kIyy7nVQQBSmfq7U=@protonmail.com>
In-Reply-To: <4431e955-630e-3463-f9b4-09838f3f8c4d@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg> <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com> <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg> <iiUcJ8R98oat71GqiuPE0x7yI4D1VeU8mdjyeKtHRb1omnHvlTl9IaKR4xxE9x3M0WE0lnBCT650NnEkCr-GQESnJz7zxSZ56DeGrBetEO8=@protonmail.com> <4431e955-630e-3463-f9b4-09838f3f8c4d@ssi.bg>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 1743db46fb754f6a71ce834dece510f531093ced
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Julian,

On Fri, 11 Dec 2026, Julian Anastasov wrote:
> No, we should keep the ignore_df. We already have MTU checks
> for the original packet and send ICMP error. With your patch we will
> have correct MTU check for forwarding. Later, NAT or other hooks
> can modify the payload and exceed the PMTU, even the wrong (for
> forwarding) dst_mtu() value in __ip6_finish_output()->ip6_skb_dst_mtu()
> and ip6_fragment()->ip6_skb_dst_mtu(). As we mangle and can create
> expectations, we do not want to drop. May be we should set IP6SKB_FORWARD=
ED
> in ip6_forward()/IPVS and check it in ip6_skb_dst_mtu() instead?
> This will match IPv4.

Agreed, ignore_df stays. I have v2 as two patches on net-next plus your
"ipvs: pass correct sk to update_pmtu and on tunneling":

1/2 ipv6: set IP6SKB_FORWARDED in ip6_forward() and use the forwarding
    MTU in ip6_skb_dst_mtu() when it is set:

=09} else if ((IP6CB(skb)->flags & IP6SKB_FORWARDED) && !dst_xfrm(dst)) {
=09=09mtu =3D ip6_dst_mtu_maybe_forward(dst, true);
=09} else {
=09=09mtu =3D dst_mtu(dst);
=09}

    ip6_skb_dst_mtu() moves below ip6_dst_mtu_maybe_forward(). The xfrm
    case is excluded because __xfrm6_output() calls ip6_skb_dst_mtu() on
    the bundle before xfrm_output() clears IP6CB, and the forwarding MTU
    of the bundle has no IPsec overhead in it.

2/2 ipvs: v1, plus:
  - NAT/DR set IPSKB_FORWARDED / IP6SKB_FORWARDED.
  - Local clients (NF_INET_LOCAL_OUT) keep dst_mtu(), as before v1, so
    that maybe_update_pmtu() still passes the learned PMTU to the socket.
  - Tunnels: only the inner check uses the forwarding MTU. The outer
    header is not marked, like an IP tunnel device, so a learned PMTU
    still applies to it and IPVS fragments the outer packet. I did this
    because ip_vs_in_icmp_v6() does not relay a PTB from the tunnel path,
    so for IPv6 fragmenting the outer packet is the only thing that keeps
    the tunnel working when the path MTU really is lower.
  - IPv6 xfrm dst keeps dst_mtu(), as you suggested.
  - ip_vs_in_icmp(): AF_INET check, and relay
    min(max(reported, ip_rt_min_pmtu), ip_dst_mtu_maybe_forward()).

Tested on net-next (82560a7ce5dd) + your patch, KASAN, in network
namespaces: base, base + 1/2, base + 1/2 + 2/2. The attacker is on
another subnet and sends one ICMP quoting a made-up UDP datagram from the
director to the real server. Client packets are DF UDP:

                                      base       +1/2       +1/2+2/2
  plain IPv6 router, PTB 1280         PTB 1280   3/3        3/3
  IPv6 router -> ESP tunnel, 1440     PTB 1422   PTB 1422   PTB 1422
  NAT v4 forged 1000 / v6 1300        rejected   rejected   3/3, no frags
  DR v4 forged 1000 / v6 1300 (*)     rejected   rejected   3/3
  TUN v4 forged 1000                  rejected   rejected   3/3, outer frag
  TUN v6 forged 1380                  PTB 1340   PTB 1340   3/3, outer frag
  TUN v4 real 1400 hop                relays 1480, then 1380  relays 1380
  route "mtu 1100" (v4), "mtu lock 1300" (v6), real lower link
  behind the director, local clients  unchanged in all three
  KASAN reports                       0          0          0

(*) For DR v4 only when the ICMP arrives before IPVS has cached the
route to the real server. With a cached route the base kernel ignored a
later exception (ip route get showed "cache expires 598sec mtu 1000",
but 1200-byte packets still went through), so the cached dest_dst does
not see a new exception for an on-link destination. I have not looked
further at why.

Two things from these tests:

1. With a forged PTB below 1320, IPv6 TUN currently drops every client
   packet without an error: the tunnel MTU drops below IPV6_MIN_MTU and
   __ip_vs_get_out_rt_v6() goes to err_put. 2/2 fixes this for forwarded
   packets, because the forwarding MTU is used.

2. 1/2 changes one thing for plain IPv6 routers. An unlocked route MTU
   ("ip -6 route add ... mtu 1300") is ignored by the ip6_forward()
   check today but enforced on output; with 1/2 it is not enforced for
   forwarded packets. "mtu lock 1300" still is. IPv6 keeps a learned
   PMTU and a configured route MTU in the same metric, which is why
   ip6_dst_mtu_maybe_forward() only trusts a locked one. Keeping the
   unlocked route MTU would mean looking at the fib6_info for exception
   routes. David, is this change acceptable, or should forwarded packets
   keep an unlocked route MTU?

Not addressed: a real lower MTU on the IPv6 tunnel path. The PTB quotes
the ip6ip6 packet, IPVS does not relay it, and no tunnel device learns
from it, so the client is never told. That is the same before and after
these patches.

How do you want to route this? 1/2 is net-next, 2/2 depends on it and on
your patch. I can send both to netdev as one series, if Pablo and
Florian agree, or 1/2 first.

Regards,
James


Sent from ProtonMail, encrypted email based in Switzerland.

On Friday, 11 December 2026 at 9:46 PM, Julian Anastasov <ja@ssi.bg> wrote:

>=20
> =09Hi James,
>=20
> On Thu, 10 Dec 2026, James Sawyer wrote:
>=20
> > Hi Julian,
> >
> > Thanks. Taking your points in order:
> >
> > ip_vs_in_icmp(): agreed on the AF_INET check. One concern about relayin=
g
> > ip_dst_mtu_maybe_forward() there. This ICMP comes from a router on the
> > tunnel path and has already matched a connection, so its MTU is the rea=
l
> > one. Once the director stops enforcing the learned PMTU, this relay is =
the
> > only way the client learns it. Relaying the route or device MTU would l=
eave
> > the client sending packets that the router keeps dropping. I would rela=
y the
> > reported value, bounded by the forwarding MTU:
> >
> > =09if (dest) {
> > =09=09if (dest->af !=3D AF_INET)
> > =09=09=09goto ignore_tunnel;
> > =09=09dest_dst =3D rcu_dereference(dest->dest_dst);
> > =09=09if (dest_dst)
> > =09=09=09mtu =3D min(mtu, ip_dst_mtu_maybe_forward(dest_dst->dst_cache,
> > =09=09=09=09=09=09=09=09true));
> > =09}
> >
> > with the reported value clamped to min_pmtu, as ipv4_update_pmtu() does=
.
> > That ignores an exception created by an unrelated forged ICMP but keeps=
 the
> > value this router reported. Does that work for you?
>=20
> =09Agreed, ip_dst_mtu_maybe_forward() is a max value while
> ipv4_update_pmtu() keep it not below ip_rt_min_pmtu.
>=20
> >
> > xfrm: agreed. __ip_vs_get_out_rt() only uses ip_route_output_key(), so =
the
> > forwarding MTU is fine there. __ip_vs_get_out_rt_v6() can return an xfr=
m
> > dst, so in tunnel mode it would use dst_mtu() when dst->xfrm is set.
> >
> > The forwarded flag: this works for IPv4, because ip_skb_dst_mtu() check=
s
> > IPSKB_FORWARDED. For IPv6 I don't think it does. ip6_skb_dst_mtu() retu=
rns
> > dst_mtu() for an skb without a socket and does not look at IP6SKB_FORWA=
RDED.
> > With ignore_df set, ip6_fragment() then fragments above the learned PMT=
U
> > instead of failing with "too big". So on IPv6 the director would still
> > fragment.
>=20
> =09Yep, this is bad...
>=20
> >
> > I checked how plain ip6_forward() behaves, in network namespaces on
> > net-next: client -> router -> server, all links MTU 1500. 1400-byte
> > packets went through (3/3). Then one ICMPv6 Packet Too Big (mtu 1280) w=
as
> > sent from the client side to the router, quoting a UDP packet from the
> > router to the server. The router created an exception for the server
> > ("expires 598sec mtu 1280"). The next 1400-byte packet was not forwarde=
d:
> > the router answered "Packet too big: mtu=3D1280" (Ip6FragFails 1,
> > Icmp6OutPktTooBigs 1), and the client then kept its later packets to
> > 1280 itself. So the ip6_forward() check passes, but ip6_fragment() fail=
s
> > the packet against dst_mtu() on output.
> >
> > So for IPv6 a forged PTB already changes what a plain router forwards. =
To
> > match ip6_forward(), IPVS NAT/DR would have to send PTB rather than
> > fragment. Doing better than that needs a change in the IPv6 output path
> > for forwarded packets, which would be a separate netdev patch. For v2 I
> > would make IPv6 behave like ip6_forward(): no ignore_df for forwarded
> > IPv6 in NAT/DR, so the client gets the same PTB a router would send. Is
> > that acceptable, or would you rather keep IPv6 as it is in this series?
>=20
> =09No, we should keep the ignore_df. We already have MTU checks
> for the original packet and send ICMP error. With your patch we will
> have correct MTU check for forwarding. Later, NAT or other hooks
> can modify the payload and exceed the PMTU, even the wrong (for
> forwarding) dst_mtu() value in __ip6_finish_output()->ip6_skb_dst_mtu()
> and ip6_fragment()->ip6_skb_dst_mtu(). As we mangle and can create
> expectations, we do not want to drop. May be we should set IP6SKB_FORWARD=
ED
> in ip6_forward()/IPVS and check it in ip6_skb_dst_mtu() instead?
> This will match IPv4.
>=20
> > rp_filter: understood. It only helps DR/NAT with real servers on intern=
al
> > subnets, and it could tell an attacker which subnets are internal. I'll
> > leave it out of this series.
> >
> > Plan for v2: forwarding MTU plus the forwarded flag for NAT/DR; the
> > forwarding MTU for IPv4 tunnels and for IPv6 tunnels without xfrm; and =
the
> > ip_vs_in_icmp() change above. IPv6 egress depends on the test.
> >
> > Regards,
> > James
>=20
> Regards
>=20
> --
> Julian Anastasov <ja@ssi.bg>
>=20
> 
