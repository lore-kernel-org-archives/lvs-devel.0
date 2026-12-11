Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006014;
	b=nq24AupdGvOw8YBap10SG3c7TZmzVY+aNQX5lfHUmg8KXoshALsEgHdT534NcJRmklLe
	 gWzdG8bdb1/OJ0cDq5uQM7lQLXAcNenjZA0DQVkHlFptaDJ76h7LJAfSigx8hY+U8wieG
	 1Vmf3kW6dG9aXUPZJwmyBnvLw5qpBs72mhwuismpC1cThRLG6WRxcxKpsXnNXhI3jYWXQ
	 g8F9nkPnyicq2DH3SlGaGvj7wEuLdEAMPWjyvZs453grGr8b5TmtB8eX6AYMnp9Nfaw6o
	 teiPHjUhAurDCJS0IzK3dTRGZ974eBSCRmYs39CpK+NfjbFfF/z0OWfpWCrPoH71Njg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=iWsULV6cu6gEI3IrsttqeEX9bkPvYMaUQoLWzxT0T8Q=;
	b=vc/f0n0jEouLB2019/PsCDoW0k5SGJzsoo5kT3E73jl4yHxj/Fqa42xZ7l9b36bfPei2
	 xNGOkUuLGTbnPGANeMg36AHKIaFXpdmtXdbkbDzHXXDHt920rTB8zdghvKMBArh3dG2g7
	 1dSeFire/dp6753xzaL7DU5D44mPnaqA08K5iv7D7feA3AjNtUfghTLZxPX62Bws0riux
	 T02OOCce3gr2QTmAbhV5thGjFZk4p/NMBf0MSx++sDY7ZOagcHPDXg/VkpfmOBKULaGOe
	 AogqBWhsOSAIS/XbQhMF8vaOU++rChm80cSLngSCOeGFQm0VTo/uTrL1gJNKusTGkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=ircv5S6u;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E82C606A31A;
	Fri, 11 Dec 2026 16:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E82C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=ircv5S6u
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 329AF2144D;
	Fri, 11 Dec 2026 18:20:05 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=iWsULV6cu6gEI3IrsttqeEX9bkPvYMaUQoLWzxT0T8Q=; b=ircv5S6umgUP
	Nbe0tWJJjG8iveqs/9lPs8x2eqgEKHfTox6DFSVSVqdAnDxe5bhJiqG+hBvzl9Dy
	vD9tRMgZ342zLigRrhlYQnR7XAxYV2mUC6breZQCXUBH/5LbxBwUMroNsrQ3M4lY
	gc0wheya9EMEOnxy3I6X9ac+IXigAsmnAxRKVeKZ/g1xBmiinEhTgCDZvDHpD3e6
	yQLIJL3yT5hG1o1FwJkEQktBB+OIgAcq7UoZtuqoKHAidX34Gv6gtC2BfSUTLsJN
	xGH8XHWtukj92jmlCoZG7O/Zyo2mPiQ8jQS0jryqKImFYn5hXZDQFGsMvdysNPgo
	WrSOM1Wr8hq5NLYhEwO5TC60nTEHvtf/c54jdtqvPvvTWe7rn6l/OWXO0vZtbDZM
	OKM5UZcF1t/CQMxwJ5aTrSaAJuDNwVlDulQwL3ozKyPO3tHBy8ErDhvLLMUV/u4b
	0gFUKpbqlPWc74qVUQ4jPxOB2yfgYsx1QyJQxZv65CRPXXO6CI+LLNJjmDyLorL4
	pSVGdV1xuRIsuWsZJTrKjPeFEklMY7dA9DY9w/b7UQ5yGWgm11xI1rK2BCwzbxOV
	dfTFPLHsiIG9KN+dP8aDgnnLMmMzIuyfnoo6k78GbCdPjCleOvhxWgpvj0esihTt
	TRujSeLF6Ow370rWb9EP/3e2P7AKQus=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Fri, 11 Dec 2026 18:20:05 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id BA1326031F;
	Fri, 11 Dec 2026 18:20:04 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BBGJrJN068820;
	Fri, 11 Dec 2026 18:19:54 +0200
Date: Fri, 11 Dec 2026 18:19:53 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <james@jamessawyer.co.uk>
cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
        lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates
 for local routes
In-Reply-To: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
Message-ID: <9c594deb-86c2-bbb4-67c4-8e6a87a7dd07@ssi.bg>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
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

On Thu, 10 Dec 2026, James Sawyer via B4 Relay wrote:

> The socket-less PMTU handlers, ipv4_update_pmtu() and ip6_update_pmtu(),
> apply the MTU from an ICMP error to the route for the destination of
> the quoted packet. They do not check whether that route is local. So
> any host that can reach another can lower the PMTU of the other host's
> own addresses: 127.0.0.1 and addresses on lo for IPv4, and the host's
> addresses and addresses on lo for IPv6 (not ::1). One error lasts
> ip_rt_mtu_expires / ip6_rt_mtu_expires and the next one renews it.
> With default sysctls this takes the MSS of new loopback TCP connections
> from 32741 to 548 and makes DF UDP sends to 127.0.0.1 over 600 bytes
> fail with EMSGSIZE; on IPv6 the local MSS goes from 32732 to 1208.
> 
> This is an RFC because commit 097576468448 ("ipv6: allow PMTU
> exceptions to local routes") allows exceptions on local routes on
> purpose, for IPVS with a local client and a tunnelled real server. As
> far as I can tell IPVS creates those through dst->ops->update_pmtu(),
> passes only outer tunnel headers to ipv4_update_pmtu() and does not
> call ip6_update_pmtu(), so these patches leave it alone. Julian, is
> there anything else that relies on the socket-less path for a local
> route?

	IIRC, that should be all for IPVS because ip_vs_icmp_xmit_v6()
does not send ICMP for ICMP errors. But see below for ip6_update_pmtu().

	For your information, there is a pending patch that reduces the 
set of dsts that will get the update_pmtu() indication:

https://lore.kernel.org/lvs-devel/20261120174405.93587-1-ja@ssi.bg/

	For the remaining dsts they will get ICMP messages sent
from ensure_mtu_is_adequate(), so ip6_update_pmtu() still can be
called by udpv6_err_update_exception():

https://sashiko.dev/#/patchset/20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22%40jamessawyer.co.uk

	These exceptions reduce the MTU from local client to
VIP when the packets are forwarded via some tunnel server.

	As you noted, ipv4_update_pmtu() is called with the
outer header (tunnel endpoints) in ip_vs_in_icmp() while 
maybe_update_pmtu() uses the original dst and sk as used by
the local client.

Regards

--
Julian Anastasov <ja@ssi.bg>

