Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060303;
	b=Shn8h9e5Os9JWwII6hu4Gp8j7iVqV3h5IeskAv+cJRvwd/OzwoOaSxDdOCAdTUMgrcLs
	 baxaQCOsLl4FYcwhjy3lPfQUAOGPl4lMzwvMagKNiH8ok88IAgpKEH3Ru+84s7elpqPfx
	 fdi81tpVBXhhMMxwhP+1xFfWR3WkR5AslJ7adUM8OD4ao5VnERykryvfmBgpXYYn7KSAY
	 I4RtH/Gz5+73xgx/OuwI92VBcyQKlPcD94cvFD96U/Uo4FJsUvHnpJ1mXfHHY/3SG4LEj
	 20ARg/Fe7Vy6PcU6+mjH0NZw9ElszILGmrjS0hncfMv/d8iEQPU8pma4hrMaHD6wu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+R/5/jy+KKdHJB2xWYa+Gs/cpmTfhAiVKgotJ/tAwbA=;
	b=LxNw2e6M05a7Vr1rblpwRA44kc+sy08Bk4M3AHhtUga24/sVdfNd+sSFtBoy/X8aHwos
	 pK3KmMCDMuivRW81CMVp9KgytmHzNQHesqHz6sOUjUA29ComB8QgmOIAOzZGc4CZozgHV
	 XsiXPX3dq720ZklzH2HlQZaQrlcte6Zd1WwWeQwZIIw1bXDyh3+SG0Ni2be04Tc2ey4iZ
	 YJ9r0QpblUSQFsPggIGsx/z31t5wb0QBO6g0D2mnlvS1xeYwIou6yGYN0fSLIt3ZYujre
	 yGNCE8c24g5G1XD0pJgf/yXDybKwKlFDGgSyJoRqI4/8nHwzI2MDT9CmBplNYOrX1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNClCHQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C06606A31A;
	Wed, 23 Dec 2026 21:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNClCHQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0477F1F000D9;
	Wed, 23 Dec 2026 21:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798060302;
	bh=+R/5/jy+KKdHJB2xWYa+Gs/cpmTfhAiVKgotJ/tAwbA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bNClCHQYVzJHKF+xzY1ifP4i7cEYqKC3Fddy3dsBwr60tBdmu9RRpsgMnjretyMSH
	 vSi9oKC2kdGlOiFyV8gjzHVtWNec4usRojqN3xbf3JPgc8esIpwX+yLe6pDFLBI8SE
	 QmxjCxyQcyExfgJVLMq8Yrr8UJ/39n72YM5+KnCrfRRL2sZiJF4jMHrFpPCoArEywN
	 TTbkVOJCH8lIVbmWdv7WrSvfxu/H8sDg669QJEyxYVoKi3wQ5RhYRsfZbRH6llWShk
	 dSiQEiC0GCGFEKX4B70JcztTu5pEq9hkg+OCkjwINNDqgNc/XB2X2JHlOumJNdjUAq
	 TWmrUw2MiiqKw==
Date: Wed, 23 Dec 2026 13:11:40 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: james@jamessawyer.co.uk
Cc: Simon Horman <horms@verge.net.au>, Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Message-ID: <20261223211140.GI6642@quark>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>

On Wed, Dec 23, 2026 at 11:14:19AM +0000, James Sawyer via B4 Relay wrote:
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

siphash_4u32() would be a bit more efficient for IPv6:

		return siphash_4u32(addr->all[0], addr->all[1], addr->all[2],
				    addr->all[3], &tbl->hash_key) &
		       IP_VS_LBLC_TAB_MASK;

Likewise in ip_vs_lblcr_hashkey().

Otherwise this patch looks good.

- Eric
