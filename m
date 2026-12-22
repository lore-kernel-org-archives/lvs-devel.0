Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931273;
	b=d/zgLArku6Zukn7zb/nByciCXhJw/rTeZLYFszwAUj6xlY84eyfA5jYNGBhUEjrfqBXQ
	 6t9kwqX/xnNWgajMD1g59QmaWuruu2GLMUTaLbi/IdCi4YAHuDyCDv41xM6sauQ5C1faV
	 dALjj4j+xG+3BJG28SjvHV/ZF0k+7QpLkbQN1t5bqtMtpDlsDR6EhHgF8EsMpcKOEnnq/
	 TTvyPMzhrXOWkr8EDmB5D4KEoX3Oo1TZsFoBECvP5Ablv/ezVq67TmOOqMpA7kymR9GrJ
	 VYFJIPEU5rMeMTaqwzSqVM6ZTtbDplQbeBI0omJr7I3PNQ7IFot7/iJ9sznj6ObdDiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931273;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+PM5lnGXnZOAwb1qC+ODGIQ+rJ7SrhF3JGCSu3uewbk=;
	b=XkeVUXjCgDbGUOBGrQ/167Jg+fDmiHyY25gJ8yI9C09so3ng62cmEvMNCMMcfaRIlcpw
	 amuXlU/Pj2GcwIVbf88/Cr5SJUf9jC1B0pWXxK66sJWLn4NX3JNOZkaz2qbTVuTq2CoOf
	 jvLiEKUbWYlBccRgHmqrgG5sZueySzYTJsIZzaPQxzC65nuVOWt94tc0CkdXAkMaaf7Aq
	 DgVA1ZH3umY3e10F4sIh52Osm6eK0yxUpP94iCkYnVMpUzb15nx/Gj0hn2qMuP0Y1xCuu
	 nx2o5x2HTOZmg3V1Gnjv2qE7MjIokCKH12pR47s2Xq3lBAOyDjRX8dGtMRqLpW7i3DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wFYpszKA;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E529606A681;
	Tue, 22 Dec 2026 09:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E529606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=wFYpszKA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=wFYpszKA+fuDWHpZ6nK15DoLwpeWVBw5nEiBB5xj81gOD3KYDtHFXTXN0pamj1mrPEzhE17iTS5Sm
	 KXrvq0cnr2zNiHVXg/EzO36fdBuCFpVQxdlrtI3Wysen8n+uqYev7u5pxmML0TojrUzxJpY/hje6lv
	 JR1tCFu67eGDlmfE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b2a4106dfe-22e0f;
	Tue, 22 Dec 2026 17:21:10 +0800 (CST)
X-RM-TRANSID:2ee16b2a4106dfe-22e0f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b2a40f3ae4-af08d;
	Tue, 22 Dec 2026 17:21:10 +0800 (CST)
X-RM-TRANSID:2ee26b2a40f3ae4-af08d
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
Subject: [PATCH RFC net-next 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Tue, 22 Dec 2026 17:20:50 +0800
Message-ID: <20261222092050.523576-6-lvjunyu@cmss.chinamobile.com>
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
CHECKSUM_PARTIAL update of the transport checksum for the address and
length changes, assuming the checksum field holds the uncomplemented
pseudo-header seed at the offload target.

That does not hold when the rewritten transport header is not the
offload target, e.g. for the outer UDP header of a locally generated
encapsulated packet (LCO), whose checksum is complete: the delta is
then applied with the wrong sign and the peer drops the packet with a
bad outer UDP checksum.

Call inet_proto_csum_replace*() instead, which tells the seed at the
offload target apart from a complete checksum and from a disabled one.
For a checksum at the offload target the result is the same as before:
both compute the seed plus the address and length deltas, and only
differ in how they write a zero sum (0x0000 or 0xffff), which the NIC
treats alike.

Cc: Simon Horman <horms@verge.net.au>
Cc: Julian Anastasov <ja@ssi.bg>
Cc: lvs-devel@vger.kernel.org
Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>
---
 net/netfilter/ipvs/ip_vs_proto_tcp.c | 25 +++++++++++--------------
 net/netfilter/ipvs/ip_vs_proto_udp.c | 25 +++++++++++--------------
 2 files changed, 22 insertions(+), 28 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_proto_tcp.c b/net/netfilter/ipvs/ip_vs_proto_tcp.c
index 25d4576d0e12..30159d4c18a8 100644
--- a/net/netfilter/ipvs/ip_vs_proto_tcp.c
+++ b/net/netfilter/ipvs/ip_vs_proto_tcp.c
@@ -130,23 +130,20 @@ tcp_fast_csum_update(int af, struct tcphdr *tcph,
 
 
 static inline void
-tcp_partial_csum_update(int af, struct tcphdr *tcph,
-		     const union nf_inet_addr *oldip,
-		     const union nf_inet_addr *newip,
-		     __be16 oldlen, __be16 newlen)
+tcp_partial_csum_update(struct sk_buff *skb, int af, struct tcphdr *tcph,
+			const union nf_inet_addr *oldip,
+			const union nf_inet_addr *newip,
+			__be16 oldlen, __be16 newlen)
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
 }
 
 
@@ -191,7 +188,7 @@ tcp_snat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 
 	/* Adjust TCP checksums */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		tcp_partial_csum_update(cp->af, tcph, &cp->daddr, &cp->vaddr,
+		tcp_partial_csum_update(skb, cp->af, tcph, &cp->daddr, &cp->vaddr,
 					htons(oldlen),
 					htons(skb->len - tcphoff));
 	} else if (!payload_csum) {
@@ -274,7 +271,7 @@ tcp_dnat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust TCP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		tcp_partial_csum_update(cp->af, tcph, &cp->vaddr, &cp->daddr,
+		tcp_partial_csum_update(skb, cp->af, tcph, &cp->vaddr, &cp->daddr,
 					htons(oldlen),
 					htons(skb->len - tcphoff));
 	} else if (!payload_csum) {
diff --git a/net/netfilter/ipvs/ip_vs_proto_udp.c b/net/netfilter/ipvs/ip_vs_proto_udp.c
index ab3ab9524168..452184a7534e 100644
--- a/net/netfilter/ipvs/ip_vs_proto_udp.c
+++ b/net/netfilter/ipvs/ip_vs_proto_udp.c
@@ -118,23 +118,20 @@ udp_fast_csum_update(int af, struct udphdr *uhdr,
 }
 
 static inline void
-udp_partial_csum_update(int af, struct udphdr *uhdr,
-		     const union nf_inet_addr *oldip,
-		     const union nf_inet_addr *newip,
-		     __be16 oldlen, __be16 newlen)
+udp_partial_csum_update(struct sk_buff *skb, int af, struct udphdr *uhdr,
+			const union nf_inet_addr *oldip,
+			const union nf_inet_addr *newip,
+			__be16 oldlen, __be16 newlen)
 {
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
 }
 
 
@@ -183,7 +180,7 @@ udp_snat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust UDP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		udp_partial_csum_update(cp->af, udph, &cp->daddr, &cp->vaddr,
+		udp_partial_csum_update(skb, cp->af, udph, &cp->daddr, &cp->vaddr,
 					htons(oldlen),
 					htons(skb->len - udphoff));
 	} else if (!payload_csum && (udph->check != 0)) {
@@ -267,7 +264,7 @@ udp_dnat_handler(struct sk_buff *skb, struct ip_vs_protocol *pp,
 	 *	Adjust UDP checksums
 	 */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
-		udp_partial_csum_update(cp->af, udph, &cp->vaddr, &cp->daddr,
+		udp_partial_csum_update(skb, cp->af, udph, &cp->vaddr, &cp->daddr,
 					htons(oldlen),
 					htons(skb->len - udphoff));
 	} else if (!payload_csum && (udph->check != 0)) {
-- 
2.43.0



