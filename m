Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060000;
	b=L5AtnuOjL8jU6pd/pg8O2rV4sRxyA6v73POo8muk2nKZJc/NTbaFBsR2OYWX+OgG1US0
	 dl52l3ha7CERAvoH/Fjnn0PcW4J0pY2sP6SNNMWxlBAEqNwngMO+omqlqIuyuQtHJga2c
	 uUoeJn64JYIEo0wDB69L3xI8tNZlJbW7Wb8G4fNTfPZec7qBv5hrmHm5m5TBEnTGJo+B2
	 rQLG8k7D9zoeYIQtx88MTkh9l6JRsSgPQdLK6BZAZVzOWimh3XuGct9pr2ab44DLoEinm
	 qAH0GUrPGEnXSlzyLN0cXnHu+LOTEntIIE+DJ/Zj/xZvheWkz5gaGUlvRSSpZjTV35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=FGv1a5A4+8rUES9jtSH4fjulnL8psRviGyMPeOJc73s=;
	b=3Ax2pvYBwO2xER49n4ViLllIcOjlnXngNcdnMefFS5i29I9rM87Wx2y970K0xRngsFP1
	 YAc/Q+aIqf0Zjl6ptfF46UlhB7Vy+fcPe9JbUdrYyRxRBoAvzQ1Dapq877Jw2tsiJ5kfJ
	 XpMka6KTOxcDB+8MVMq8b1LdqP85nKggY5hnuK8tHls6OgeK48hb9FnxTVzSTfNAcmn3Z
	 oWDdsn073uDp1uLLl53LhaMQ3fue2qcBmc9XnJvyJybQSX0xyd1EWIDNn45V32Kaz9pWS
	 jkt27N3CkjqHAPTEJXFSkGQnznltVxlaOLrMOLGXaE47Ik5zD22GmV0S8kLifv7lPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=v9eNbljw;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C28606A31A;
	Wed, 23 Dec 2026 21:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=v9eNbljw
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 8135422A3B;
	Wed, 23 Dec 2026 23:06:29 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=FGv1a5A4+8rUES9jtSH4fjulnL8psRviGyMPeOJc73s=; b=v9eNbljwOD6M
	wbNtsdPhKJatVmGTRKDcla8y15Upu6AuAmkp6gkU0XY8ntrlubiUQha/N1d7xXJE
	z2WuStA20vfo9HF3gYXqpMCj47IOizWvfLCuBeTctw58nNzG22nyzS+nFCOjJH/7
	WmjSa4O0hHogRflhf5HVxd1sIPWzcDgcXB0rhc4Eh6oC8rONWkCZsHWjrx/Z/YHu
	fszxd1WqG/JUmSLHHUBozt2M0BN5+yE6ZYqlh+Oisn/5PW/+2alaTJnB8BwF87IU
	H9VL80qFT+pdmBOLMnbYibCOnUgbSoQOI7KrlNW9p83r0WrnhPjpW+/QFs3NnN7K
	EY8neHrKSyg9tRQ2ddbQ57+lZ9ApFUWFLp0h5ewrr2ILhNfYJs5kU1rW2MVEGrwR
	I77VDfvx8U7LP1KjSeBVgrhKRXN5eiPhPG9eSfz8y/BraxTs3nox5HMcJYtd8JxL
	ICvvJLdeLMmONwhJD0p23GIfhQU2qDPpjGbvtQZQDUkD4nD8cEtnD2HYzdJBn3JE
	js8r9088bzB4AUvBPS3cO+rvyUEUiNFgB5AK2HzJV52JQcK2MF0qqZWGh2SnJjfb
	jkpnLTgZsWZybuwAfeMghlwgpfIyWadtcPv2wG4QLKGMhKNXRyreU6b1oVjvMNsd
	vq/lrIMXeSoetjzFuzU+XpeaBHnozkQ=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Wed, 23 Dec 2026 23:06:29 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 223EE609F9;
	Wed, 23 Dec 2026 23:06:29 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BNL6G87084365;
	Wed, 23 Dec 2026 23:06:16 +0200
Date: Wed, 23 Dec 2026 23:06:16 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <james@jamessawyer.co.uk>
cc: Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR
 caches
In-Reply-To: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
Message-ID: <e505a1cd-a1ce-f49c-ff3e-74b07740658a@ssi.bg>
References: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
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

On Wed, 23 Dec 2026, James Sawyer via B4 Relay wrote:

> From: James Sawyer <james@jamessawyer.co.uk>
> 
> ip_vs_lblc_hashkey() and ip_vs_lblcr_hashkey() pick the cache bucket
> with hash_32() of the packet's destination address. hash_32() has no
> key, and an IPv6 address is first folded by XOR-ing its four words, so
> anyone who can send traffic through a fwmark LBLC/LBLCR service can
> choose destinations that all land in one of the 1024 buckets. Commit
> 2a3c3de660f9 ("ipvs: bound LBLCR and LBLC cache growth") caps the cache
> at max_size * 3 / 2 = 24576 entries, but one bucket can hold all of
> them.
> 
> A packet for an uncached destination walks its bucket twice: in

	... and calls ip_vs_lblc_hashkey() 3 times. Can we call
ip_vs_lblc_hashkey() once and to use the bucket id as argument to
ip_vs_lblc_get(), ip_vs_lblc_new() and ip_vs_lblc_hash() ?
Because siphash can cost tens of cycles... Same for LBLCR.

> ip_vs_lblc_get() under RCU and again in ip_vs_lblc_new() under
> svc->sched_lock. Once the cache is full no entry is added, so the same
> uncached destinations can be sent again and again.
> 
> Measured on a 2 vCPU x86_64 VM running a 7.0 stable kernel that has the
> cap, with the modules rebuilt from v7.0 sources plus the cap (and plus
> this patch for the "patched" rows). The service is fwmark-based with the
> usual "local 0/0" policy route, the cache is pre-filled with 24576
> entries, and each figure is the mean ip_vs_*_schedule() time over 2000
> new destinations:
> 
>                    spread over buckets   all in one bucket
>   LBLC                     4.2 us              970 us
>   LBLC, patched            5.2 us              5.4 us
>   LBLCR                    6.1 us             1028 us
>   LBLCR, patched           6.3 us              6.6 us
> 
> Unpatched, about 1000 one-byte UDP datagrams per second keep a CPU busy
> in softirq.
> 
> Hash the whole address with siphash and a random per-table key, as the
> connection table already does.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
>  net/netfilter/ipvs/ip_vs_lblc.c  | 21 ++++++++++++---------
>  net/netfilter/ipvs/ip_vs_lblcr.c | 21 ++++++++++++---------
>  2 files changed, 24 insertions(+), 18 deletions(-)
> 
> diff --git a/net/netfilter/ipvs/ip_vs_lblc.c b/net/netfilter/ipvs/ip_vs_lblc.c
> index e1111c3b2721..949cb270664f 100644
> --- a/net/netfilter/ipvs/ip_vs_lblc.c
> +++ b/net/netfilter/ipvs/ip_vs_lblc.c
> @@ -42,7 +42,8 @@
>  #include <linux/kernel.h>
>  #include <linux/skbuff.h>
>  #include <linux/jiffies.h>
> -#include <linux/hash.h>
> +#include <linux/random.h>
> +#include <linux/siphash.h>
>  
>  /* for sysctl */
>  #include <linux/fs.h>
> @@ -99,6 +100,7 @@ struct ip_vs_lblc_entry {
>   */
>  struct ip_vs_lblc_table {
>  	struct rcu_head		rcu_head;
> +	siphash_key_t		hash_key;	/* hash key for bucket */
>  	struct hlist_head	bucket[IP_VS_LBLC_TAB_SIZE];  /* hash bucket */
>  	struct timer_list       periodic_timer; /* collect stale entries */
>  	struct ip_vs_service	*svc;		/* pointer back to service */
> @@ -145,16 +147,16 @@ static inline void ip_vs_lblc_del(struct ip_vs_lblc_entry *en)
>   *	Returns hash value for IPVS LBLC entry
>   */
>  static inline unsigned int
> -ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
> +ip_vs_lblc_hashkey(const struct ip_vs_lblc_table *tbl, int af,
> +		   const union nf_inet_addr *addr)
>  {
> -	__be32 addr_fold = addr->ip;
> -
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af == AF_INET6)
> -		addr_fold = addr->ip6[0]^addr->ip6[1]^
> -			    addr->ip6[2]^addr->ip6[3];
> +		return siphash(&addr->in6, sizeof(addr->in6), &tbl->hash_key) &
> +		       IP_VS_LBLC_TAB_MASK;
>  #endif
> -	return hash_32(ntohl(addr_fold), IP_VS_LBLC_TAB_BITS);
> +	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
> +	       IP_VS_LBLC_TAB_MASK;
>  }
>  
>  
> @@ -165,7 +167,7 @@ ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
>  static void
>  ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
>  {
> -	unsigned int hash = ip_vs_lblc_hashkey(en->af, &en->addr);
> +	unsigned int hash = ip_vs_lblc_hashkey(tbl, en->af, &en->addr);
>  
>  	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
>  	atomic_inc(&tbl->entries);
> @@ -177,7 +179,7 @@ static inline struct ip_vs_lblc_entry *
>  ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
>  	       const union nf_inet_addr *addr)
>  {
> -	unsigned int hash = ip_vs_lblc_hashkey(af, addr);
> +	unsigned int hash = ip_vs_lblc_hashkey(tbl, af, addr);
>  	struct ip_vs_lblc_entry *en;
>  
>  	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
> @@ -356,6 +358,7 @@ static int ip_vs_lblc_init_svc(struct ip_vs_service *svc)
>  		return -ENOMEM;
>  
>  	svc->sched_data = tbl;
> +	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
>  	IP_VS_DBG(6, "LBLC hash table (memory=%zdbytes) allocated for "
>  		  "current service\n", sizeof(*tbl));
>  
> diff --git a/net/netfilter/ipvs/ip_vs_lblcr.c b/net/netfilter/ipvs/ip_vs_lblcr.c
> index dfb5bf83750d..61df7b323c3f 100644
> --- a/net/netfilter/ipvs/ip_vs_lblcr.c
> +++ b/net/netfilter/ipvs/ip_vs_lblcr.c
> @@ -41,7 +41,8 @@
>  #include <linux/jiffies.h>
>  #include <linux/list.h>
>  #include <linux/slab.h>
> -#include <linux/hash.h>
> +#include <linux/random.h>
> +#include <linux/siphash.h>
>  
>  /* for sysctl */
>  #include <linux/fs.h>
> @@ -269,6 +270,7 @@ struct ip_vs_lblcr_entry {
>   */
>  struct ip_vs_lblcr_table {
>  	struct rcu_head		rcu_head;
> +	siphash_key_t		hash_key;	/* hash key for bucket */
>  	struct hlist_head	bucket[IP_VS_LBLCR_TAB_SIZE];  /* hash bucket */
>  	atomic_t                entries;        /* number of entries */
>  	int                     max_size;       /* maximum size of entries */
> @@ -308,16 +310,16 @@ static inline void ip_vs_lblcr_free(struct ip_vs_lblcr_entry *en)
>   *	Returns hash value for IPVS LBLCR entry
>   */
>  static inline unsigned int
> -ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
> +ip_vs_lblcr_hashkey(const struct ip_vs_lblcr_table *tbl, int af,
> +		    const union nf_inet_addr *addr)
>  {
> -	__be32 addr_fold = addr->ip;
> -
>  #ifdef CONFIG_IP_VS_IPV6
>  	if (af == AF_INET6)
> -		addr_fold = addr->ip6[0]^addr->ip6[1]^
> -			    addr->ip6[2]^addr->ip6[3];
> +		return siphash(&addr->in6, sizeof(addr->in6), &tbl->hash_key) &
> +		       IP_VS_LBLCR_TAB_MASK;
>  #endif
> -	return hash_32(ntohl(addr_fold), IP_VS_LBLCR_TAB_BITS);
> +	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
> +	       IP_VS_LBLCR_TAB_MASK;
>  }
>  
>  
> @@ -328,7 +330,7 @@ ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
>  static void
>  ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
>  {
> -	unsigned int hash = ip_vs_lblcr_hashkey(en->af, &en->addr);
> +	unsigned int hash = ip_vs_lblcr_hashkey(tbl, en->af, &en->addr);
>  
>  	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
>  	atomic_inc(&tbl->entries);
> @@ -340,7 +342,7 @@ static inline struct ip_vs_lblcr_entry *
>  ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
>  		const union nf_inet_addr *addr)
>  {
> -	unsigned int hash = ip_vs_lblcr_hashkey(af, addr);
> +	unsigned int hash = ip_vs_lblcr_hashkey(tbl, af, addr);
>  	struct ip_vs_lblcr_entry *en;
>  
>  	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
> @@ -518,6 +520,7 @@ static int ip_vs_lblcr_init_svc(struct ip_vs_service *svc)
>  		return -ENOMEM;
>  
>  	svc->sched_data = tbl;
> +	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
>  	IP_VS_DBG(6, "LBLCR hash table (memory=%zdbytes) allocated for "
>  		  "current service\n", sizeof(*tbl));
>  
> 
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261223-ipvs-lblc-siphash-059070ac322e
> 
> Best regards,
> --  
> James Sawyer <james@jamessawyer.co.uk>

Regards

--
Julian Anastasov <ja@ssi.bg>

