Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121426;
	b=HuWauhqnV485depQ7rDJGtqWmVhthuhn0d4xAaoUVB3b8m+zQwGqHhPgdm9A7zfpzSvL
	 kOlnpA5uBleyktPom3/dVGqpXIagkiz85X91GvSYbwT1VaylNCznUrSBdjwLgYRjWXYMz
	 54sK0UNodYbXz9iUQXk0vEnW8siTwp/l5++DRFo1TJP73LEZoTG6EadUUe1bZuSWJKTzp
	 pne/sYL9XhwgCTV2hNdVK73n80VqW4cMV7pOpMaz/wnd9iK0L+EDASporDyay2GL/HhNX
	 9oQR5b+Z/fG6CekzCqU3kBhZg6OH70esBCV/186iMWBK+7cWwVk2dGgN+4+9Lw8H0WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121426;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7BOc9st6/t4kzQmlrUn3M1yFgBk2aWm05WAXl4AisEw=;
	b=4PcZ10ymdXhc5yTTXf6dyaik1sq6rLprkVibJZH9bR3r8Mx8VTFQHFV6wLVOUGxqAugp
	 qBl3lnGzodWRcNAxRAXDGNXatnTvRHVbDdS4ZgjrFZLm0fwQjzncqszhnNzfSprdgzBFf
	 LTTOxLYtURwOduCKEBUc8/4Y8I+3yfH8igk6GnUa8k1KSQZKjH7YXJpgjeIn0utu9qsdp
	 t2B4Pav3z0F8w4V5XH9Ml2J2+T74O72G31uyvBXIZEtsl5/4AlIX+8FDeYcvQmZKqYJFi
	 vA7DwgFH5Y9s6QxhKHBdv9mV4f65HcclpAGJx+l4U5jGVZqp5YGflFk8QKeY6THOFqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXtpWIPE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECF0606A31A;
	Thu, 24 Dec 2026 14:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXtpWIPE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798121425;
	b=A2aWDZFc+kLKN3BYmpao2m/wXg/JI8ck1v9aUXNuAuhTPY3nHCJJg+arjAEWo5nrMj8E
	 gKnsh+obCl86D4oYhmXw+41Nzgpd1aw9y1Jgy9yEdt4IJk0u+zdx4/1S4mz6GzCjEuw9+
	 7DCv+VbNX/KaOHSOjgbYPaZZokdAhWSD+KqdNR/hTw/5cGAMublDDVzCGcOTYJ7qNBIf1
	 0x/SXW6knuQC3FF3e69uN0hfDjtvb5PyOqDXyfVeY3ms5YGyCFgNAV5CUcY8FSbdtmnT3
	 Uka2ywkCnZiLC6yKmGBM45K+ME4ZCjIB/5tFkXd2zjYWNoh6ozCfuZflH2fDef70zpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121425;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7BOc9st6/t4kzQmlrUn3M1yFgBk2aWm05WAXl4AisEw=;
	b=UoqTH8DdAm93d8DEZKyG2ceR7PSbe0Bgn0ldU7MpQY2QBfQKXiyGFCYRWEyv6wnNGQJ2
	 htEFLI4gpcYWLFc04LaHTiky3jPpL/QHaLs9A0eeHMVXZMq5IlHCC3NjyW2TvCV04XTnd
	 t0pPNjiUi1XGnLCOiG7VW/eIsoT+w8rP+TIFJ9LTeoOvZQxsx3EIGn9pw8oGQlTXiWi4R
	 T3m0KeYlF1EbqrA4GsvdaZMxX8Asma5z3i70qAtdImiHO5UVB6L6CoG4UReLea44MgVvL
	 LUDWPgaPR3H7VmRuUOhOFop1nvWEeblrlkUNeCy+EtEAlkl1R9gdr2BcWxaDWlisxyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A0F01F000D9;
	Thu, 24 Dec 2026 14:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121425;
	bh=7BOc9st6/t4kzQmlrUn3M1yFgBk2aWm05WAXl4AisEw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OXtpWIPEfzgKBg+g/9BaJE7/eY+OU29LBMwL0mqZFpqd+RfAQf7Usbf1TeVOtgIP3
	 iPkLV3jSnUhOrIz7KkXlUIE6qlhiqCOe4yqzCmU6FprI7VjC8Ehfm9eSfcg1UdISl9
	 sBoUxEM/BAR6GXaC+6EN4U8lSS7x9roogS+HyWuuyq5+E+nADYQ2OMo+hXCr3jMwFk
	 uH3Y6Y/xvkU3IxIzLev1lj4rsXEGMWbsmb1Cad3U2ozpvqAwhrfyvuClJAO/EdCVvW
	 LBYHijFIOtZyHmxc+rgJ1meRXZyqfx2U0oF/Khlu3bbIQhk2Ek2YBzWImplBHzoM38
	 UNChEq/Q8Frkg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 28E5E575A9;
	Thu, 24 Dec 2026 14:10:24 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 14:10:16 +0000
Subject: [PATCH nf v2] ipvs: use a keyed hash for the LBLC and LBLCR caches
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
Message-Id: <20261224-ipvs-lblc-siphash-v2-1-07248c81f2cd@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBREr0L+2pK2IKgr72FYtPVjiwikH6qEc
 HcL7s2sZvJmZgFC75DgkizgMThyfReNPCRgrOoeyNw9epBcFkLKjLkhEGt1axi5wSqyjB/PvOT
 KZFIixN7gsXafffMGXQ3VL6NJN2jGbWyjrKOx9/N+HMTO/vkIgkXlpzKXWvBC6WujXkik3jP61
 PTp9IRqXdcvAN4bidAAAAA=
X-Change-ID: 20261223-ipvs-lblc-siphash-059070ac322e
To: Simon Horman <horms@verge.net.au>, Julian Anastasov <ja@ssi.bg>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, 
 Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
 coreteam@netfilter.org, linux-kernel@vger.kernel.org, 
 Eric Biggers <ebiggers@kernel.org>, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798121423; l=12589;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8Ux3djctjOazQE0JjAmW4N1mPnQWgg1ATm9mxXzWglk=;
 b=b9yzwbv9a/B+TBbtCVQc3SMrrfwBgex/f6VYwh9OOinrDF1kFeK5d8BZMNZxgiPSbXb4tbdFU
 c5qB7TRwUVeCKhb/3QOwazlQiL+zWR3MHDU7Ghkx5WWnR/SQZgDtXMX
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
connection table already does. Compute the bucket once in the schedule
function and pass it to the get, new and hash helpers.

The problem was found with an AI coding assistant (Claude, Anthropic)
while auditing unkeyed hash tables in the kernel. The assistant also
wrote the patch and this changelog and ran the measurements above. I
have reviewed all of it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Changes in v2:
- Compute the bucket once in the schedule function and pass it to the
  get, new and hash helpers (Julian Anastasov).
- Hash IPv6 addresses with siphash_4u32() over the four address words
  (Eric Biggers).
- Disclose AI assistance in the changelog.
- The timings in the changelog were measured with v1. v2 changes no
  lookup logic and was build-tested only.
- Link to v1: https://patch.msgid.link/20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk
---
 net/netfilter/ipvs/ip_vs_lblc.c  | 44 ++++++++++++++++++++++++----------------
 net/netfilter/ipvs/ip_vs_lblcr.c | 44 ++++++++++++++++++++++++----------------
 2 files changed, 52 insertions(+), 36 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_lblc.c b/net/netfilter/ipvs/ip_vs_lblc.c
index e1111c3b2721..4506f927e7de 100644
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
@@ -145,16 +147,19 @@ static inline void ip_vs_lblc_del(struct ip_vs_lblc_entry *en)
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
+		return siphash_4u32((__force u32)addr->all[0],
+				     (__force u32)addr->all[1],
+				     (__force u32)addr->all[2],
+				     (__force u32)addr->all[3],
+				     &tbl->hash_key) & IP_VS_LBLC_TAB_MASK;
 #endif
-	return hash_32(ntohl(addr_fold), IP_VS_LBLC_TAB_BITS);
+	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
+	       IP_VS_LBLC_TAB_MASK;
 }
 
 
@@ -163,10 +168,9 @@ ip_vs_lblc_hashkey(int af, const union nf_inet_addr *addr)
  *	returns bool success.
  */
 static void
-ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
+ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en,
+		unsigned int hash)
 {
-	unsigned int hash = ip_vs_lblc_hashkey(en->af, &en->addr);
-
 	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
 	atomic_inc(&tbl->entries);
 }
@@ -174,10 +178,9 @@ ip_vs_lblc_hash(struct ip_vs_lblc_table *tbl, struct ip_vs_lblc_entry *en)
 
 /* Get ip_vs_lblc_entry associated with supplied parameters. */
 static inline struct ip_vs_lblc_entry *
-ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
+ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl, unsigned int hash,
 	       const union nf_inet_addr *addr)
 {
-	unsigned int hash = ip_vs_lblc_hashkey(af, addr);
 	struct ip_vs_lblc_entry *en;
 
 	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
@@ -193,12 +196,13 @@ ip_vs_lblc_get(int af, struct ip_vs_lblc_table *tbl,
  * address to a server. Called under spin lock.
  */
 static inline struct ip_vs_lblc_entry *
-ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, const union nf_inet_addr *daddr,
-	       u16 af, struct ip_vs_dest *dest)
+ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, unsigned int hash,
+	       const union nf_inet_addr *daddr, u16 af,
+	       struct ip_vs_dest *dest)
 {
 	struct ip_vs_lblc_entry *en;
 
-	en = ip_vs_lblc_get(af, tbl, daddr);
+	en = ip_vs_lblc_get(af, tbl, hash, daddr);
 	if (en) {
 		if (en->dest == dest)
 			return en;
@@ -219,7 +223,7 @@ ip_vs_lblc_new(struct ip_vs_lblc_table *tbl, const union nf_inet_addr *daddr,
 	ip_vs_dest_hold(dest);
 	en->dest = dest;
 
-	ip_vs_lblc_hash(tbl, en);
+	ip_vs_lblc_hash(tbl, en, hash);
 
 	return en;
 }
@@ -356,6 +360,7 @@ static int ip_vs_lblc_init_svc(struct ip_vs_service *svc)
 		return -ENOMEM;
 
 	svc->sched_data = tbl;
+	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
 	IP_VS_DBG(6, "LBLC hash table (memory=%zdbytes) allocated for "
 		  "current service\n", sizeof(*tbl));
 
@@ -487,11 +492,14 @@ ip_vs_lblc_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
 	struct ip_vs_lblc_table *tbl = svc->sched_data;
 	struct ip_vs_dest *dest = NULL;
 	struct ip_vs_lblc_entry *en;
+	unsigned int hash;
 
 	IP_VS_DBG(6, "%s(): Scheduling...\n", __func__);
 
+	hash = ip_vs_lblc_hashkey(tbl, svc->af, &iph->daddr);
+
 	/* First look in our cache */
-	en = ip_vs_lblc_get(svc->af, tbl, &iph->daddr);
+	en = ip_vs_lblc_get(svc->af, tbl, hash, &iph->daddr);
 	if (en) {
 		/* We only hold a read lock, but this is atomic */
 		en->lastuse = jiffies;
@@ -521,7 +529,7 @@ ip_vs_lblc_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
 	/* If we fail to create a cache entry, we'll just use the valid dest */
 	spin_lock_bh(&svc->sched_lock);
 	if (!tbl->dead)
-		ip_vs_lblc_new(tbl, &iph->daddr, svc->af, dest);
+		ip_vs_lblc_new(tbl, hash, &iph->daddr, svc->af, dest);
 	spin_unlock_bh(&svc->sched_lock);
 
 out:
diff --git a/net/netfilter/ipvs/ip_vs_lblcr.c b/net/netfilter/ipvs/ip_vs_lblcr.c
index dfb5bf83750d..3cdf372c8f21 100644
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
@@ -308,16 +310,19 @@ static inline void ip_vs_lblcr_free(struct ip_vs_lblcr_entry *en)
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
+		return siphash_4u32((__force u32)addr->all[0],
+				     (__force u32)addr->all[1],
+				     (__force u32)addr->all[2],
+				     (__force u32)addr->all[3],
+				     &tbl->hash_key) & IP_VS_LBLCR_TAB_MASK;
 #endif
-	return hash_32(ntohl(addr_fold), IP_VS_LBLCR_TAB_BITS);
+	return siphash_1u32((__force u32)addr->ip, &tbl->hash_key) &
+	       IP_VS_LBLCR_TAB_MASK;
 }
 
 
@@ -326,10 +331,9 @@ ip_vs_lblcr_hashkey(int af, const union nf_inet_addr *addr)
  *	returns bool success.
  */
 static void
-ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
+ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en,
+		 unsigned int hash)
 {
-	unsigned int hash = ip_vs_lblcr_hashkey(en->af, &en->addr);
-
 	hlist_add_head_rcu(&en->list, &tbl->bucket[hash]);
 	atomic_inc(&tbl->entries);
 }
@@ -337,10 +341,9 @@ ip_vs_lblcr_hash(struct ip_vs_lblcr_table *tbl, struct ip_vs_lblcr_entry *en)
 
 /* Get ip_vs_lblcr_entry associated with supplied parameters. */
 static inline struct ip_vs_lblcr_entry *
-ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
+ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl, unsigned int hash,
 		const union nf_inet_addr *addr)
 {
-	unsigned int hash = ip_vs_lblcr_hashkey(af, addr);
 	struct ip_vs_lblcr_entry *en;
 
 	hlist_for_each_entry_rcu(en, &tbl->bucket[hash], list)
@@ -356,12 +359,13 @@ ip_vs_lblcr_get(int af, struct ip_vs_lblcr_table *tbl,
  * IP address to a server. Called under spin lock.
  */
 static inline struct ip_vs_lblcr_entry *
-ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, const union nf_inet_addr *daddr,
-		u16 af, struct ip_vs_dest *dest)
+ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, unsigned int hash,
+		const union nf_inet_addr *daddr, u16 af,
+		struct ip_vs_dest *dest)
 {
 	struct ip_vs_lblcr_entry *en;
 
-	en = ip_vs_lblcr_get(af, tbl, daddr);
+	en = ip_vs_lblcr_get(af, tbl, hash, daddr);
 	if (!en) {
 		if (atomic_read(&tbl->entries) >= tbl->max_size * 3 / 2)
 			return NULL;
@@ -380,7 +384,7 @@ ip_vs_lblcr_new(struct ip_vs_lblcr_table *tbl, const union nf_inet_addr *daddr,
 
 		ip_vs_dest_set_insert(&en->set, dest, false);
 
-		ip_vs_lblcr_hash(tbl, en);
+		ip_vs_lblcr_hash(tbl, en, hash);
 		return en;
 	}
 
@@ -518,6 +522,7 @@ static int ip_vs_lblcr_init_svc(struct ip_vs_service *svc)
 		return -ENOMEM;
 
 	svc->sched_data = tbl;
+	get_random_bytes(&tbl->hash_key, sizeof(tbl->hash_key));
 	IP_VS_DBG(6, "LBLCR hash table (memory=%zdbytes) allocated for "
 		  "current service\n", sizeof(*tbl));
 
@@ -650,11 +655,14 @@ ip_vs_lblcr_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
 	struct ip_vs_lblcr_table *tbl = svc->sched_data;
 	struct ip_vs_dest *dest;
 	struct ip_vs_lblcr_entry *en;
+	unsigned int hash;
 
 	IP_VS_DBG(6, "%s(): Scheduling...\n", __func__);
 
+	hash = ip_vs_lblcr_hashkey(tbl, svc->af, &iph->daddr);
+
 	/* First look in our cache */
-	en = ip_vs_lblcr_get(svc->af, tbl, &iph->daddr);
+	en = ip_vs_lblcr_get(svc->af, tbl, hash, &iph->daddr);
 	if (en) {
 		en->lastuse = jiffies;
 
@@ -705,7 +713,7 @@ ip_vs_lblcr_schedule(struct ip_vs_service *svc, const struct sk_buff *skb,
 	/* If we fail to create a cache entry, we'll just use the valid dest */
 	spin_lock_bh(&svc->sched_lock);
 	if (!tbl->dead)
-		ip_vs_lblcr_new(tbl, &iph->daddr, svc->af, dest);
+		ip_vs_lblcr_new(tbl, hash, &iph->daddr, svc->af, dest);
 	spin_unlock_bh(&svc->sched_lock);
 
 out:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261223-ipvs-lblc-siphash-059070ac322e

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


