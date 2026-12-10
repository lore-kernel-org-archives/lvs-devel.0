Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904094;
	b=jHyiEwMjwXiegxcKm/RMabL4D874binurZrZsOaGdua/Mf+LtBchyqhBs0e0cGVymid1
	 eeHlndUVrMNtR2lzgHsm+2Q/0qfB6YDBx00fUHBp93HRaBsM3MdYPXOKQf76u805pct6h
	 TkeOOdoZ5eAdLGP+aVqLlUGrQrDdfsDme+bQKbYSJ4+ehVaHieSGVrn9RQbNZs04TRPIo
	 AuWENYkbVVXXwHZdKeTGYqfuAyCioEqo3OKKlGapstmynA8oYg1x0rPNTnWo9clZl+Nf+
	 TyPB2U1b18391WW7Wb4rt8MTC0fg7nDDUkhU42QiV0YbL0RlLx3TfeEM+zVC7uVox0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904094;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=23TzQjEUw1837mN5t3vihyhTmfEMzeK5AUFy7gE4U90=;
	b=09OGJ7FB5AArkVUwAo2TcGQCVPz97+Fo16K3mIk22j8CX72jS3u52xcctfFx08mHGMC5
	 VMpyBSBLGkbCUiV7rsgPQdOcho20vkx4sCZBKu7Dn8Dd3U9wzme7FjCb2sAtuLzeCvk7d
	 Bbg/M6KHy8hDnKRo3Lu9b9S5by1SAAe/z5Mjv78ONC16EwkGm/Z5vvRwwhx7Ap3o0b97g
	 tsoI/zWEtZdpn365br8b4MANSd7CEllWoPPSFd/LPtUGvLvfrSs9o3DAlVCL8hlkLkFOS
	 nU62bUllcEZtjEnyV71+KeFYs8VwEi2mabkly26xGG/Yh0+7EHzpqKNb7BZ24K63aQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RRwhE8xH;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFDC606A31A
	for <lvs-devel@vger.kernel.org>; Thu, 10 Dec 2026 12:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RRwhE8xH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796904091; x=1797163291;
	bh=23TzQjEUw1837mN5t3vihyhTmfEMzeK5AUFy7gE4U90=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RRwhE8xHze92prh1yOwkls6zzIlwBLdwP79En/JCGnFHFbsqu9jbD8qbV3+Bys/Tg
	 UbAo0s3GWurzdmSlcYa9dif1KWJnQzmUXxG9HXkbqsBwX9FCfl5PnCEycMQoDrHyh8
	 7iRmctOaLW21gaBTY4oAu7YQibSo4zu/0GNQNfKsHkP2paeHMVbKstsnpM9KwvHW41
	 piWJR3JmRySSnok19cf9/268Kuf5fgDz6vb5o3fjZsrRgU9wcZd32AwOjJWdta5uRV
	 NjjDKGpY1kzwSmuyK4z7d3jwp4N0lOoxKlM6PREoyCgAfgYzkGFC4RAFfjC3+u/lvl
	 s+9i6MCPPX4mQ==
Date: Thu, 10 Dec 2026 12:01:23 +0000
To: Julian Anastasov <ja@ssi.bg>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH nf-next] ipvs: use the forwarding path MTU for forwarded packets
Message-ID: <iiUcJ8R98oat71GqiuPE0x7yI4D1VeU8mdjyeKtHRb1omnHvlTl9IaKR4xxE9x3M0WE0lnBCT650NnEkCr-GQESnJz7zxSZ56DeGrBetEO8=@protonmail.com>
In-Reply-To: <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg>
References: <20261204-ipvs-forwarding-mtu-v1-1-14146b72e2e5@jamessawyer.co.uk> <9f67048a-0af1-fa90-8425-3ec152b5bb68@ssi.bg> <8g_Jtu0ubvhDWkTcIl9BgNqNHqE5X7RQv7uxPwbzoX4LXbyK_ir2Z7YA0_cQAz8IdbGqGAKn9g4xv9a2oTMt8TxD7TFZwBzSnF-9gymKOcc=@protonmail.com> <a297e212-4b6c-b865-5ad3-42c8d732e5f3@ssi.bg>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 7ebf1fb7efc80fdf348ed1411501eb88c9142a25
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

Thanks. Taking your points in order:

ip_vs_in_icmp(): agreed on the AF_INET check. One concern about relaying
ip_dst_mtu_maybe_forward() there. This ICMP comes from a router on the
tunnel path and has already matched a connection, so its MTU is the real
one. Once the director stops enforcing the learned PMTU, this relay is the
only way the client learns it. Relaying the route or device MTU would leave
the client sending packets that the router keeps dropping. I would relay th=
e
reported value, bounded by the forwarding MTU:

=09if (dest) {
=09=09if (dest->af !=3D AF_INET)
=09=09=09goto ignore_tunnel;
=09=09dest_dst =3D rcu_dereference(dest->dest_dst);
=09=09if (dest_dst)
=09=09=09mtu =3D min(mtu, ip_dst_mtu_maybe_forward(dest_dst->dst_cache,
=09=09=09=09=09=09=09=09true));
=09}

with the reported value clamped to min_pmtu, as ipv4_update_pmtu() does.
That ignores an exception created by an unrelated forged ICMP but keeps the
value this router reported. Does that work for you?

xfrm: agreed. __ip_vs_get_out_rt() only uses ip_route_output_key(), so the
forwarding MTU is fine there. __ip_vs_get_out_rt_v6() can return an xfrm
dst, so in tunnel mode it would use dst_mtu() when dst->xfrm is set.

The forwarded flag: this works for IPv4, because ip_skb_dst_mtu() checks
IPSKB_FORWARDED. For IPv6 I don't think it does. ip6_skb_dst_mtu() returns
dst_mtu() for an skb without a socket and does not look at IP6SKB_FORWARDED=
.
With ignore_df set, ip6_fragment() then fragments above the learned PMTU
instead of failing with "too big". So on IPv6 the director would still
fragment.

I checked how plain ip6_forward() behaves, in network namespaces on
net-next: client -> router -> server, all links MTU 1500. 1400-byte
packets went through (3/3). Then one ICMPv6 Packet Too Big (mtu 1280) was
sent from the client side to the router, quoting a UDP packet from the
router to the server. The router created an exception for the server
("expires 598sec mtu 1280"). The next 1400-byte packet was not forwarded:
the router answered "Packet too big: mtu=3D1280" (Ip6FragFails 1,
Icmp6OutPktTooBigs 1), and the client then kept its later packets to
1280 itself. So the ip6_forward() check passes, but ip6_fragment() fails
the packet against dst_mtu() on output.

So for IPv6 a forged PTB already changes what a plain router forwards. To
match ip6_forward(), IPVS NAT/DR would have to send PTB rather than
fragment. Doing better than that needs a change in the IPv6 output path
for forwarded packets, which would be a separate netdev patch. For v2 I
would make IPv6 behave like ip6_forward(): no ignore_df for forwarded
IPv6 in NAT/DR, so the client gets the same PTB a router would send. Is
that acceptable, or would you rather keep IPv6 as it is in this series?

rp_filter: understood. It only helps DR/NAT with real servers on internal
subnets, and it could tell an attacker which subnets are internal. I'll
leave it out of this series.

Plan for v2: forwarding MTU plus the forwarded flag for NAT/DR; the
forwarding MTU for IPv4 tunnels and for IPv6 tunnels without xfrm; and the
ip_vs_in_icmp() change above. IPv6 egress depends on the test.

Regards,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Wednesday, 9 December 2026 at 9:13 PM, Julian Anastasov <ja@ssi.bg> wrot=
e:

>=20
> =09Hi James,
>=20
> On Wed, 9 Dec 2026, James Sawyer wrote:
>=20
> > Hello Julian,
> >
> > Thanks for the review. I checked the Sashiko points against net-next an=
d
> > agree they are valid, so v1 should not be applied as it is:
> >
> > - ip_vs_in_icmp(): it records the router-reported MTU with
> >   ipv4_update_pmtu() (ip_vs_core.c:1938) and reads it back with dst_mtu=
()
> >   (:1948) to relay a correct Fragmentation Needed to the client. The
> >   forwarding MTU would relay the device MTU instead. And because
> >   mixed-family destinations are allowed (mixed_address_family_dests),
> >   dst_cache can hold an rt6_info there, which ip_dst_mtu_maybe_forward(=
)
> >   would read as an rtable. I'll drop this hunk.
>=20
> =09We can still ensure the connection uses IPv4 destination:
>=20
> =09if (dest) {
> =09=09if (dest->af !=3D AF_INET)
> =09=09=09goto ignore_tunnel;
> =09=09mtu =3D ip_dst_mtu_maybe_forward(, true);
> =09}
>=20
> =09This should be the common case.
>=20
> > - Egress: every transmitter sets skb->ignore_df without marking the skb
> >   as forwarded, so output still uses the learned PMTU. v1 moves the
> >   rejection into fragmentation by the director, which is wrong for IPv6
> >   and for DF IPv4, and costs CPU for GSO traffic.
> > - Tunnel and IPsec routes: the learned PMTU there is real (the outer
> >   header is ours), and ip6_dst_mtu_maybe_forward() would also skip the
> >   xfrm-adjusted RTAX_MTU, as you noted for xfrm_mtu().
>=20
> =09Under CONFIG_XFRM we can check for dst->xfrm to decide if
> to use dst_mtu when we have a xfrm route or ip6_dst_mtu_maybe_forward()
> if not. This is for __ip_vs_get_out_rt_v6() and matters only for
> IP_VS_RT_MODE_TUNNEL.
>=20
> =09For __ip_vs_get_out_rt() we do not use xfrm, so
> ip_dst_mtu_maybe_forward() should work. Note that the function variant
> depends on the dest address family, so we can work on IPv6 packet while
> accessing dst for AF_INET in __ip_vs_get_out_rt(). And the mixed-family
> is only for TUNNEL modes.
>=20
> > Proposed v2 shape, for your opinion before I respin:
> >   a) keep ip_vs_in_icmp() and the tunnel paths on dst_mtu();
> >   b) for NAT and DR only, use the forwarding MTU for the check AND mark
> >      the skb forwarded (IPSKB_FORWARDED / IP6SKB_FORWARDED) so egress u=
ses
> >      the same MTU: no fragmentation by the director, and a real PMTU
> >      problem is reported by the next router to the client.
>=20
> =09Yep, we should set the flag, so that correct mtu is selected.
>=20
> > Alternatively, your rp_filter remark may be the better place: validate
> > that an ICMP error arrived on the interface we would use to reach the
> > quoted destination before creating the exception. That decision depends
> > only on routing, not on socket lookup, so it does not reopen the
> > side channel that 4c3499f79f8c and ac76cab50e89 closed. It would cover
> > IPVS and ip_forward() together. I'm happy to take that to netdev as an
> > RFC with Ido Cc'd if you think it is the right direction.
>=20
> =09The rp_filter check can help for IPVS DR and NAT if the real
> servers are on internal subnet, not for TUNNEL mode with peer
> reachable via external interface. You can try it, except if we open the
> door the attackers to learn the internal subnets.
>=20
> Regards
>=20
> --
> Julian Anastasov <ja@ssi.bg>
>=20
> 
