Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878855;
	b=VstarV8tsNJPtTRmcIjPQh47JGETH6jLI0PHmbaVzeBU4oK8kRgSWdUhaOFDe8JUzTc/
	 mCArC3SNqT53cfHHLCiqes7SH44zrY8sD3n6yy4qzstOi0/Un1X5tFkHYI79rYJ7HiC1h
	 +PFRf63MmW4JzNeslwYKjwi6oBtBIFCNV+UV0BYinsR+gGiQmelV8OcT5zORwfC9sWNNA
	 Avn+oBwf9qQFyrKcIMb6PjnyAGKdNJIE2Kfa40njmgZMXxP2q6IsJRgDb2jAXmlapCwto
	 Y3VJwR3oGc0u8EYWEUGRTjtcBAPfUBXtuEMDYWFPgT69/TKIogAlWdpK/nI0ofN4s2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=HY+C7zoKuoD/GgESRj9Xg3W+eW99Oo4ujsnlwDFA8XM=;
	b=RbhDxx1ecTv342MqIi17f9jq9oW3W+a1a7o+HhNz7LtvFofv33w974o1kSvLu6sy9m8r
	 ylWU9DagG8OonBA+QzW0xjWVgsHXSg/tzTAH24LMolGM0tfska2kvW66KoJHmdOKQX1vN
	 6Z5tJhhi8VIXRoaESSj3B3Yr6yLfyGbYaCvCD9L0Zs3xTCLD7czxZfJAKeEXRLhm1faXh
	 5VHVncKiduvqyDuMtbNYXZjL0NZOF5eQhcLg4Hb8lABy0B502DvlGUHGSHiLW/vfGhYWc
	 VWDiQfiLxCJjSqNsEnc17pKygPqeoB3qmaviem5ra1kYX495mKvER8A2AbGsJJzqa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=ASFjdUx8;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BFD606A323;
	Thu, 10 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BFD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=ASFjdUx8
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 646FF208D4;
	Thu, 10 Dec 2026 07:00:51 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=HY+C7zoKuoD/GgESRj9Xg3W+eW99Oo4ujsnlwDFA8XM=; b=ASFjdUx82Rl6
	cCcDNPt+DoNUPK8OHxUZ22ljPMLiKmokJxvEbmYWZJrtar3x+vjIB0JMdmO1TB5k
	7RU9359+6sejrjKaej9gQQT3Ublkq2AkPQi4v9QJpwMJKJYHqZJOVQAW+MPv5tpe
	/FTdDklRYq2RXSxg029xm2oYQ6LxagoSdA1uZooL3rVEeOL+TUCKIWdGPzsagbjr
	e1EsXgv75s3wgCzebQob7RX965PQmi2wCkwa/Pgln3PGajkzwiRK/Y+KzG27RoK9
	aV/bQjWpf/0gxezMNEhlbqFnKyHp4yngIQsFXWPRd1Hf6AJUa5asMpdplSjrzjWu
	qgj3STXFXYlQR2JOidnhuAYVo0MyD9C6jUtZVhsbRNqlgLBu4WbcUc0ET96XzteN
	BJmIYhkL+yGS4vKue2BIetBWj410vPYsBK89l+c4qIoObefPoz6UM57ORdFz925J
	+LW+Ebk5NIv+n/tfJqJZg8AdEr5rKRiVVMl2ovV0H0/duypsmg9gjzRo9LPSEelh
	qJjUlZ8nZFDEz0txz1J2OeSRhSS1IOCV+ia3epqh+TK0nUHY0swnyQ9CEufLr7Kx
	v6rFLHLCidTUnz0g2cbBkKAhGlQUiTFrtPYkc4DOuvE6mWAqx4G6kL5jmtNYTiTj
	bDX/mIQrpdELP9A0/eK1pWUIqb/Hk/g=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Thu, 10 Dec 2026 07:00:51 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id E273D60372;
	Thu, 10 Dec 2026 07:00:50 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BA50jYG007865;
	Thu, 10 Dec 2026 07:00:46 +0200
Date: Thu, 10 Dec 2026 07:00:45 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: zhuorao yang <alex000young@gmail.com>
cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH net v2] ipvs: inherit forwarding fields when binding
 hashed connections
In-Reply-To: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
Message-ID: <c5a7ac56-3cd8-f64f-2693-29408dbe7e8d@ssi.bg>
References: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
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

On Wed, 9 Dec 2026, zhuorao yang wrote:

> v2 now follows Julian's suggestion and treats hashed connections like synchronized connections when inheriting forwarding fields from the destination.
> 
> >From dd441a3be7713fa67a9d450b70b5890cca3aafb8 Mon Sep 17 00:00:00 2001
> From: zhuorao yang <alex000young@gmail.com>
> Date: Wed, 9 Dec 2026 18:02:54 +0800
> Subject: [PATCH v2] ipvs: inherit forwarding fields when binding hashed
>  connections
> 
> ip_vs_try_bind_dest() can late-bind an existing connection that is
> already hashed but does not carry IP_VS_CONN_F_SYNC. The current
> non-SYNC path only ORs the destination flags, so an old forwarding
> method such as BYPASS is not replaced by the destination forwarding
> method.
> 
> Treat hashed and synchronized connections alike when inheriting the
> forwarding method and NOOUTPUT flag from the destination. Preserve
> IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in the connection
> flags and update hashed connections through
> ip_vs_conn_change_fwd_mask().
> 
> Fixes: f20c73b0460d ("ipvs: use more keys for connection hashing")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>

	Patch looks good to me for the nf tree, thanks!

Acked-by: Julian Anastasov <ja@ssi.bg>

> ---
> Changes in v2:
> - Treat HASHED connections like SYNC connections when inheriting the forwarding method from the destination.
> - Preserve IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in cp->flags.
> - This addresses Julian's note that a non-SYNC connection can already have a forwarding method such as BYPASS.
> - Link to v1: https://lore.kernel.org/all/20261201110012.77694-1-alex000young@gmail.com/
> 
>  net/netfilter/ipvs/ip_vs_conn.c | 17 ++++++++---------
>  1 file changed, 8 insertions(+), 9 deletions(-)
> 
> diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
> index 83d8a9153a34..bdc5b4d2e755 100644
> --- a/net/netfilter/ipvs/ip_vs_conn.c
> +++ b/net/netfilter/ipvs/ip_vs_conn.c
> @@ -1122,7 +1122,7 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_dest *dest)
>  	if (flags & IP_VS_CONN_F_TEMPLATE)
>  		conn_flags &= ~IP_VS_CONN_F_ONE_PACKET;
>  	/* Bind with the destination and its corresponding transmitter */
> -	if (flags & IP_VS_CONN_F_SYNC) {
> +	if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED)) {
>  		/* Synced conns are hashed, so they can not get this flag */
>  		conn_flags &= ~IP_VS_CONN_F_ONE_PACKET;
>  
> @@ -1134,17 +1134,16 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_dest *dest)
>  		/* connections inherit forwarding method from dest */
>  		flags &= ~(IP_VS_CONN_F_FWD_MASK | IP_VS_CONN_F_NOOUTPUT);
>  		flags |= conn_flags;
> -		/* Changing forwarding method for hashed conn can
> -		 * happen only under locks
> -		 */
> -		if (cp->flags & IP_VS_CONN_F_HASHED)
> -			ip_vs_conn_change_fwd_mask(cp, flags);
> -		else
> -			cp->flags = flags;
>  	} else {
>  		flags |= conn_flags;
> -		cp->flags = flags;
>  	}
> +	/* Changing forwarding method for hashed conn can
> +	 * happen only under locks.
> +	 */
> +	if (cp->flags & IP_VS_CONN_F_HASHED)
> +		ip_vs_conn_change_fwd_mask(cp, flags);
> +	else
> +		cp->flags = flags;
>  	cp->dest = dest;
>  
>  	IP_VS_DBG_BUF(7, "Bind-dest %s c:%s:%d v:%s:%d "
> -- 
> 2.56.0

Regards

--
Julian Anastasov <ja@ssi.bg>

