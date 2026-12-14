Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245298;
	b=RcXe0t9DqqmEsL1UPoD1axUf6bUeaNNysyE9TnXLt9598JxGW6d8j+CmTKKN6t/TC+ml
	 cil6g/SvxnCVWH6lXv+roakO7FFhqwffkSOeII2Wl7qgAuvvAJGgYRuu2UWUtlYp7AGNS
	 IEgCmcsz+bW1+/YdkJgrkRuhtp2XdGTVbzX51ZlEN5mhwm7J47ZimpnO+7Q/TmtSb2Rgx
	 lFA9PsX3CE5fPd4b2XqXamTDy6NdR+Iz7462DJ8STbtW07x1/FA39bWqH7mAnIUyZvK7/
	 Z+fnoj7nBNIbtsKo2MyAXQu3MoKsb8+V5D87WYZ6wC0mrLng+4J+SVFgfSSQNLNcanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245298;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XIcg+Rm9+aQNi1xNJy2mtBrsatWrjR66xIXUixoq7Ak=;
	b=J0BpX7nmigEkr+4J1DJ2u1dvfvURgYj0WkkcPWn541MOmxL7dj7cSwhh95nM+oHpI7q3
	 8dHQ9ulMhcNXS9qm6tqnwLHq3sRAyOZXmdMmoWjBGL9dL6fD97Oam+NNcHgrzkkC3jk4Y
	 6W1sjoUgTvvzwGbgxT5BMPpAleFWIAsl1GxdQxq8uO5W64alyyaXanZHYKiItpCxF8YC3
	 Cyz5s6336JnfJ1onpMpE3MXt8NY4eV41ekts27+Lmw+FozxaDf3ZmNt1p/iDnpCKl6llY
	 tTWelMZaQWjLqJASkUUbvZa6QgFQon3GPiHVvKdk4/Ol3dzt8crNUmsUiIevUfjVe0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=SjFN4dco;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA550606A6BC
	for <lvs-devel@vger.kernel.org>; Mon, 14 Dec 2026 10:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA550606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=SjFN4dco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797245294; x=1797504494;
	bh=XIcg+Rm9+aQNi1xNJy2mtBrsatWrjR66xIXUixoq7Ak=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=SjFN4dcon0KHAQ2NyKZ1VQY7Be3VCyVSm0J02iqhMNHgxD4zB8zDr0r+gd3XtyhE/
	 T/PAiqE5C1Nd1MDc4cW0grYPn/KeMLmZ8o++0omXCwdg/pY5D4bX14eD3Q8lp9KuN3
	 OIrB7MpQ9ri0icvk5tnBC9pn6hMkp1KpUW8ffxeZIishM5aRkO5nR0yJw7qqGkD+5E
	 iVySzU96uOFF3FKiO0MNVuDVMsqui3B4byHbtsWeATqNfYS/nAK2n61xtgsTPQtfEv
	 eNVrMll7cPutrO0oUEnXanwcgqVABhttM23fdZxfCqIyiuKiMe6ZLpAuFBdn34i7Hl
	 uW7YPS++CgyRQ==
Date: Mon, 14 Dec 2026 10:48:08 +0000
To: Julian Anastasov <ja@ssi.bg>
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates for local routes
Message-ID: <1KbisKAd2uOBP9U5On8tBgTxhlbvcdom-2qwzVmL2-EGjeKm4BvNiO8e7KYsDHUHT0pMvGeSC89QnXgjvhETAwl1RgsYBr_EkTJTd_W4dJI=@protonmail.com>
In-Reply-To: <9c594deb-86c2-bbb4-67c4-8e6a87a7dd07@ssi.bg>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk> <9c594deb-86c2-bbb4-67c4-8e6a87a7dd07@ssi.bg>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: a5c871166930f92eadfe2390625e97732b0e7ba7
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
> For the remaining dsts they will get ICMP messages sent
> from ensure_mtu_is_adequate(), so ip6_update_pmtu() still can be
> called by udpv6_err_update_exception():

You're right, and thanks for the pointer. I reproduced it on net-next
71a58f7ebc7c with your "ipvs: pass correct sk to update_pmtu and on
tunneling" v6 applied: an unconnected UDP local client sends 1400-byte
DONTFRAG datagrams to a VIP that IPVS tunnels to a real server with a
1360-byte tunnel MTU. Without 2/2, the Packet Too Big from
ensure_mtu_is_adequate() puts "mtu 1360" on the VIP route and the
client's second send fails with EMSGSIZE. With 2/2 no exception is
created and the second send goes out at 1400 again. IPv4 still worked
with 1/2, but only because udp_err() also calls ipv4_sk_update_pmtu(),
which 1/2 did not change.

That exposed a hole in 1/2. A forged error whose quoted source port
matches any unconnected UDP socket on the host (0.0.0.0:5353 in my test)
still puts "mtu 600" on 127.0.0.1 through ipv4_sk_update_pmtu().

For v2 I would accept an update on a local route only when the ICMP
error arrived on a loopback device. The check would go in
ipv4_update_pmtu(), __ipv4_sk_update_pmtu(), ipv4_sk_update_pmtu() and
ip6_update_pmtu(), which ip6_sk_update_pmtu() also calls. Errors the
host generates for itself, including the ones from IPVS, are delivered
on lo. An error from another host cannot be about a packet to a local
address, because such a packet never leaves the host:

static bool ip6_rt_pmtu_ignore_local(const struct dst_entry *dst,
=09=09=09=09     const struct sk_buff *skb)
{
=09return (dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL) &&
=09       !(skb->dev->flags & IFF_LOOPBACK);
}

and the same with rt->rt_type =3D=3D RTN_LOCAL for IPv4.

Tested in network namespaces on net-next 71a58f7ebc7c plus your v6,
with KASAN, comparing the base kernel, + v1 and + v2:

  IPVS local client, unconnected UDP, IPv4  learns 1380 on all three
  IPVS local client, unconnected UDP, IPv6  learns 1360 on base and v2;
                                            never learns with v1
  forged error via the UDP socket path,     mtu 600 on base and v1;
  quoting 127.0.0.1                         none with v2
  forged errors quoting 127.0.0.1, a VIP    exception on base;
  on lo, or an own IPv6 address             none with v1 and v2
  forged errors quoting a remote address    exception on all three
  IPVS TCP local client over IPIP           works on all three

KASAN, lockdep and WARN reported nothing.

One case I have not tested is VRF. As far as I can tell, an error that
the host generates for itself inside a VRF is delivered on the VRF
device rather than lo, so with v2 an IPVS local client in a VRF would
no longer get these updates. Is that a setup IPVS needs to support?

If this direction looks right to you, I'll send it as v2.

Regards,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Friday, 11 December 2026 at 4:20 PM, Julian Anastasov <ja@ssi.bg> wrote:

>=20
> =09Hi James,
>=20
> On Thu, 10 Dec 2026, James Sawyer via B4 Relay wrote:
>=20
> > The socket-less PMTU handlers, ipv4_update_pmtu() and ip6_update_pmtu()=
,
> > apply the MTU from an ICMP error to the route for the destination of
> > the quoted packet. They do not check whether that route is local. So
> > any host that can reach another can lower the PMTU of the other host's
> > own addresses: 127.0.0.1 and addresses on lo for IPv4, and the host's
> > addresses and addresses on lo for IPv6 (not ::1). One error lasts
> > ip_rt_mtu_expires / ip6_rt_mtu_expires and the next one renews it.
> > With default sysctls this takes the MSS of new loopback TCP connections
> > from 32741 to 548 and makes DF UDP sends to 127.0.0.1 over 600 bytes
> > fail with EMSGSIZE; on IPv6 the local MSS goes from 32732 to 1208.
> >
> > This is an RFC because commit 097576468448 ("ipv6: allow PMTU
> > exceptions to local routes") allows exceptions on local routes on
> > purpose, for IPVS with a local client and a tunnelled real server. As
> > far as I can tell IPVS creates those through dst->ops->update_pmtu(),
> > passes only outer tunnel headers to ipv4_update_pmtu() and does not
> > call ip6_update_pmtu(), so these patches leave it alone. Julian, is
> > there anything else that relies on the socket-less path for a local
> > route?
>=20
> =09IIRC, that should be all for IPVS because ip_vs_icmp_xmit_v6()
> does not send ICMP for ICMP errors. But see below for ip6_update_pmtu().
>=20
> =09For your information, there is a pending patch that reduces the
> set of dsts that will get the update_pmtu() indication:
>=20
> https://lore.kernel.org/lvs-devel/20261120174405.93587-1-ja@ssi.bg/
>=20
> =09For the remaining dsts they will get ICMP messages sent
> from ensure_mtu_is_adequate(), so ip6_update_pmtu() still can be
> called by udpv6_err_update_exception():
>=20
> https://sashiko.dev/#/patchset/20261210-local-route-icmp-pmtu-v1-0-7ea407=
a05d22%40jamessawyer.co.uk
>=20
> =09These exceptions reduce the MTU from local client to
> VIP when the packets are forwarded via some tunnel server.
>=20
> =09As you noted, ipv4_update_pmtu() is called with the
> outer header (tunnel endpoints) in ip_vs_in_icmp() while
> maybe_update_pmtu() uses the original dst and sk as used by
> the local client.
>=20
> Regards
>=20
> --
> Julian Anastasov <ja@ssi.bg>
>=20
> 
