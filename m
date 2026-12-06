Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588132;
	b=hEytPRbtU6TnZMl89E85WpTRw0mtZ6dNk3WtOWpTntZ3nRgBK9D9VwbwXgIB9Wjkczuz
	 ++/2kRxhvePrCdTV4Pm2qSMOjtNpxJei57D08Rh6kQm5zGlJ3P7SvZkksp2YWu7N8hWxC
	 WO7EoWhuppDBCaJ+L3907ptVPdZTIPtQupAv8P2In064KKFxk+FjaOPltXCuBZYuu9oyr
	 W8WBpMux1ix4sC2yzkUvn7E/MjOP5/c2TumUaG+3QaWIp0nRn9Ry7l79KMNWpLVGdkuZ4
	 E7LefPLuY3DX6e4/iegvV+p4txHNkkN/qB/qmF6Je6I1pCxrMZt8loLOae3o1ZN4zVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=KG6uRnQ1n8olbfSbWRdbNQOGt3/nps5G8WckTb54IpA=;
	b=0O2VrHSK3n0MBLVhbQ1nsLnA/LOpOj8ZeTC/bFWeR1IKRy/zNKo/TVy/rpSuHL6Zk3RY
	 V+4OdTu5cUdBRVIOeIRNZm65q8OrMurE+zR6Dsak3TqeA7o10arO9GddT493IAOONgmy8
	 rLTC+tm9fditlWI35arxFBq3SzDRKlwdnCZVoFP2MQqCoQXWpxf3g6RthizH6rt3xPFPd
	 yJ2YQ9R5kH+RrsghIsuJAKyXcoUjRv4cQyudrA6ve5gAmSkF9VfIwemand6PGuyhDY0xL
	 3R555mdGRgtFHd4VWxcqowSZq7UaIp1CND5ciBeDPG//xWsvmomuVwc+Wx9+Zuw7NwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=tI1A68mA;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1DA606A31F;
	Sun,  6 Dec 2026 20:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=tI1A68mA
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 1951E20FD4;
	Sun, 06 Dec 2026 22:15:29 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=KG6uRnQ1n8olbfSbWRdbNQOGt3/nps5G8WckTb54IpA=; b=tI1A68mAtyl+
	P5iUe8++tKImzL8FzvWUxNkaYm97Juw48Avs01rgINDogw+O/qhRH9ilE34NwT6Z
	KaFlQLcEQj5HrACvco1GPhXIJRN1zGnczva7uCu4ccHv5+jCXH9zRIJmX5P0WeBC
	t1CYBlSF8FABChFCRcpplw0NFsH4nau50Xq7vevo/fhUhDP2Kr/i6axt4EksYyJc
	0d2G6u1wHcFERomc9wjmrnfxta3mGwZ8B9Z8clKMpvY2RhjCi1v+iEl2s6XUprUf
	67UmhfM9Q6cnI53oLLQI6k3Ii1Yh6QS2LrsemRgFoN1vtni2UOwBzGyhnIJ8dMpx
	I1jOMMSRfjh/+zXHQKvZ9Y8fIXXQPWaBjp0BjP4H5QvEgG/iAZdYCqhEYHLYAPOQ
	rZKef9r/n7nJZ8wFBW5k3ZI0b0aldycx3a2GVm0kk6XMGMQP9J8e89fzR0NDTy1N
	4vbjECdmhx1AmUceC7IU5d6CWemiiRfWkQbFbH8CdHPxgw4CfwEOKRGrQMlzht4A
	hm309ueM/njo7hi19vOOlBoOKYZIXrF7f18xCgY9p80w75fXojJMFUWthwJq2UPe
	5WZ2PIBuUZDqP6b4pftHvAPpohTlYsPtoVCJRDcf+zcSnXyRMWI1ez5APccKeLsj
	eaeD/YCFRi8GR5o2MlRCXh97pkzqdPs=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Sun, 06 Dec 2026 22:15:28 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 7BECF60978;
	Sun,  6 Dec 2026 22:15:28 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B6KFOpc088483;
	Sun, 6 Dec 2026 22:15:24 +0200
Date: Sun, 6 Dec 2026 22:15:24 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: zhuorao yang <alex000young@gmail.com>
cc: Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination
 binding
In-Reply-To: <20261201110012.77694-1-alex000young@gmail.com>
Message-ID: <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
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

On Tue, 1 Dec 2026, zhuorao yang wrote:

> ip_vs_try_bind_dest() can bind a destination to an already hashed
> connection without IP_VS_CONN_F_SYNC. The non-SYNC branch of
> ip_vs_bind_dest() changes the forwarding method directly instead of
> calling ip_vs_conn_change_fwd_mask().
> 
> A change between MASQ and non-MASQ changes whether hn1 is linked.
> The resulting stale or missing hash node can be accessed by connection
> lookup, resizing, or expiration after ip_vs_conn has been freed.
> 
> Move the hashed-connection update outside the SYNC-only branch so both
> late-binding paths use the existing helper.
> 
> Fixes: f20c73b0460d ("ipvs: use more keys for connection hashing")
> Signed-off-by: zhuorao yang <alex000young@gmail.com>
> ---
> 
> Vulnerability report
> 
> Affected versions: Linux 7.4-rc5 and 7.4-rc4; vulnerable generations are
>   kernels with IPVS double hashing introduced by f20c73b0460d
>   (v7.1-rc1).
> Trigger conditions: IPVS backup synchronization must be enabled,
>   ip_vs_ftp must be loaded, and a TCP:21 service must have a DR/TUN real
>   server. An unauthenticated sync datagram and FTP PASV flow can create
>   and then late-bind a hashed non-SYNC connection with dest == NULL.
>   Configuring IPVS and the service requires CAP_NET_ADMIN; injecting the
>   remote sync datagram itself does not. Related work: 712d2993bea5 added
>   ip_vs_conn_change_fwd_mask() for the SYNC late-binding branch; this
>   patch covers the remaining non-SYNC branch.
> Reproducer status: Same-version Linux 7.4-rc5 KASAN QEMU: unpatched
>   kernel produced 15 slab-use-after-free reports (13 reads and 2 writes)
>   in conn_resize_work_handler/ip_vs_conn_hashkey_conn. With this patch,
>   bind removed hn1, expiration and forced resize completed without
>   KASAN, and the kernel powered down normally. The test harness drives
>   real IPVS connection and destination-binding code; the final network-
>   only FTP/sync injection chain has not yet been demonstrated end to
>   end.
> Reproducer material is intentionally withheld from this public message.
> 
> AI assistance: DeepSeek identified the issue and drafted the patch.
> The submitter reviewed the code and certified the Developer Certificate
> of Origin.
> 
>  net/netfilter/ipvs/ip_vs_conn.c | 15 +++++++--------
>  1 file changed, 7 insertions(+), 8 deletions(-)
> 
> diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
> index 83d8a9153a34..ad3671288b3b 100644
> --- a/net/netfilter/ipvs/ip_vs_conn.c
> +++ b/net/netfilter/ipvs/ip_vs_conn.c
> @@ -1134,17 +1134,16 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_dest *dest)

	Should we instead change the condition as suggested by Sashiko:

https://sashiko.dev/#/patchset/20261201110012.77694-1-alex000young%40gmail.com

	if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED)) {

	because we try to re-bind only on sync message.
It is even valid to check just for IP_VS_CONN_F_HASHED.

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

