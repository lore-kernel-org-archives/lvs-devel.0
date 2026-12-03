Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341497;
	b=I0WWQVIcietYNYwbk9KIVszrFxyb+zeoP8F2fSrTJV4ZGsXy+0f5UX6y/RenpD88JatU
	 oZimUm3nRAZ/JP/rqi8VJnBeaBiGEYaJQPF+EN2dEbDtL1Dgu/2yXA413WzgtBczSbLck
	 K4Jbp4UjZneyTAWa+tNyF2qDqnuCelg8jUlj5LtQuf02xR+HsD67qvL4RO1ayOsTJ1Akt
	 SqgzEkBcmldSf0Pou7pyV2xdUQVPagrbR/IJwIDEsxhV+1rb+3Ex3+ugd3n8LW/mWj65o
	 poBk1cV7Kto/JxXv5bQzW12BNiv1cwwx4C7esyD8eigMu5ZZ+m3IX76TEgp0q+GJlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=Np9UGoDb2qKPn2iFt3e8lzUc5bUSs8VxSfFqn71teqQ=;
	b=0/nZY4Kd//cAuJ2CXIkUjvbS1Ky6jgZLyO7zOM6kRajY9+x7rUFEaj0F9UqI3Yz7RnPT
	 8u6S3ObOB5COHJQtGpwDyBQVJI6YBRZYWlDcUfOYA1oYyul+kphxQ/A1sEOncIo6mxt7C
	 vqikOrYHtkMh931xAEbyb0S+UTuJv4B0QO6WzUgzUF+hlhxCu2irABve8NjUNOupscOJ+
	 Ax4LDovRtI5xgMRkLI+nmKH27lnH8AW8yb4vO7E3Ue+plhsvfzFrZjDKdRVArwWmd84xB
	 p6cBBI2aaFz/8zw7eLbK6APycjJKg9WbMFfIPsFeKYh11sFCxeaBE22PgE9BXlpdayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=fu+rgipo;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06190606A322;
	Thu,  3 Dec 2026 23:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06190606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=fu+rgipo
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id C18F221DC5;
	Fri, 04 Dec 2026 01:44:52 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=Np9UGoDb2qKPn2iFt3e8lzUc5bUSs8VxSfFqn71teqQ=; b=fu+rgipoPMid
	hmej21RKdLlJPDXdbF1R2TEr703srb/pbZZN2utPHjBxL67VQ8jZRNXfusNArvzl
	XNLaq9uEXPmgho8s2Nkfea356HdQYa20HU3/gtH7u5y7IpFs5ZTPfwf4VbR3ThtE
	rbwW/YoAm4w5nxCr2H//drptbX/mEkbEAiKfJQhUCsAydrl1taoNeRUcKA24Vj/o
	EQL37urM/vehYtR+gNIdxYWigbhG7mUAMW+2VpHbzq2wS5PARmUju37bbsEF9IaH
	Hyszpq6lnWmdq6bKXxPnuno2433mlWzJEwBae5lx1n59UE1ssOv8PdR/i1TrVKIj
	RG6eX1m3EYVqMBtiE23JlhVagjA3P+BVMKLlIAsd90uYkz11MkWJ4V4CgGDtAGpb
	voXED7LQDGEVkm/RAIAXFko5zTtiV0S7k1N5MGmDmUrR0/qaTgviH/JZ57/WMxfC
	hRUpMGBCQF0N86uujQiQBPivsRZFhhS/mpWFVq8JPyaDQlOe0A227M0sz332nUZo
	gn1t7Twm/2qi+dWy/0mA7K8JIeYG6Su0eGKv9ahmXg0pY+S24rwGai3Viu+8wJG/
	AAu/piH+cbq8fY9NUOp5wBdh3QwEyu4PlMqqXquG0RVqktfqs+lHUwg9pgtBEeFA
	mwP6jjTHgY4uzJ8GLsjglr1KUrZ/gvE=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Fri, 04 Dec 2026 01:44:52 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 1AF7B601D5;
	Fri,  4 Dec 2026 01:44:52 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B3NilV1103348;
	Fri, 4 Dec 2026 01:44:48 +0200
Date: Fri, 4 Dec 2026 01:44:47 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <jamessawyer@outlook.com>
cc: "horms@verge.net.au" <horms@verge.net.au>,
        "lvs-devel@vger.kernel.org" <lvs-devel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: IPVS: forwarded service traffic honours a forged (unlocked) ICMP
 path MTU
In-Reply-To: <179633379578.44577.12267838159508866647@jamessawyer.co.uk>
Message-ID: <085110d4-7f27-7105-ce7a-86c807123bd6@ssi.bg>
References: <DU4P194MB2971564ED6D50F3D437B05B2A74B2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM> <ef76e7e5-9040-bd0e-3d26-58dde98f6232@ssi.bg> <179633379578.44577.12267838159508866647@jamessawyer.co.uk>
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

> Hello Julian,
> 
> My report left out how the MTU gets reduced. Sorry for the extra round.
> 
> On Thu, 3 Dec 2026, Julian Anastasov wrote:
> > You mention inside client, is "r1 -> real-server:443" an UDP
> > client connection (r1 used as client address) or an UDP tunnel
> 
> Neither. The client is on the director's LAN and uses the VIP
> 10.1.0.1:4433 (NAT). The quoted datagram is made up: UDP from the
> director's public address to the real server's address, port 443. It
> matches no IPVS connection, tunnel or socket, so ip_vs_in_icmp() plays
> no part.
> 
> > Is it reduced outside IPVS?
> 
> Yes. With ip_vs not loaded at all, the same ICMP still creates the
> exception ("cache expires 598sec mtu 1000"). ftrace on the director:
> 
>   ipv4_update_pmtu <- __udp4_lib_err <- udp_err <- icmp_socket_deliver
>                    <- icmp_unreach <- icmp_rcv

	The rp_filter is not checked here :( It can drop
attacks on internal IPs...

> 
> udp_err_update_exception(), inlined there, calls ipv4_update_pmtu()
> before the socket lookup (4c3499f79f8c, "ipv4: udp: Create exceptions
> before socket matching"). Before that commit an ICMP quoting an Echo
> Reply did the same through icmp_err(). In NAT mode IPVS only reads the
> result: dst_mtu() in __ip_vs_get_out_rt(), and ensure_mtu_is_adequate()
> then sends the client "need to frag (mtu 1000)".
> 
> > The real server IPs for NAT and DR forwarding are usually
> > on LAN (no PMTU discovery to real servers), so a locked value should
> > work
> 
> Measured on Ubuntu 7.0.0-43 (mainline calls the same helper from
> udp_err() directly), 2 runs each:
> - Real server on a directly connected LAN: same result as the routed
>   case (route gets "mtu 1000", DF UDP to the VIP gets frag-needed and 0/3
>   arrive, non-DF and TCP are fine). The ICMP does not have to come from
>   the path to the real server.
> - "mtu lock 1500" on the director's route to the real server: forged
>   1000 and 551 are both ignored, for both topologies.
> 
> Without the lock, the default configuration is affected. If you think a
> change for NAT/DR is warranted, I can write and test it. If documenting
> the lock is enough, I have nothing further to add.

	Then lets change all dst_mtu calls, ip_vs_core.c has one
for IPv4 and ip_vs_xmit.c needs 2 ip_dst_mtu_maybe_forward and
2 ip6_dst_mtu_maybe_forward, no matter the forwarding method.
Ignoring the PMTU means the ICMP will be generated from next router
later in the path. And the IPVS admins can add routes if needed for
the tunnels.

> This was found and tested with AI assistance (Claude), per
> Documentation/process/coding-assistants.rst. The measurements are from my
> own lab runs.
> 
> James Sawyer

Regards

--
Julian Anastasov <ja@ssi.bg>

