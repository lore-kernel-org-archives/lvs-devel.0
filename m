Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426109;
	b=yOkUKNiEaAnDOicHoCW6NzxxZB8+yiPikAFglcH9eHrBfgBck8VbxFL4fvCR/fdWMe5S
	 L7+8LegYZ1FnpPk2eME8C45aQG3LNJC51MtcuuBtFPYtkx3MBmVxm5xKjnZWvSvs/5+BF
	 TWCegqr2xV/+/MukhgSfSXCq7znbFt/IS2B9GhIbdMxdrDGt0AU9xI/PHd9wFe2tEL/1a
	 MSUTj91fvmeYkxFCxWvHTWQrS6qBznbwyil8h2PKDMVD6NvlWWDLZAk++FooZgMxV9uTs
	 sWp9b4FsOLB0MwpsoI8wg8wcqciVgdVGZ5cG6Padt0++Rco3ViPFQBZ+6glb7Dqg2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426109;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dTeOihyJk5B1upS1T2INp7ZUIr7VQktGaM3+qvYfxVo=;
	b=vqoebAprrH1npq2Lr9KkFqHaj9q/wLSs3DXB3IdimpG+QUMZaTvuY0uSM5YAuFClbouW
	 7EpdolUx58QU/EP/i580MZx4OkySEXFsTiSAM1sijsFndkLYSMvqli0bWSZbvLgwP6xKN
	 +lphZ+9roupjdX5lBgMqq0wyrCevbKaHw9CkHmFk9TDtOPfQ3b8vPu3JZKVTDHq3MvIZx
	 cFE6nrLKPtzHUPVSTgtJ9tlfTclMjjdqwQKoFusRj6KSKy51AVkTJ1kA+cgwCjfoPrx/H
	 PXvLb4XiRSrDN748pCMo84H6qcRQW7hb7Fn0gWM/KGYwre/hcOGd8d/V6DtYbAlKQ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aSFmLJWf;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E12F606A68B;
	Mon, 28 Dec 2026 02:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E12F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=aSFmLJWf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=aSFmLJWfD1HHR2Gv/KPF8ahe/6PJrnQV6pn8gZ5nbHBUpBWZyl+wXpuW4Rjw5Fu/yg3DnX19p6TOq
	 Zb/XKsdSkY5RJfEVxR05fO0XCBC6apZMZxdh2nUN+dol8LRKdvUCoR1wRW/64xKroUaJtqLF3J2PGY
	 IA66R2w/CH1ner8s=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b31cdfaefc-14ce5;
	Mon, 28 Dec 2026 10:48:26 +0800 (CST)
X-RM-TRANSID:2ee86b31cdfaefc-14ce5
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b31cdd8760-3222a;
	Mon, 28 Dec 2026 10:48:26 +0800 (CST)
X-RM-TRANSID:2ee36b31cdd8760-3222a
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com,
	Simon Horman <horms@verge.net.au>,
	Julian Anastasov <ja@ssi.bg>,
	lvs-devel@vger.kernel.org
Subject: [PATCH RFC net-next v2 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Mon, 28 Dec 2026 10:47:49 +0800
Message-ID: <20261228024749.1312869-6-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tcp_partial_csum_update() and udp_partial_csum_update() open-code the
CHECKSUM_PARTIAL update as a pseudo-header seed adjustment.  That is
correct only when the transport header is the offload target.  When
ip_summed refers to another header - for the outer UDP header of a
locally generated encapsulated packet (LCO) - the rewritten field holds
a complete checksum: the delta is applied with the wrong sign, and the
peer drops the packet with a bad checksum.  For a disabled (zero) UDP
checksum the open-coded update writes the delta into the zero field.

Call inet_proto_csum_replace16/4/2() instead, which tell the seed at
the offload target apart from a complete checksum.  Pass the transport
port delta in with a separate inet_proto_csum_replace2(..., pseudohdr
= false) call: on a seed it stays the no-op it has always been (the
device or the segmentation computes the range that covers the port),
while a complete checksum now picks the port change up, as
tcp/udp_fast_csum_update() always have.

The port rewrite happens before the call, so the handlers pass
cp->dport/cp->vport (SNAT) and cp->vport/cp->dport (DNAT), as the fast
path call sites do.

UDP only: udp_partial_csum_update() leaves a disabled checksum at
zero, since only a seed may legitimately be zero there and
skb_csum_is_seed() tells them apart.  A complete checksum can fold to
zero, which the peer would read as a disabled checksum; 0xffff is the
same value in one's complement arithmetic and is written instead,
after the last update, since a further update with equal old and new
values folds an intermediate 0xffff back to zero.

Suggested-by: Ralf Lici <ralf@mandelbit.com>
Cc: Simon Horman <horms@verge.net.au>
Cc: Julian Anastasov <ja@ssi.bg>
Cc: lvs-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/ipvs/ip_vs_proto_tcp.c | 33 ++++++++++----------
 net/netfilter/ipvs/ip_vs_proto_udp.c | 46 ++++++++++++++++++----------
 2 files changed, 47 insertions(+), 32 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_proto_tcp.c b/net/netfilter/ipvs/ip_vs_proto_tcp.c
index 25d4576d0e12..a9f6a462d74d 100644
--- a/net/netfilter/ipvs/ip_vs_proto_tcp.c
+++ b/net/netfilter/ipvs/ip_vs_proto_tcp.c
@@ -130,23 +130,22 @@ tcp_fast_csum_update(int af, struct tcphdr *tcph,
 
 
 static inline void
-tcp_partial_csum_update(int af, struct tcphdr *tcph,
-		     const union nf_inet_addr *oldip,
-		     const union nf_inet_addr *newip,
-		     __be16 oldlen, __be16 newlen)
+tcp_partial_csum_update(struct sk_buff *skb, int af, struct tcphdr *tcph,
+			const union nf_inet_addr *oldip,
+			const union nf_inet_addr *newip,
+			__be16 oldlen, __be16 newlen,
+			__be16 oldport, __be16 newport)
 {
 #ifdef CONFIG_IP_VS_IPV6
 	if (af == AF_INET6)
-		tcph->check =
-			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
-					 ip_vs_check_diff2(oldlen, newlen,
-						csum_unfold(tcph->check))));
+		inet_proto_csum_replace16(&tcph->check, skb, oldip->ip6,
+					  newip->ip6, true);
 	else
 #endif
-	tcph->check =
-		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
-				ip_vs_check_diff2(oldlen, newlen,
-						csum_unfold(tcph->check))));
+		inet_proto_csum_replace4(&tcph->check, skb, oldip->ip,
+					 newip->ip, true);
+	inet_proto_csum_replace2(&tcph->check, skb, oldlen, newlen, true);
+	inet_proto_csum_replace2(&tcph->check, skb, oldport, newport, false);
 }
 
 
@@ -191,9 +190,10 @@ tcp_snat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 
 	/* Adjust TCP checksums */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		tcp_partial_csum_update(cp->af, tcph, &cp->daddr, &cp->vaddr,
+		tcp_partial_csum_update(skb, cp->af, tcph, &cp->daddr, &cp->vaddr,
 					htons(oldlen),
-					htons(skb->len - tcphoff));
+					htons(skb->len - tcphoff),
+					cp->dport, cp->vport);
 	} else if (!payload_csum) {
 		/* Only port and addr are changed, do fast csum update */
 		tcp_fast_csum_update(cp->af, tcph, &cp->daddr, &cp->vaddr,
@@ -274,9 +274,10 @@ tcp_dnat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust TCP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		tcp_partial_csum_update(cp->af, tcph, &cp->vaddr, &cp->daddr,
+		tcp_partial_csum_update(skb, cp->af, tcph, &cp->vaddr, &cp->daddr,
 					htons(oldlen),
-					htons(skb->len - tcphoff));
+					htons(skb->len - tcphoff),
+					cp->vport, cp->dport);
 	} else if (!payload_csum) {
 		/* Only port and addr are changed, do fast csum update */
 		tcp_fast_csum_update(cp->af, tcph, &cp->vaddr, &cp->daddr,
diff --git a/net/netfilter/ipvs/ip_vs_proto_udp.c b/net/netfilter/ipvs/ip_vs_proto_udp.c
index ab3ab9524168..4c8493067958 100644
--- a/net/netfilter/ipvs/ip_vs_proto_udp.c
+++ b/net/netfilter/ipvs/ip_vs_proto_udp.c
@@ -118,23 +118,35 @@ udp_fast_csum_update(int af, struct udphdr *uhdr,
 }
 
 static inline void
-udp_partial_csum_update(int af, struct udphdr *uhdr,
-		     const union nf_inet_addr *oldip,
-		     const union nf_inet_addr *newip,
-		     __be16 oldlen, __be16 newlen)
+udp_partial_csum_update(struct sk_buff *skb, int af, struct udphdr *uhdr,
+			const union nf_inet_addr *oldip,
+			const union nf_inet_addr *newip,
+			__be16 oldlen, __be16 newlen,
+			__be16 oldport, __be16 newport)
 {
+	/* Leave a disabled checksum at zero: only a seed may be zero. */
+	if (!uhdr->check && !skb_csum_is_seed(&uhdr->check, skb))
+		return;
+
 #ifdef CONFIG_IP_VS_IPV6
 	if (af == AF_INET6)
-		uhdr->check =
-			~csum_fold(ip_vs_check_diff16(oldip->ip6, newip->ip6,
-					 ip_vs_check_diff2(oldlen, newlen,
-						csum_unfold(uhdr->check))));
+		inet_proto_csum_replace16(&uhdr->check, skb, oldip->ip6,
+					  newip->ip6, true);
 	else
 #endif
-	uhdr->check =
-		~csum_fold(ip_vs_check_diff4(oldip->ip, newip->ip,
-				ip_vs_check_diff2(oldlen, newlen,
-						csum_unfold(uhdr->check))));
+		inet_proto_csum_replace4(&uhdr->check, skb, oldip->ip,
+					 newip->ip, true);
+	inet_proto_csum_replace2(&uhdr->check, skb, oldlen, newlen, true);
+	inet_proto_csum_replace2(&uhdr->check, skb, oldport, newport, false);
+
+	/* A complete checksum can fold to zero, which the peer would read
+	 * as a disabled checksum; 0xffff is the same value in one's
+	 * complement arithmetic and does not have that meaning.  Write it
+	 * after the last update: a further update with equal old and new
+	 * values folds an intermediate 0xffff back to zero.
+	 */
+	if (!uhdr->check)
+		uhdr->check = CSUM_MANGLED_0;
 }
 
 
@@ -183,9 +195,10 @@ udp_snat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust UDP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		udp_partial_csum_update(cp->af, udph, &cp->daddr, &cp->vaddr,
+		udp_partial_csum_update(skb, cp->af, udph, &cp->daddr, &cp->vaddr,
 					htons(oldlen),
-					htons(skb->len - udphoff));
+					htons(skb->len - udphoff),
+					cp->dport, cp->vport);
 	} else if (!payload_csum && (udph->check != 0)) {
 		/* Only port and addr are changed, do fast csum update */
 		udp_fast_csum_update(cp->af, udph, &cp->daddr, &cp->vaddr,
@@ -267,9 +280,10 @@ udp_dnat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust UDP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		udp_partial_csum_update(cp->af, udph, &cp->vaddr, &cp->daddr,
+		udp_partial_csum_update(skb, cp->af, udph, &cp->vaddr, &cp->daddr,
 					htons(oldlen),
-					htons(skb->len - udphoff));
+					htons(skb->len - udphoff),
+					cp->vport, cp->dport);
 	} else if (!payload_csum && (udph->check != 0)) {
 		/* Only port and addr are changed, do fast csum update */
 		udp_fast_csum_update(cp->af, udph, &cp->vaddr, &cp->daddr,
-- 
2.43.0



