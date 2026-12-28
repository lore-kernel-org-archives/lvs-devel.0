Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482214;
	b=UabCzAFyPq70IlI35QMkUJY+Sbxwb5EL+mMedNt6XOEehJmK8EiuFj3+HViJyolj8FHn
	 2LmHs3Ie2+Hep2Y/4aaRI0OCHgED9TjW0iSi1gOBMlZBN8ONysM9SXluDOLOirDpFnxwX
	 q56iix9AHxBxB2FpaYnlHJk8CZ3+kF5Vq7/Qm656qdElHjc8UrCU7RvWjh3nhh3G64p+3
	 ZiGC8TjD2E/NrxxT6XhFQ/EAns0QlArzYhD3Vs3xiawEBFPKMNjTRnzoaURcmCQN0qirM
	 n+DID/Iyt18DYKYtBZk42XDtBwKa9S0QMs5qwV2R6znsdtbIhLalq71sBN+1dQlohtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=7WNjLEHhLTw19RVWzWFNJp2Ti3du+ExWdR3DkKsRE8g=;
	b=lhXbKhvnI0I2NBWnCYNb4essg0n8xtH/HoGPdWtU2ExdALL8w7xQMcbaMMWc44Vsrtcn
	 Ud0M0VAbjcthZe9BQyJM9dIUhPoPRgt35u52CJNMnGPipbYzps/vtc1e547c95GQw5UFp
	 u2k9EhJvrOr+T92j5bOlCmX+hto/kKFvHyUPHs3oWID8jYd8ComIQT0/JZbNch7pM6s6t
	 nUyMLkCQsJ/+kx2lxXPqROP5NQBFCYKU4WiOr2QyrlxxbKKqxznbsJMXq6u0L/jbMDPsG
	 sjakN/OByrkPQAx99jCGQsX1nbFKoTly7hCSyANab9yWpr4DX6YtAtOeM8V3yT7CGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=y8fCUBKu;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9DE606A31F;
	Mon, 28 Dec 2026 18:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=y8fCUBKu
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 3C8DE22A45;
	Mon, 28 Dec 2026 20:23:23 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=7WNjLEHhLTw19RVWzWFNJp2Ti3du+ExWdR3DkKsRE8g=; b=y8fCUBKuxUsk
	7gaH7YVbLdQD1Q13Ul/Swov27NYAd4Tt9WBxCcF62/a8kzNdlUWdVCHjCPp5A48q
	1Ck9Qv9+oKAriiWxw/VkUzre6EJWMlN8+v2QMT63YX3IG+yBZtr+eAbR+Rrh4pD1
	mFK/n0dkqbz4yIbtEssIdDZ5n2zPaC6EPDQ+zCPvtvfpTsAW+0bp4fvXG/9WfpHB
	IX+0USUQ2OOWpknAGTLX+7go2OMQye+KoZ/luktbGBDm7FlNmYiUv9V7Lvqc5ICB
	uMKGv/GBL/Gg5gAT80jwnuuFglb8oJpsclBWNf1l9XrVe84roH+cl5KEE1fNuXAd
	HYeH0RJbTiWdeC8AZGWa9pC4gqeGH1gG+VFgXYFPa2pD7s1UOb109t+jsn/9seVi
	vOZeGrYNFDhjeN7kI/KqZoLFwMUcneM22uFhmnLj3sXXRt8d5elDsJFlbDzqdE9z
	H/1HzBQfRutmMROEd02WUmKlV6cHL8HURNJd+D/1OWRwMtNVVwm982sr74Dcbp8T
	Dl95YtQ2Kd8AqtF6hI4fREnKykRn64RVyCmBlSscH5YookJH3cyPAOeI76OaPfMU
	J4ayHzWvoX8gqpadOeP/FW89c3lAPxqr20MQI1OUleM/IxYD7Y6AeDayTm79tsE0
	VBexhkwga/TPr5WH2CSWjOh6c+3ftXg=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Mon, 28 Dec 2026 20:23:23 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 9BAA26097F;
	Mon, 28 Dec 2026 20:23:22 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BSINCTr071296;
	Mon, 28 Dec 2026 20:23:13 +0200
Date: Mon, 28 Dec 2026 20:23:12 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: James Sawyer <james@jamessawyer.co.uk>
cc: Simon Horman <horms@verge.net.au>, Pablo Neira Ayuso <pablo@netfilter.org>,
        Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
        linux-kernel@vger.kernel.org, Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH nf v2] ipvs: use a keyed hash for the LBLC and LBLCR
 caches
In-Reply-To: <20261224-ipvs-lblc-siphash-v2-1-07248c81f2cd@jamessawyer.co.uk>
Message-ID: <3f2e9b13-841a-5e91-acad-cfbdf9bcd1ef@ssi.bg>
References: <20261224-ipvs-lblc-siphash-v2-1-07248c81f2cd@jamessawyer.co.uk>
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

On Thu, 24 Dec 2026, James Sawyer via B4 Relay wrote:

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
> connection table already does. Compute the bucket once in the schedule
> function and pass it to the get, new and hash helpers.
> 
> The problem was found with an AI coding assistant (Claude, Anthropic)
> while auditing unkeyed hash tables in the kernel. The assistant also
> wrote the patch and this changelog and ran the measurements above. I
> have reviewed all of it.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

	Patch looks good to me, thanks!

Acked-by: Julian Anastasov <ja@ssi.bg>

> ---
> Changes in v2:
> - Compute the bucket once in the schedule function and pass it to the
>   get, new and hash helpers (Julian Anastasov).
> - Hash IPv6 addresses with siphash_4u32() over the four address words
>   (Eric Biggers).
> - Disclose AI assistance in the changelog.
> - The timings in the changelog were measured with v1. v2 changes no
>   lookup logic and was build-tested only.
> - Link to v1: https://patch.msgid.link/20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk
> ---
>  net/netfilter/ipvs/ip_vs_lblc.c  | 44 ++++++++++++++++++++++++----------------
>  net/netfilter/ipvs/ip_vs_lblcr.c | 44 ++++++++++++++++++++++++----------------
>  2 files changed, 52 insertions(+), 36 deletions(-)
> 
> diff --git a/net/netfilter/ipvs/ip_vs_lblc.c b/net/netfilter/ipvs/ip_vs_lblc.c
> index e1111c3b2721..4506f927e7de 100644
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
> @@ -145,16 +147,19 @@ static inline void ip_vs_lblc_del(struct ip_vs_lblc_entry *en)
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
> +		return siphash_4u32((__force u32)addr->all[0],
> +				     (__force u32)addr->all[1],
> +				     (__force u32)addr->all[2],
> +				     (__force u32)addr->all[3],
> +				     &tbl->hash_key) & IP_VS_LBLC_TAB_MASK;
>  #endif
> -	return hash_32(ntohl(addr_fold), IP_VS_LBLC_TAB_BITS);
> +	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
> +	       IP_VS_LBLC_TAB_MASK;
>  }
>  
>  
> @@ -163,10 +168,9 @@ ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
>   *	returns bool success.
>   */
>  static void
> -ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
> +ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en,
> +		unsigned int hash)
>  {
> -	unsigned int hash = ip_vs_lblc_hashkey(en->af, &en->addr);
> -
>  	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
>  	atomic_inc(&tbl->entries);
>  }
> @@ -174,10 +178,9 @@ ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
>  
>  /* Get ip_vs_lblc_entry associated with supplied parameters. */
>  static inline struct ip_vs_lblc_entry *
> -ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
> +ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl, unsigned int hash,
>  	       const union nf_inet_addr *addr)
>  {
> -	unsigned int hash = ip_vs_lblc_hashkey(af, addr);
>  	struct ip_vs_lblc_entry *en;
>  
>  	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
> @@ -193,12 +196,13 @@ ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
>   * address to a server. Called under spin lock.
>   */
>  static inline struct ip_vs_lblc_entry *
> -ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, const union nf_inet_addr *daddr,
> -	       u16 af, struct ip_vs_dest *dest)
> +ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, unsigned int hash,
> +	       const union nf_inet_addr *daddr, u16 af,
> +	       struct ip_vs_dest *dest)
>  {
>  	struct ip_vs_lblc_entry *en;
>  
> -	en = ip_vs_lblc_get(af, tbl, daddr);
> +	en = ip_vs_lblc_get(af, tbl, hash, daddr);
>  	if (en) {
>  		if (en->dest == dest)
>  			return en;
> @@ -219,7 +223,7 @@ ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, const union nf_inet_addr *daddr,
>  	ip_vs_dest_hold(dest);
>  	en->dest = dest;
>  
> -	ip_vs_lblc_hash(tbl, en);
> +	ip_vs_lblc_hash(tbl, en, hash);
>  
>  	return en;
>  }
> @@ -356,6 +360,7 @@ static int ip_vs_lblc_init_svc(struct ip_vs_service *svc)
>  		return -ENOMEM;
>  
>  	svc->sched_data = tbl;
> +	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
>  	IP_VS_DBG(6, "LBLC hash table (memory=%zdbytes) allocated for "
>  		  "current service\n", sizeof(*tbl));
>  
> @@ -487,11 +492,14 @@ ip_vs_lblc_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
>  	struct ip_vs_lblc_table *tbl = svc->sched_data;
>  	struct ip_vs_dest *dest = NULL;
>  	struct ip_vs_lblc_entry *en;
> +	unsigned int hash;
>  
>  	IP_VS_DBG(6, "%s(): Scheduling...\n", __func__);
>  
> +	hash = ip_vs_lblc_hashkey(tbl, svc->af, &iph->daddr);
> +
>  	/* First look in our cache */
> -	en = ip_vs_lblc_get(svc->af, tbl, &iph->daddr);
> +	en = ip_vs_lblc_get(svc->af, tbl, hash, &iph->daddr);
>  	if (en) {
>  		/* We only hold a read lock, but this is atomic */
>  		en->lastuse = jiffies;
> @@ -521,7 +529,7 @@ ip_vs_lblc_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
>  	/* If we fail to create a cache entry, we'll just use the valid dest */
>  	spin_lock_bh(&svc->sched_lock);
>  	if (!tbl->dead)
> -		ip_vs_lblc_new(tbl, &iph->daddr, svc->af, dest);
> +		ip_vs_lblc_new(tbl, hash, &iph->daddr, svc->af, dest);
>  	spin_unlock_bh(&svc->sched_lock);
>  
>  out:
> diff --git a/net/netfilter/ipvs/ip_vs_lblcr.c b/net/netfilter/ipvs/ip_vs_lblcr.c
> index dfb5bf83750d..3cdf372c8f21 100644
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
> @@ -308,16 +310,19 @@ static inline void ip_vs_lblcr_free(struct ip_vs_lblcr_entry *en)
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
> +		return siphash_4u32((__force u32)addr->all[0],
> +				     (__force u32)addr->all[1],
> +				     (__force u32)addr->all[2],
> +				     (__force u32)addr->all[3],
> +				     &tbl->hash_key) & IP_VS_LBLCR_TAB_MASK;
>  #endif
> -	return hash_32(ntohl(addr_fold), IP_VS_LBLCR_TAB_BITS);
> +	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
> +	       IP_VS_LBLCR_TAB_MASK;
>  }
>  
>  
> @@ -326,10 +331,9 @@ ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
>   *	returns bool success.
>   */
>  static void
> -ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
> +ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en,
> +		 unsigned int hash)
>  {
> -	unsigned int hash = ip_vs_lblcr_hashkey(en->af, &en->addr);
> -
>  	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
>  	atomic_inc(&tbl->entries);
>  }
> @@ -337,10 +341,9 @@ ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
>  
>  /* Get ip_vs_lblcr_entry associated with supplied parameters. */
>  static inline struct ip_vs_lblcr_entry *
> -ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
> +ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl, unsigned int hash,
>  		const union nf_inet_addr *addr)
>  {
> -	unsigned int hash = ip_vs_lblcr_hashkey(af, addr);
>  	struct ip_vs_lblcr_entry *en;
>  
>  	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
> @@ -356,12 +359,13 @@ ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
>   * IP address to a server. Called under spin lock.
>   */
>  static inline struct ip_vs_lblcr_entry *
> -ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, const union nf_inet_addr *daddr,
> -		u16 af, struct ip_vs_dest *dest)
> +ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, unsigned int hash,
> +		const union nf_inet_addr *daddr, u16 af,
> +		struct ip_vs_dest *dest)
>  {
>  	struct ip_vs_lblcr_entry *en;
>  
> -	en = ip_vs_lblcr_get(af, tbl, daddr);
> +	en = ip_vs_lblcr_get(af, tbl, hash, daddr);
>  	if (!en) {
>  		if (atomic_read(&tbl->entries) >= tbl->max_size * 3 / 2)
>  			return NULL;
> @@ -380,7 +384,7 @@ ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, const union nf_inet_addr *daddr,
>  
>  		ip_vs_dest_set_insert(&en->set, dest, false);
>  
> -		ip_vs_lblcr_hash(tbl, en);
> +		ip_vs_lblcr_hash(tbl, en, hash);
>  		return en;
>  	}
>  
> @@ -518,6 +522,7 @@ static int ip_vs_lblcr_init_svc(struct ip_vs_service *svc)
>  		return -ENOMEM;
>  
>  	svc->sched_data = tbl;
> +	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
>  	IP_VS_DBG(6, "LBLCR hash table (memory=%zdbytes) allocated for "
>  		  "current service\n", sizeof(*tbl));
>  
> @@ -650,11 +655,14 @@ ip_vs_lblcr_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
>  	struct ip_vs_lblcr_table *tbl = svc->sched_data;
>  	struct ip_vs_dest *dest;
>  	struct ip_vs_lblcr_entry *en;
> +	unsigned int hash;
>  
>  	IP_VS_DBG(6, "%s(): Scheduling...\n", __func__);
>  
> +	hash = ip_vs_lblcr_hashkey(tbl, svc->af, &iph->daddr);
> +
>  	/* First look in our cache */
> -	en = ip_vs_lblcr_get(svc->af, tbl, &iph->daddr);
> +	en = ip_vs_lblcr_get(svc->af, tbl, hash, &iph->daddr);
>  	if (en) {
>  		en->lastuse = jiffies;
>  
> @@ -705,7 +713,7 @@ ip_vs_lblcr_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
>  	/* If we fail to create a cache entry, we'll just use the valid dest */
>  	spin_lock_bh(&svc->sched_lock);
>  	if (!tbl->dead)
> -		ip_vs_lblcr_new(tbl, &iph->daddr, svc->af, dest);
> +		ip_vs_lblcr_new(tbl, hash, &iph->daddr, svc->af, dest);
>  	spin_unlock_bh(&svc->sched_lock);
>  
>  out:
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

