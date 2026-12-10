Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913539;
	b=NdWD/DTsixIuYvJmlxjVg9TW4h0RDvvpx9PommsGqhyxjbKWbqgMyCrTjb3w7Mw02q/+
	 4XWHb2hIZ2Qz+CnG1xEXwcR4ZVzHjB8ETIBZVeTMPBKmzVX2NhGYyxKHPS3QNCAk28RV9
	 oiRciuXViDEw28SsurwbvYK1tH0y1EIlUh6ghLWdrmUXZ9lMvJa2boQJZwd6n0zPxMcnC
	 Fdw7bYGfM9US7cJKrboVJeF5eaLfcbQvpzm1O+u6IZjvKX8qMBDn8N2KYAU7SS79ryDMz
	 Kd7rzffAa3znHj+HYGQRbzzF9N4iE/lBNrherZkw19oDVz1MXQWPWzJJaqRDaQQy51w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S/dcHhtNg2HjGBxBFT5P2Mn2nsKqhegfVPy+7cUtmqQ=;
	b=CZMfd4deHgvmcg18jqWj0t/GXw7hNIJZjGDrEAKofVRSuJE8z+D0/W/1TaaJkO4pN0Gq
	 bhCyg348cAiHZx8DLEEQqD+8+3TXzWWKUoCjBa+Ds/YZ4oAZwGOLnNx6xLJG3W0PXBoYY
	 mN8Mh45uyXzNAlA4Md4Z1q/KqVydhLqG3jPuJ15ZB84sZuLNhfVISQIl/0PdfgNHi6C5X
	 yaaPiSxy2AFqOYKbwYJOuxat8FY5ueYv7h8u/Fo5aQudPsJ1iHaHsaryNeIstmsSuNaL6
	 pdhcp7Ubt2OaNBYkbyaybYdQ1qJkuNcWUpJJd2+19Pj38u/2lvKJlvV/rnygFlTYVMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nme4InZ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE466606A338;
	Thu, 10 Dec 2026 14:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nme4InZ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796913539;
	b=YRI/EdehuwQbOjY31XfBdMjLVPAk8y0UcOIM9urKXcOAYBNNSxogWdngVZPOeUQUIfiM
	 9xUnQ5lEnc9tDtsgTO1SbaY4j0S65z4BwucEqpzOr9DHtvW1j8CjsfEDyhHRELXB4EKzm
	 FZP/QDiQC99uBhmsiDk6MNfPcYIl/3w2FnZ+L6swiRhft3qxIdn6J3NniK/K2TjY4sFXG
	 owUTYI2aQQFudKMUaMFCS5t6fKQQcwgP52C6QFDqVw00sEVkAIfLfxPv4/zDLFEHBtaRC
	 TRSmgdMY7VtjP5DV/QyyjI8qC3HrmLkS6a0hs+4E4BxFeWvu/XtRlmTofdvQGbqIbfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S/dcHhtNg2HjGBxBFT5P2Mn2nsKqhegfVPy+7cUtmqQ=;
	b=vbM3O6DnmYnq4XPLfoyV6w+L5RrBGYYX+HZ9EQChxhlEBx/9Ay6lYoJwGp0XVCWMTXxI
	 Orb8kNz0F3IO/rD7UYCF5vTw3cFKfIYd5d+8H0Hx9hOtSPhyx6HtQJu+Kow41MrqhYMqt
	 YCvs94PONyHl0gzINebk5HStrSoOPxYedUUi5qbhxgEbcUEKOq1Awfm0IIkpFoysM2a22
	 FH40lWBSgMAmdllqM+4LC7Rcwt5LSy7q1O07YgA60E7oZllZoAMFAYB1y8liVHgSuu/UW
	 031pm/zns8U5STcqim8d0EtxmSNxeRq0o4apZMiYUU1tyC+zp+bT9o6+jXE6TQA75hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F6E41F0092B;
	Thu, 10 Dec 2026 14:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913539;
	bh=S/dcHhtNg2HjGBxBFT5P2Mn2nsKqhegfVPy+7cUtmqQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nme4InZ9bv/sI5nWGztZeOgbBIcZNLKpcyhagnky4XKnByr8hJNl/2PqfQp6z+Ow4
	 oVxa11JQTuYkMu9vihilqhxgp6QsERIW9xr8U0PRHIWjDgBJdPKnjO/sQO0SVKPxWv
	 OsUB7yC0Wa7H2ZfbEpbKAKCUQI0GXpKPB+eGTirAWrDk6ElFoywQ4Z3BUmz4LlrkDw
	 fSfLWx6pLbD5l7VBj4YhKaoHaYsJjxiVolY/B1V6VNeRyxjUykkS4Ajml0nSB6psQD
	 cCJn67tSJ2u7KnIyK/aytkBb+iNenszM7HzRHPLZ6LkPRR45DNEXrjQwA++Q6rnMH0
	 m90wB2qb/NKIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 970CD520FD;
	Thu, 10 Dec 2026 14:38:58 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 10 Dec 2026 14:38:54 +0000
Subject: [PATCH RFC net-next 2/2] ipv6: ignore ICMPv6 PMTU updates for
 local routes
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
Message-Id: <20261210-local-route-icmp-pmtu-v1-2-7ea407a05d22@jamessawyer.co.uk>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
In-Reply-To: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>, 
 lvs-devel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913537; l=1679;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8fU9iIAqRNqWgD5zp4gJO8POIW0KWo3/2FyCOb/PXRs=;
 b=72+qishSGxKRDkaxXehVKc087gVyOSAjk04Pgzldn5H87jmGhK1dJD6PipfHZJ/iHBx2QAXWp
 1PLRBisEW80BW5l8Doxxpga8HDWtuO9mOJozpwRlnXu1wrNFLPsnxZC
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ip6_update_pmtu() does the same for ICMPv6 Packet Too Big messages.
icmpv6_err() calls it for any quoted ICMPv6 packet, and the tunnel
error handlers call it with the quoted outer header. Since commit
097576468448 ("ipv6: allow PMTU exceptions to local routes"), local
routes accept exceptions, which IPVS needs for a local virtual IP.
IPVS creates those through dst->ops->update_pmtu() and does not call
ip6_update_pmtu().

One Packet Too Big, MTU 1280, quoting an echo reply from one of the
host's own addresses to itself:

  $ ip -6 route get fd00:a11::2
  local fd00:a11::2 from :: dev lo table local src fd00:a11::2 metric 0 expires 598sec mtu 1280 pref medium

The MSS of new local TCP connections to that address drops from 32732
to 1208. A /128 address on lo is affected the same way; ::1 is not.

Skip RTF_LOCAL routes in ip6_update_pmtu(). ip6_sk_update_pmtu() and
the TCP path are unchanged.

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv6/route.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d3c77941d2cf..1a326689c77c 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3020,7 +3020,10 @@ void ip6_update_pmtu(struct sk_buff *skb, struct net *net, __be32 mtu,
 	};
 
 	dst = ip6_route_output(net, NULL, &fl6);
-	if (!dst->error)
+	/* A local route only carries packets that are delivered locally
+	 * or sent on by IPVS, which updates the route's PMTU itself.
+	 */
+	if (!dst->error && !(dst_rt6_info(dst)->rt6i_flags & RTF_LOCAL))
 		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), true);
 	dst_release(dst);
 }

-- 
2.56.0


