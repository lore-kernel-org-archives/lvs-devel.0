Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810177;
	b=qKsoqFufyONArV4D7jtiZsvwat8QHOSr05olo5rDLJ7J8CyDbapToM8pxBNV/SXvkMeZ
	 d141+JPnPCDX6PSXbfyFF1zxZcGrp2YKIRLzxkAySh+oqs22UOYOX7QwLl6rh9T6w8ORN
	 RUhdYoUaPuZ0i0dNIpj9GEhqse7dxjTX9LFQ7yFN4tRVLgHlf5SiS00etKjTE3c88T4mK
	 ClJwl25moiGlamqJuZ89Q2Be2Dk5Th9YTp18DNPe49Mp4KeqWHd/25mwjRQAPLFrtZp99
	 2MaXx0NCJHSajpp9maQoRmubKeY7wsfUeXnFEfTyUogOtcliWc3iXu3JxpR9Jg4PYOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810177;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G4kIatJgXOzAgGqM2CaJhbRtMOUYqpC2caUsYOWhwzQ=;
	b=E2+JIp58v+UJRycU9nr7DF8LCxGcimQ5EiU0WCPizXoE3SpIKnYkEFH1fhpp9XnbCHUx
	 UB+g/t1Tep7XcIPziPV1iMH6z6pOYX/jzRi3lj66N/F1YhgRvg4c7Nz8A6kFB5zb19i2J
	 qktu/0tUDp3QDhXuHH2mU+Xj9HQXCOfMFdfSk/PmWVhHG4+3uKFcr2dUnHWX6ljkgWSgn
	 zkb+mt/E7lN1JvLq9eqiUj0m4DyIfDVeEl7sN4XYTsym2g0CJQnqFHr4h1LQdlZHO1kDi
	 ZDNxQSNS64iEu62ltRlyFiKXvpjx3SWcUTaJytFcNuh5AAE/gQMzRJwtZejc+IqCizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ruOxAEg0;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A80606A338
	for <lvs-devel@vger.kernel.org>; Wed,  9 Dec 2026 09:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A80606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ruOxAEg0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796810173; x=1797069373;
	bh=G4kIatJgXOzAgGqM2CaJhbRtMOUYqpC2caUsYOWhwzQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ruOxAEg0eoYPdRvIluZ1g/cT5f/uhPuTgUlYZyzhp664dH1zOioJ2SwPT/k+jLiuq
	 ibWqS/hKMdGohcjQ8CsqAE/io2Bb9TjJivAcoNfelY1PXkFKetO+Q16oWx7cfBOwT0
	 x6P93woeznWZEzKObOvBkm3V0XPAXeWKSW0Pb3IPMujUhyeaIjNBOTfOZ50mF6dTpx
	 CRBLamSvwz3N807R6/nG5g1MqubORJ0SKXiKHcIRV/7v6L33cXhHY50Qgo3VXDoxTW
	 OojWKqwCT0ygNacBsD0wpxyyl8mrrX7ayoCt0rq5CwbXAr6rYEq+zWzJHSsddKSpVS
	 GafdwrSh9HeXw==
Date: Wed, 09 Dec 2026 09:56:07 +0000
To: Julian Anastasov <ja@ssi.bg>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH nf-next] ipvs: use the forwarding path MTU for forwarded packets
Message-ID: <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com>
In-Reply-To: <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: dc46155761df0b5db3c7fc7a5236bd126f1d30a0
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


Hello Julian,

Thanks for the review. I checked the Sashiko points against net-next and
agree they are valid, so v1 should not be applied as it is:

- ip_vs_in_icmp(): it records the router-reported MTU with
  ipv4_update_pmtu() (ip_vs_core.c:1938) and reads it back with dst_mtu()
  (:1948) to relay a correct Fragmentation Needed to the client. The
  forwarding MTU would relay the device MTU instead. And because
  mixed-family destinations are allowed (mixed_address_family_dests),
  dst_cache can hold an rt6_info there, which ip_dst_mtu_maybe_forward()
  would read as an rtable. I'll drop this hunk.
- Egress: every transmitter sets skb->ignore_df without marking the skb
  as forwarded, so output still uses the learned PMTU. v1 moves the
  rejection into fragmentation by the director, which is wrong for IPv6
  and for DF IPv4, and costs CPU for GSO traffic.
- Tunnel and IPsec routes: the learned PMTU there is real (the outer
  header is ours), and ip6_dst_mtu_maybe_forward() would also skip the
  xfrm-adjusted RTAX_MTU, as you noted for xfrm_mtu().

Proposed v2 shape, for your opinion before I respin:
  a) keep ip_vs_in_icmp() and the tunnel paths on dst_mtu();
  b) for NAT and DR only, use the forwarding MTU for the check AND mark
     the skb forwarded (IPSKB_FORWARDED / IP6SKB_FORWARDED) so egress uses
     the same MTU: no fragmentation by the director, and a real PMTU
     problem is reported by the next router to the client.

Alternatively, your rp_filter remark may be the better place: validate
that an ICMP error arrived on the interface we would use to reach the
quoted destination before creating the exception. That decision depends
only on routing, not on socket lookup, so it does not reopen the
side channel that 4c3499f79f8c and ac76cab50e89 closed. It would cover
IPVS and ip_forward() together. I'm happy to take that to netdev as an
RFC with Ido Cc'd if you think it is the right direction.

Thanks,
James


Sent from ProtonMail, encrypted email based in Switzerland.

On Sunday, 6 December 2026 at 8:00 PM, Julian Anastasov <ja@ssi.bg> wrote:

>=20
> =09Hello,
>=20
> On Fri, 4 Dec 2026, James Sawyer via B4 Relay wrote:
>=20
> > From: James Sawyer <james@jamessawyer.co.uk>
> >
> > IPVS checks the MTU toward the real server with dst_mtu(), which return=
s
> > a path MTU learned from ICMP. Any host that can send ICMP to the
> > director can create such an exception: udp_err() and udpv6_err() create
> > it before socket matching (4c3499f79f8c, ac76cab50e89), and for IPv4 an
> > ICMP quoting an Echo Reply did the same before that. One forged
> > "fragmentation needed" or "packet too big" quoting a made-up UDP
> > datagram to a real server's address makes ensure_mtu_is_adequate()
> > reject clients' DF packets above the forged value. The real server may
> > be on a directly connected network, because the ICMP does not have to
> > come from the path to it.
> >
> > Use ip_dst_mtu_maybe_forward(dst, true) and
> > ip6_dst_mtu_maybe_forward(dst, true) instead, as the MTU checks in
> > ip_forward() and ip6_forward() do, for all forwarding methods. A learne=
d
> > PMTU is then ignored by the check unless net.ipv4.ip_forward_use_pmtu i=
s
> > set or the route MTU is locked, and a real PMTU problem is reported by
> > the next router on the path. For IPv6 the check also ignores an
> > unlocked route MTU, as the ip6_forward() check does; "mtu lock" keeps
> > one.
> >
> > The learned PMTU and an unlocked IPv6 route MTU still apply on output.
> > IPVS sets ignore_df, so a packet that passes the check but is larger
> > than that MTU is now fragmented by the director instead of rejected.
> > This includes IPv4 packets with DF set.
> >
> > Tested on 7.0 with the director in NAT and in IPIP mode, client on the
> > director's LAN, real server behind a router, DF UDP to the VIP:
> >
> >   NAT, forged MTU 1000 (IPv4) / 1300 (IPv6): 0/3 before, 3/3 after
> >     (fragmented by the director)
> >   IPIP, forged MTU 1000: 0/6 before, 6/6 after (outer packet fragmented=
)
> >   IPv4 route "mtu 1100", IPv6 route "mtu lock 1300": still enforced
> >   IPv6 route "mtu 1300" (unlocked): no longer enforced, packets above i=
t
> >     are fragmented
> >
> > A forged IPv4 value below min_pmtu is stored as a locked exception and
> > is still honoured after this change. The separate netdev patch "ipv4: d=
o
> > not trust ICMP-locked PMTU while forwarding" closes that case for both
> > ip_forward() and IPVS.
> >
> > This was found and tested with the help of an AI coding assistant
> > (Claude). The measurements ran on the author's lab machines.
> >
> > Suggested-by: Julian Anastasov <ja@ssi.bg>
> > Link: https://lore.kernel.org/all/085110d4-7f27-7105-ce7a-86c807123bd6@=
ssi.bg/
> > Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
>=20
> =09Sashiko has some valid concerns:
>=20
> https://sashiko.dev/#/patchset/20261204-ipvs-forwarding-mtu-v1-1-14146b72=
e2e5%40jamessawyer.co.uk
>=20
> =09Note that xfrm_mtu(), used by IPVS for IPv6 only,
> calls internally dst_mtu.
>=20
> > ---
> > The change you suggested in the thread linked above.
> >
> > On rp_filter: with rp_filter=3D1 on the director, the forged ICMP still
> > sets the exception. The check applies to the ICMP's own source, and
> > here that is the sender's real, routable address.
>=20
> =09What I mean is icmp_socket_deliver() pulls the embedded
> IP header without doing rp_filter validation for the embedded
> addresses before calling udp_err(). Now that the socket search
> is not used to validate the embedded addresses, the route cache
> is open to poisoning the internal addresses...
>=20
> >
> > Packets that now pass the check are fragmented by the director when the
> > learned PMTU is lower, because of ignore_df. Plain ip_forward() on the
> > same director sent them whole, because IPSKB_FORWARDED makes
> > ip_skb_dst_mtu() use the forwarding MTU on output too. If you prefer
> > that for IPVS, I can look at it.
> >
> > With IPIP and a real 1400-byte link behind the director, clients were
> > told 1380 before, by the MTU check once the director had learned the
> > PMTU. After the change they kept sending 1450-byte DF datagrams, and
> > the director fragmented the outer packets. A route MTU on the director
> > gives the old result. The ip_vs_core.c hunk made no difference to what
> > the client was sent in this test, so it is build-tested only (W=3D1, no
> > new warnings). DR and the GUE and GRE tunnels are not tested.
> >
> > I used nf-next because this changes behaviour for tunnels and for
> > unlocked IPv6 route MTUs. I can resend for nf if you prefer.
> > ---
> >  net/netfilter/ipvs/ip_vs_core.c |  3 ++-
> >  net/netfilter/ipvs/ip_vs_xmit.c | 10 ++++++----
> >  2 files changed, 8 insertions(+), 5 deletions(-)
> >
> > diff --git a/net/netfilter/ipvs/ip_vs_core.c b/net/netfilter/ipvs/ip_vs=
_core.c
> > index f3eb72e95024..d8985a7ab4c3 100644
> > --- a/net/netfilter/ipvs/ip_vs_core.c
> > +++ b/net/netfilter/ipvs/ip_vs_core.c
> > @@ -1945,7 +1945,8 @@ ip_vs_in_icmp(struct netns_ipvs *ipvs, struct sk_=
buff *skb, int *related,
> >
> >  =09=09=09=09dest_dst =3D rcu_dereference(dest->dest_dst);
> >  =09=09=09=09if (dest_dst)
> > -=09=09=09=09=09mtu =3D dst_mtu(dest_dst->dst_cache);
> > +=09=09=09=09=09mtu =3D ip_dst_mtu_maybe_forward(dest_dst->dst_cache,
> > +=09=09=09=09=09=09=09=09       true);
> >  =09=09=09}
> >  =09=09=09if (mtu > 68 + hlen_ipip + ulen)
> >  =09=09=09=09mtu -=3D hlen_ipip + ulen;
> > diff --git a/net/netfilter/ipvs/ip_vs_xmit.c b/net/netfilter/ipvs/ip_vs=
_xmit.c
> > index ebc6b697ae51..c6c75c9799a2 100644
> > --- a/net/netfilter/ipvs/ip_vs_xmit.c
> > +++ b/net/netfilter/ipvs/ip_vs_xmit.c
> > @@ -395,9 +395,10 @@ __ip_vs_get_out_rt(struct netns_ipvs *ipvs, int sk=
b_af, struct sk_buff *skb,
> >  =09=09goto err_put;
> >
> >  =09if (likely(!(rt_mode & IP_VS_RT_MODE_TUNNEL))) {
> > -=09=09mtu =3D dst_mtu(&rt->dst);
> > +=09=09mtu =3D ip_dst_mtu_maybe_forward(&rt->dst, true);
> >  =09} else {
> > -=09=09mtu =3D dst_mtu(&rt->dst) - sizeof(struct iphdr);
> > +=09=09mtu =3D ip_dst_mtu_maybe_forward(&rt->dst, true) -
> > +=09=09      sizeof(struct iphdr);
> >  =09=09if (!dest)
> >  =09=09=09goto err_put;
> >  =09=09if (dest->tun_type =3D=3D IP_VS_CONN_F_TUNNEL_TYPE_GUE) {
> > @@ -573,9 +574,10 @@ __ip_vs_get_out_rt_v6(struct netns_ipvs *ipvs, int=
 skb_af, struct sk_buff *skb,
> >
> >  =09/* MTU checking */
> >  =09if (likely(!(rt_mode & IP_VS_RT_MODE_TUNNEL)))
> > -=09=09mtu =3D dst_mtu(&rt->dst);
> > +=09=09mtu =3D ip6_dst_mtu_maybe_forward(&rt->dst, true);
> >  =09else {
> > -=09=09mtu =3D dst_mtu(&rt->dst) - sizeof(struct ipv6hdr);
> > +=09=09mtu =3D ip6_dst_mtu_maybe_forward(&rt->dst, true) -
> > +=09=09      sizeof(struct ipv6hdr);
> >  =09=09if (!dest)
> >  =09=09=09goto err_put;
> >  =09=09if (dest->tun_type =3D=3D IP_VS_CONN_F_TUNNEL_TYPE_GUE) {
> >
> > ---
> > base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> > change-id: 20261204-ipvs-forwarding-mtu-412810cdcf2b
> >
> > Best regards,
> > --
> > James Sawyer <james@jamessawyer.co.uk>
>=20
> Regards
>=20
> --
> Julian Anastasov <ja@ssi.bg>
>=20
> 
