Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024461;
	b=B/POR3zaU1ha//gamih3n0oZ27tlNUNof31/QdylYOTLfqE5vPUUQ7J1ZwN8HxiIRkEb
	 qNj67XN+iVLfNUQQDY2utW+4meAOkTLfUpKmSCro5aFQ47gOjI6z0PuLntxuZd4CUaMTB
	 FSydOtl9BvIh1+28G6JT2ceLTx/s4AopgOlieqiBLoriu0mhmzK1nOdbxlKuowieFEBiJ
	 pJeUXbAKZ4EhJYXHuTPlfBGmijXAzm9OXKlxiK92CEr5X+J8I6jsT7Bd6Eqiw6rivsDAC
	 xu63Y9AenFOFQGZk7NodY9u02AuzN7tmIe8zWvF6tfOW+U2vdt53BRlIV/UEQBTrQOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024461;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FnTbxCYt96ajLwttJOI7o30Q6EegOmYDkrwO8q1gw5g=;
	b=MUv/Z6FxbCLi1Bzzlcpc94YnaNldOcIBox3L940nwSFE43DMnZZQctHXCkh+0BX7vfZ1
	 7J/gp0WvCkUB94IG7SCBHf9nkA6jQrIHZIj2GLchO5fdIgKWFTZwOr3S09V8gvOzsbXeV
	 cIcYPIJ16P7UR3dM4vyPMGOOWLo45+NrTx3wpHRZSptcsz2DrVjmCdkhHatv4w6YfJmAd
	 yiHXGFXVOZFKPvJcY+uI8R2fze8Pzlhis/mobGUQy3whazAZO3mk9M4gnlxPDl3e7kZvX
	 /TtoUvGUdHiSuYLlMQZIM/fMlspmjx83JX6yTM9FCg9XrIjlWVXUyOfA/ctLc3yJZGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3Pt3qrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6933B606A31A;
	Wed, 23 Dec 2026 11:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3Pt3qrH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798024461;
	b=GC7SaniihGTTSzoN6QRpFz+eB2ozqNkmGDznXZbylZLw6EtgIXb/if2x5NeSR+vDcgxi
	 QgnkRI3Wa9Oo2ai1aUCfwGwARrgvQUk69u04Mir1qQIukCd/+i2BS4OEAcA/T3QxfyGg7
	 HLXvRJuyr8nht5HYgDKcC9WAZ4GQ2c1P18lgLtjB94cq205MgvXgv5m8MMWm+En4auEA5
	 0i9IfPIC8JNz25IEpX3ryPp3RzKS18uNymjzK0qqg1y7LYeUYhgPvioxWZGjE4nPYkH6r
	 8LX8adtFQPUZB/phygTnj9ELtJsEHMbTB1zEAM/E9dVWDiY+5EB0rkCcTjaOIH6LN6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024461;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FnTbxCYt96ajLwttJOI7o30Q6EegOmYDkrwO8q1gw5g=;
	b=xSk1klp1G47ANbOgKZf+bHWtdCzU/xQWPLiFn/mtDXJZiViU5fz43uKoW3uRElR5uXGP
	 V3OHD7/bHdcvUMcHv5IDogowUh9L8AzTeYbhzuR7wwDxAvZRMgHzA9Tz26aTUrVlmI2s0
	 h+cKFIGbuO/KMC4Ul+NNv2jiucfUN4gJrKWQqCJzLokCrUtM4X6SHCZa2QxhI8pwaEkMt
	 3pPrA4zMjrup3xMTj69l3JBNYb60s3ZN4EAcayXr2QlsFcs1b0m7cOX+T6UKzkQUCV3ax
	 XZSQtzZ0wxcv3oN2Ed2z8JI5n4VunaepPf8uKwYGpJ9HJqlBL7iO3i87+YWlcJwf58Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E73FA1F000DA;
	Wed, 23 Dec 2026 11:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024460;
	bh=FnTbxCYt96ajLwttJOI7o30Q6EegOmYDkrwO8q1gw5g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Q3Pt3qrHZfUaRCgvYHzIJoPwrsilJrBMdlbuHZVadCrXuosXC99eQUhPGQG4RLOAJ
	 f2ctv4+rYrFG4Y2q2JICQnwoUD9Te9RKdXbTGrdhUk4M67Q9QHKSpLdCCTjGnvzbh2
	 sHT7bfjgk/NMg4RE/TzNlyOiA0o5j1x0/EFVCgJ3jevqCT/nN4P9nOg7rzhTgQhNiu
	 +uwbRXgcYnkT52nN+PUp9ud0+3T5c5w1Jl9qnv00my4N4lznJyH9dbV4yqs3jq79KZ
	 jORzFjhdFIS8BLoObImjo1Bt7nuJWx6GJugkHPONxCFwuGPQ9Htg7oXObA+EHClhDm
	 8YU53eUo1E/Dg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4902F56F2E;
	Wed, 23 Dec 2026 11:14:19 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 11:14:19 +0000
Subject: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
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
Message-Id: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swvpFhX9FfGQpluzUmLI1iKU/
 nujHmdgZoVJUTFcmxVFFjV9pQrtoUGIPj2EdKgMdnxqmTvSvBhN/RTINEdvkdzx4s7Oh45ZULt
 cZNTP73lDGnH/O3v3Twnzd4Zt2wHjKsYjeQAAAA==
X-Change-ID: 20261223-ipvs-lblc-siphash-059070ac322e
To: Simon Horman <horms@verge.net.au>, Julian Anastasov <ja@ssi.bg>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
 Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org, linux-kernel@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798024458; l=7350;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=mgdkBgESiyTOIrxRzoPMW940RA4FocA2ImOiH1DtNcs=;
 b=7xfgiLizjx/WfXtFgc3npj/DM22x6/FL67+azY+EoNbYVsHypaF2lfDND91aDzsu/eJx0sOrO
 CgHKxNgkDD1BkkuO3KyqdYydztTrsz88FeWy5A+cn++hdkcIjU9p9l1
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ip_vs_lblc_hashkey() and ip_vs_lblcr_hashkey() pick the cache bucket
with hash_32() of the packet's destination address. hash_32() has no
key, and an IPv6 address is first folded by XOR-ing its four words, so
anyone who can send traffic through a fwmark LBLC/LBLCR service can
choose destinations that all land in one of the 1024 buckets. Commit
2a3c3de660f9 ("ipvs: bound LBLCR and LBLC cache growth") caps the cache
at max_size * 3 / 2 = 24576 entries, but one bucket can hold all of
them.

A packet for an uncached destination walks its bucket twice: in
ip_vs_lblc_get() under RCU and again in ip_vs_lblc_new() under
svc->sched_lock. Once the cache is full no entry is added, so the same
uncached destinations can be sent again and again.

Measured on a 2 vCPU x86_64 VM running a 7.0 stable kernel that has the
cap, with the modules rebuilt from v7.0 sources plus the cap (and plus
this patch for the "patched" rows). The service is fwmark-based with the
usual "local 0/0" policy route, the cache is pre-filled with 24576
entries, and each figure is the mean ip_vs_*_schedule() time over 2000
new destinations:

                   spread over buckets   all in one bucket
  LBLC                     4.2 us              970 us
  LBLC, patched            5.2 us              5.4 us
  LBLCR                    6.1 us             1028 us
  LBLCR, patched           6.3 us              6.6 us

Unpatched, about 1000 one-byte UDP datagrams per second keep a CPU busy
in softirq.

Hash the whole address with siphash and a random per-table key, as the
connection table already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/netfilter/ipvs/ip_vs_lblc.c  | 21 ++++++++++++---------
 net/netfilter/ipvs/ip_vs_lblcr.c | 21 ++++++++++++---------
 2 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_lblc.c b/net/netfilter/ipvs/ip_vs_lblc.c
index e1111c3b2721..949cb270664f 100644
--- a/net/netfilter/ipvs/ip_vs_lblc.c
+++ b/net/netfilter/ipvs/ip_vs_lblc.c
@@ -42,7 +42,8 @@
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
 #include <linux/jiffies.h>
-#include <linux/hash.h>
+#include <linux/random.h>
+#include <linux/siphash.h>
 
 /* for sysctl */
 #include <linux/fs.h>
@@ -99,6 +100,7 @@ struct ip_vs_lblc_entry {
  */
 struct ip_vs_lblc_table {
 	struct rcu_head		rcu_head;
+	siphash_key_t		hash_key;	/* hash key for bucket */
 	struct hlist_head	bucket[IP_VS_LBLC_TAB_SIZE];  /* hash bucket */
 	struct timer_list       periodic_timer; /* collect stale entries */
 	struct ip_vs_service	*svc;		/* pointer back to service */
@@ -145,16 +147,16 @@ static inline void ip_vs_lblc_del(struct ip_vs_lblc_entry *en)
  *	Returns hash value for IPVS LBLC entry
  */
 static inline unsigned int
-ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
+ip_vs_lblc_hashkey(const struct ip_vs_lblc_table *tbl, int af,
+		   const union nf_inet_addr *addr)
 {
-	__be32 addr_fold = addr->ip;
-
 #ifdef CONFIG_IP_VS_IPV6
 	if (af == AF_INET6)
-		addr_fold = addr->ip6[0]^addr->ip6[1]^
-			    addr->ip6[2]^addr->ip6[3];
+		return siphash(&addr->in6, sizeof(addr->in6), &tbl->hash_key) &
+		       IP_VS_LBLC_TAB_MASK;
 #endif
-	return hash_32(ntohl(addr_fold), IP_VS_LBLC_TAB_BITS);
+	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
+	       IP_VS_LBLC_TAB_MASK;
 }
 
 
@@ -165,7 +167,7 @@ ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
 static void
 ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
 {
-	unsigned int hash = ip_vs_lblc_hashkey(en->af, &en->addr);
+	unsigned int hash = ip_vs_lblc_hashkey(tbl, en->af, &en->addr);
 
 	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
 	atomic_inc(&tbl->entries);
@@ -177,7 +179,7 @@ static inline struct ip_vs_lblc_entry *
 ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
 	       const union nf_inet_addr *addr)
 {
-	unsigned int hash = ip_vs_lblc_hashkey(af, addr);
+	unsigned int hash = ip_vs_lblc_hashkey(tbl, af, addr);
 	struct ip_vs_lblc_entry *en;
 
 	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
@@ -356,6 +358,7 @@ static int ip_vs_lblc_init_svc(struct ip_vs_service *svc)
 		return -ENOMEM;
 
 	svc->sched_data = tbl;
+	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
 	IP_VS_DBG(6, "LBLC hash table (memory=%zdbytes) allocated for "
 		  "current service\n", sizeof(*tbl));
 
diff --git a/net/netfilter/ipvs/ip_vs_lblcr.c b/net/netfilter/ipvs/ip_vs_lblcr.c
index dfb5bf83750d..61df7b323c3f 100644
--- a/net/netfilter/ipvs/ip_vs_lblcr.c
+++ b/net/netfilter/ipvs/ip_vs_lblcr.c
@@ -41,7 +41,8 @@
 #include <linux/jiffies.h>
 #include <linux/list.h>
 #include <linux/slab.h>
-#include <linux/hash.h>
+#include <linux/random.h>
+#include <linux/siphash.h>
 
 /* for sysctl */
 #include <linux/fs.h>
@@ -269,6 +270,7 @@ struct ip_vs_lblcr_entry {
  */
 struct ip_vs_lblcr_table {
 	struct rcu_head		rcu_head;
+	siphash_key_t		hash_key;	/* hash key for bucket */
 	struct hlist_head	bucket[IP_VS_LBLCR_TAB_SIZE];  /* hash bucket */
 	atomic_t                entries;        /* number of entries */
 	int                     max_size;       /* maximum size of entries */
@@ -308,16 +310,16 @@ static inline void ip_vs_lblcr_free(struct ip_vs_lblcr_entry *en)
  *	Returns hash value for IPVS LBLCR entry
  */
 static inline unsigned int
-ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
+ip_vs_lblcr_hashkey(const struct ip_vs_lblcr_table *tbl, int af,
+		    const union nf_inet_addr *addr)
 {
-	__be32 addr_fold = addr->ip;
-
 #ifdef CONFIG_IP_VS_IPV6
 	if (af == AF_INET6)
-		addr_fold = addr->ip6[0]^addr->ip6[1]^
-			    addr->ip6[2]^addr->ip6[3];
+		return siphash(&addr->in6, sizeof(addr->in6), &tbl->hash_key) &
+		       IP_VS_LBLCR_TAB_MASK;
 #endif
-	return hash_32(ntohl(addr_fold), IP_VS_LBLCR_TAB_BITS);
+	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
+	       IP_VS_LBLCR_TAB_MASK;
 }
 
 
@@ -328,7 +330,7 @@ ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
 static void
 ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
 {
-	unsigned int hash = ip_vs_lblcr_hashkey(en->af, &en->addr);
+	unsigned int hash = ip_vs_lblcr_hashkey(tbl, en->af, &en->addr);
 
 	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
 	atomic_inc(&tbl->entries);
@@ -340,7 +342,7 @@ static inline struct ip_vs_lblcr_entry *
 ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
 		const union nf_inet_addr *addr)
 {
-	unsigned int hash = ip_vs_lblcr_hashkey(af, addr);
+	unsigned int hash = ip_vs_lblcr_hashkey(tbl, af, addr);
 	struct ip_vs_lblcr_entry *en;
 
 	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
@@ -518,6 +520,7 @@ static int ip_vs_lblcr_init_svc(struct ip_vs_service *svc)
 		return -ENOMEM;
 
 	svc->sched_data = tbl;
+	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
 	IP_VS_DBG(6, "LBLCR hash table (memory=%zdbytes) allocated for "
 		  "current service\n", sizeof(*tbl));
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-ipvs-lblc-siphash-059070ac322e

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


