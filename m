Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913539;
	b=FR9ec9LdcqtbdtR6zFAq0UN5sF5WwHK6X6c9IZSZVa8GLcgJZLnjSpwqb5cSb07CZUUH
	 MdgI85k1+89h4k98nXz6MH6Fwa+W7jP0wbAtkWkT6EnQ7GbyoozElIgXvcL8Am9/tY2nx
	 qi5Fh/kdKMArliHHRCkfyVTyHfXzythIVe+022Y1qIZNU8ysPl2yTyew3XUACiBHKhnvV
	 fC7Swj7aAFO9tQh50zQICssRgNE8lsjlMQY38DWGfeFeAXmnEL2BYaQ8r/2KfaVl+w5uI
	 00yUv88D7ZBEvZbicNcguW1woBWuh4k0bwrDKqmpoJdomhWFLlihGYPizw9lRAvxFrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hftkRJDkNvsgVDv5CMBtFZncGPPip1E3dVrjTvs0jTE=;
	b=HpX7Dnfl8DxU9eizjZX6FwVwpLitxYG6NGM6PyP2aL224Saheb9IGAw0ZZHCk1L7+4yB
	 Shw0yG3LVPvhnHn5YQkdtnZmRE8KdH7EePfbnnlfowvSOiX+Q3BWL0pDJTF0lYKZoGNRP
	 GljFYyjv07453NVeJ29iJXwfRazVhI3cTbQoai1sY2YFv5W3rtysC9JDQ2EtxoeAZo77j
	 ypmuJOVF2oP7d4TVML2/GyTuDYu0u1OvNlrbAHoQRYGhO//w2YSeTPO12MwAcioNWIewm
	 hOfAUnqExD8HZhKy/ICjZiNNhRmW3iO8vfrP+3pphIVervG+SII+rEziCMz1ZlUG93A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEinl8kC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83977606A32F;
	Thu, 10 Dec 2026 14:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEinl8kC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796913539;
	b=o3peyEXbrOmEpMZZCe5iZYyqViHLC6ROw+Vd7SdTuZobkbMASozeEuD3EitEF+WaBgSm
	 CDhrK99W+N/qyw0SQg7e1VnApsAS6UFpa2gnlAmJVMYyoL3xUCRd8cy3ye5vLNb7BciEz
	 OVt0oswzt1oPzRQjzi4cJ0+ImucCqO9JubcIqt2hItBPxcWpW5k7yEw3UHO5KtuCQ5uvl
	 29+UtlTXkV+EjO8NPFthDAK7gexXij2sogAl9hhVsJo5wGLn8Hr8p60ftooBob4A0BO8k
	 W64qWPjdj0U7pk4U7TOAdsOFPvqysGFeg1AVBkvACxnPI6Gt+BiGwiIVRGJYgiGZCcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hftkRJDkNvsgVDv5CMBtFZncGPPip1E3dVrjTvs0jTE=;
	b=xp+jR7/VaRvL4zWNhlNmwNbtvCwYOoQ7ECKOPFplA8ti6dIuZqaYTaIsMjUJGQzaBVzH
	 XbEPGpfs937WgkX/9TMXccDJ/3Aac5+338IVYCleoLW2PQqluZToqOTOvs00w1O3YaPjl
	 Zzq9kAVOqdaG0KVRkxuV/Dc7q6+Z5h9rMQcxgXQVxjMnSoOrsN8x9PSJ8//yPA8+PyQz4
	 GGU9Omggo+MTaVjSgbMpvo3bG6yzdEUawadZ5ooBnc+ZgvbwKXOqkGio7H5YYOGbDYiRy
	 dq1JN47OA64WUECmxFOhkpgAqJywpdK7MU9Coekg0Re8ZGeZZIbpIXoJU7ncOhHzVwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2CAE1F00A04;
	Thu, 10 Dec 2026 14:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913539;
	bh=hftkRJDkNvsgVDv5CMBtFZncGPPip1E3dVrjTvs0jTE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NEinl8kCwEFS4uXTUud+mvzkelJ4GvE7S5bEIKBEAxb1Nu6Ne20Y9A91Xv0LjzvGX
	 acIHp7KvPLvPU62rZttbFK3iuqdALSAmEDxWinYhgkP1W5hM7U1DLLzH4a22aLJaYR
	 UD6eI5CtXopfRl0d8L+k9LdjbptqwQsnilTt8eJBVkqGEGzEqjOP5KiLRGl1fFKAB+
	 fh2bXtQ757Z+Qpujdv0SNf2LRDH+o1e0lW/v9ud1MAGOnng8smCcSVFdNkgtekXmaQ
	 N3nuvvIWtG4jKZqVQ4n82LXF+9XNo9hW4wDWGD7WrSHjNpY38SEmDHSooGpi9lD33k
	 VjubRUjLxFISw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5262A520F8;
	Thu, 10 Dec 2026 14:38:58 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 10 Dec 2026 14:38:53 +0000
Subject: [PATCH RFC net-next 1/2] ipv4: ignore ICMP PMTU updates for local
 routes
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-local-route-icmp-pmtu-v1-1-7ea407a05d22@jamessawyer.co.uk>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
In-Reply-To: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>, 
 lvs-devel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913537; l=2301;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=YOF7jR32Xc+oqlMDQc76ZG/Xb34A51lYOQtFpdVuJu8=;
 b=nYyq6Ih2HCtdJHVNNT2a6Gx2p/fZFvZjqPlE5WwbzQ6TxnLcNOeFezaVfKzXuoCz8RHadyURv
 ctjEu0TkuJjAcMiLFw/qwjMC3uPuMZkgx1y7Pbyx46D4+DHcey3ZEQI
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ipv4_update_pmtu() looks up the route for the packet quoted in an ICMP
error and applies the reported MTU to it. icmp_err() (for a quoted echo
reply), the UDP error handler when no socket matches, and the IPIP,
GRE, VTI, ESP, AH, IPComp and xfrm interface error handlers all call it
with nothing but the quoted header to go on. If the quoted destination
is a local address, the lookup returns the local route and the
exception is created on the loopback nexthop.

A local route only carries packets that are delivered locally or sent
on by IPVS. IPVS updates the PMTU of a local virtual IP through
dst->ops->update_pmtu() (maybe_update_pmtu()), and it only passes outer
tunnel headers to ipv4_update_pmtu(). So an ICMP error that quotes a
packet to a local address does not describe a path this host used.

Any host that can reach another can use this to lower the PMTU of that
host's 127.0.0.1, or of an address on lo. One fragmentation-needed
error, MTU 600, quoting an echo reply from 127.0.0.1 to 127.0.0.1, on
an otherwise default system:

  $ ip route get 127.0.0.1
  local 127.0.0.1 dev lo src 127.0.0.1 uid 0
      cache <local> expires 599sec mtu 600

The MSS of new loopback TCP connections drops from 32741 to 548, and
DF UDP sends to 127.0.0.1 over 600 bytes fail with EMSGSIZE. A /32
address on lo is affected the same way. The exception lasts
ip_rt_mtu_expires and the next error renews it.

Skip local routes in ipv4_update_pmtu(). Socket-based updates
(ipv4_sk_update_pmtu(), tcp_v4_err()) are unchanged.

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv4/route.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index 02f043e67b71..9784b815d178 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -1138,7 +1138,11 @@ void ipv4_update_pmtu(struct sk_buff *skb, struct net *net, u32 mtu,
 			 0);
 	rt = __ip_route_output_key(net, &fl4);
 	if (!IS_ERR(rt)) {
-		__ip_rt_update_pmtu(rt, &fl4, mtu);
+		/* A local route only carries packets that are delivered locally
+		 * or sent on by IPVS, which updates the route's PMTU itself.
+		 */
+		if (rt->rt_type != RTN_LOCAL)
+			__ip_rt_update_pmtu(rt, &fl4, mtu);
 		ip_rt_put(rt);
 	}
 }

-- 
2.56.0


