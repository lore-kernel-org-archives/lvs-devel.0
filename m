Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988776;
	b=VfPvKZ9iwsocDzzuUjzPITScdjEVfIcpzlYUuNXN7LYIwqCVi36DEaB5P2X35FTOByQ3
	 ck3jX8mLBJirBq1nnhW93dSsGUOLMi1YlYYgq8L9TLCo0fjYMzAH07M27SFXl0baY46h0
	 vqnmbKbmG+ah8QG3EFuMVXEJWcComoKbssbgwO+NPrZCyi6pbZJ7ijMfY834RhnqiuXh/
	 vTwq7nTxQEaGOmZ6sC0Y8Cfc4byPwRW5qRfW5iU9g/wHqsfHnXqK2djhWPNTqja9BF1nJ
	 yfl2yH7ynAwQdXc5c2jB19AaOiktwnwkTMbsaiKoNZqWoOj+6agDWKXJDxq3QoyTzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988776;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mS+8VFjFwmSx4PiXd3CZxiOEJbSXP4VF2Qc4a8SNnRg=;
	b=ran0hT7nKDCEGGO/NAuKvg5jyM/ppcSt/B6jOx2+ZNwPEPbc2efusEeduGNuT7xoxHYw
	 OvVJPPqlzqTJE1G35B54jbP53wm4d3NEV6HKSqOjqEWQAgdjWrqjylS3ws/muvP2tGK9X
	 ltFtDIkawkbH9pvjyZiruad2eKKyVcF9J8yUWmheBI17nk9htHTsMnG7N5HvLwWixQ04e
	 R4z7fmeJciji3utyNE5cooZfDfRdlkcQZM35+5ECc4Mst1tuCvA4Pgs2sPKU8RLB8frEv
	 FTgfFmuXbqLQwQEn0g1ChU044rJGR+uu8+8MVeRIDoyERoQ3T+q6S/onPknUMQXQKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XPdZ5JjP;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38F6E606A31A;
	Wed, 23 Dec 2026 01:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=XPdZ5JjP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=XPdZ5JjPszNSRRvzV7R62zDpEtoj/WeS7jrMTaKwkXn/L0ADiXRhMtbB0B3MlGYmDmQ17Q4PqXong
	 GYCZ7sGQpc8qGNM+CXSIRCX7B4klLjT/hU39a66G3M8qhMto3Cow3tPwIzMaEfM57fNrfnE5QSVDSk
	 LSi4DOglLA8qXdgI=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app04-12004 (RichMail) with SMTP id 2ee46b2b21a3bf9-eb597;
	Wed, 23 Dec 2026 09:19:31 +0800 (CST)
X-RM-TRANSID:2ee46b2b21a3bf9-eb597
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b2b219c099-81ce0;
	Wed, 23 Dec 2026 09:19:31 +0800 (CST)
X-RM-TRANSID:2ee16b2b219c099-81ce0
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	lvs-devel@vger.kernel.org,
	lvjunyu@cmss.chinamobile.com
Subject: Re: [PATCH RFC net-next 0/5] net: handle LCO complete checksums in inet_proto_csum_replace*()
Date: Wed, 23 Dec 2026 09:19:22 +0800
Message-ID: <20261223011922.533017-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179793144755.3287.8970372967792482144@kernel.org>
References: <179793144755.3287.8970372967792482144@kernel.org>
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

The underlying issue was triggered at runtime, twice, through two
different caller paths of the helpers this series fixes.  Both
reproductions were measured on the netfilter series that originally
reported the problem (and that this RFC supersedes):

1. conntrack NAT path (__udp_manip_pkt() ->
   inet_proto_csum_replace4/2), netns + veth + vxlan + iptables
   MASQUERADE --random-fully, 10 fresh connections:

     before the fix: ~1080ms average first-connection latency,
     10/10 connections paid a SYN retransmit (the SYN-ACK was
     dropped by the receiver for the bad outer UDP checksum),
     UdpInCsumErrors incremented once per connection
     after the fix: ~29ms, 0 retransmits, UdpInCsumErrors
     unchanged

   tcpdump on the receiver shows the corrupted outer header:

     10.0.1.1.39999 > 10.0.2.2.4789: [bad udp cksum 0x6645 -> 0x7d3c!]
         VXLAN, flags [I] (0x08), vni 100

   On veth/netns the CHECKSUM_PARTIAL packet is accepted by
   vxlan_rcv() without outer checksum validation, so connections
   still succeed there; on physical NICs without RX checksum
   offloading the receiver drops such packets, which is the ~1s
   retransmit above.

2. flowtable fastpath (nf_flow_nat_port_udp() ->
   inet_proto_csum_replace2()): also reproduced.  After the
   conntrack entry of the outer UDP flow is offloaded, the
   packets bypass POSTROUTING entirely (the SNAT postrouting rule
   counter froze), and a packet left the egress device with the
   source port rewritten by the flowtable helper while its outer
   checksum was left stale:

     10.0.1.1.17905 > 10.0.2.2.4789: [bad udp cksum 0x176a -> 0xe907!]
         VXLAN, vni 100

Both corruptions are produced by the CHECKSUM_PARTIAL handling of
the inet_proto_csum_replace*() helpers themselves - the code this
series fixes; the netfilter callers were simply the two paths
where the packets were observed first.

The remaining callers covered by this series (act_nat, the OVS
actions, IPVS, nft_payload) and the fraglist GRO state are
audit-verified rather than runtime reproduced: each would need
its own deployment scenario to hit the same state.  The cover
letter and patch 1 state this distinction.


