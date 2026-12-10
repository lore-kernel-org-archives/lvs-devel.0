Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913539;
	b=ZR+l8Anl3QP7ZmpkkLfqYMFdWtM69E9hF4tt5db/vLw3m63+SNrGxQhaim/U6jqPJ2Jp
	 c6TpGMW/mxsHKb/tqFkOnqUXKwWFFAxL0B3D1BCqCoKWdKkN9HUlsySQrBhPAg7P2h1ii
	 D/YconL8KZ5qxC43J0yKdTuyLkUY8gSdnOk1YX8j7dgRz+zN9orcuyfwZe2GK7ViWwbsl
	 FvEUNhzfZzcddedmYkKGnPvqnpJNpjVMtRcGIq4vGoRAKIYPe0NJjEgmcJr1CrLqvFlPN
	 HAAlrB/qTxzxtiJpTHmRPWsTrOLSwmhGNUzM7o9EbB4H3a4Q2ARowXfAnGwGy4WwtYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913539;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jE6/msziShcHklvY5L7q5gZLfLykZ8g4wc+Lhxy+nhc=;
	b=Om4qi1WEnC4RGZsNDLauhZBuoEOyPayhflOdVR6PYdIb3o9p0xzeIYeNF42OrnAGucXE
	 xT5wzr6eZrVk/RA8s/y25ElxYH0MUywBdahOs7+BbfrlNAZ7lpxCIb5H9FPN3wimFwWaq
	 bBbHEWg6hsoV9XSVdyzh9cJKXE28qzJ4RYUgcOXUuK5nBeQT2eY2WZnaO/0CFBD5N9NMj
	 ZEH6hsccsftBil7xGqBY2O1MZeaEZNHCKPQBbMBN9+nrwwesLKvFiynujptcLQO6ZSrUn
	 wtNDuX1tzBSGP04QYdN+YaG5cOREQAQhBGMkUvMhsn5/t2uSxPnsMzGagZYDS9Ppa0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZHzrMqJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26540606A32D;
	Thu, 10 Dec 2026 14:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZHzrMqJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796913538;
	b=pOaBjGCMpHtPXz8t0idICdgPEigjJMGyqZ8fzHAMNCKd7jTVsPQEqoBHPal5cPebs/F1
	 AJbAi9IM2MMY1BT+zCF15A3lI/zw28aPucDqU+rnzqDj/FX+6MO5kfMjmCZGYhdSqI/F4
	 02NVurntoaBUyCUfkbPHt4mCGQfTHRmid2VMMmp2HpeahEPxyn/pkwj9Swvw4/Nxmi+q3
	 AiJyLptZsmP6WH9KRiBHjm60aFHDsX0Td5qJ0iRUISSYjasVXET31mE8pUluw9ZkF9+y0
	 ByoEiRHUqVqwH+E01PRU4HCoKQJvZlFnHfP1mYU9dGTT4L8uKZRpsWbf6Lbdb6RTTCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796913538;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jE6/msziShcHklvY5L7q5gZLfLykZ8g4wc+Lhxy+nhc=;
	b=bXr2LwYEoGbX3J0Hri7OXn7sf6Jis/HWrCIpRgU8CHA0EzBKdY27AME7zxWsSYX2HnG5
	 fX3fXe49KNsEDMHZwupGdS7yMRNsDLTiTFVvBlVwbRdtKf41FzOjCQUZQ8kep0VZXu8Wl
	 LInfKR8P/ZsvHJluSfCEo6LuPU8Wg15W/UMmivjNg2emW8/xvcgKBQrE//L0pafnwNZgS
	 8ZTNE657umSNMfaLkvUva4EnWvxZP+XJhvU1+BiR9kmjyXt5faGRDl/8WvJnXURxaaAGv
	 cqc9llVnXqJb2i9rEa0pq8v5N0+7fxms8+Sn7RxAxLWaXDa3orcZH7K4u+Qsl9jatxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 61E581F00936;
	Thu, 10 Dec 2026 14:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913538;
	bh=jE6/msziShcHklvY5L7q5gZLfLykZ8g4wc+Lhxy+nhc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=aZHzrMqJdwjey6Bg5iD4Er9fYprMIJCK5+NvIwDm38ZzM2Zw75m09qrgpUY+QSqDu
	 jmCWiL4nLRHXtqFMIQ0z7BCM9Ok632LNKZuWb11in6zG8Y30CWqH6V7YhRmL8Zxkz2
	 XUji3JLxizhszSmdWLN9x+gkSBlwLDYRv2vy0uKfD3wkwdoE6YtNBLEdqhNGSTHT2C
	 6TuBZ3W9G/pchqvNXNtUg4zAFn/2qf9VEx59xwpnn0QtVo+aPS6+Vl+CS404/Xzvih
	 Pk4Q4b0vIMOfPCyuBygrnJFJmWmhMjQqcA7fabAPQ9DUKpRgCDt70GPqAAWYXM0Jqm
	 MVc7jqaKm0rgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8AB59520F9;
	Thu, 10 Dec 2026 14:38:57 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates for
 local routes
Date: Thu, 10 Dec 2026 14:38:52 +0000
Message-Id: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwrCMBRFt1Le2AdJkChOBRfgtDhI41UjbRLyk
 ULp3k11eO7nLJSRHDKduoUSPi674BvIXUf2ZfwT7O6NSQmlpZKCx2DNyCnU0io7RY5TqYwDzP6
 oBwOhqX1jwsPNP29P18t5yzwKe8yFbv9BrsMbtmx2WtcvfmJOz4oAAAA=
X-Change-ID: 20261210-local-route-icmp-pmtu-e7ea486bae06
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>, 
 lvs-devel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796913537; l=2685;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=sHvsOUuwCfTwBaIVWl5XShvMpaDyk8GeaTxO4/HFD94=;
 b=YwLESDxgY5RIhA/H3mdZBhHLLAAs68Y9JNclcLdXV+erFsre5DaOL0mWhDwYt3mYPK8okp9Iq
 sDjvNebaDIYBFPzyK3sJwPZpdGHxswUDkBDkp8Gaf6MW6U1wH0FwOqq
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

The socket-less PMTU handlers, ipv4_update_pmtu() and ip6_update_pmtu(),
apply the MTU from an ICMP error to the route for the destination of
the quoted packet. They do not check whether that route is local. So
any host that can reach another can lower the PMTU of the other host's
own addresses: 127.0.0.1 and addresses on lo for IPv4, and the host's
addresses and addresses on lo for IPv6 (not ::1). One error lasts
ip_rt_mtu_expires / ip6_rt_mtu_expires and the next one renews it.
With default sysctls this takes the MSS of new loopback TCP connections
from 32741 to 548 and makes DF UDP sends to 127.0.0.1 over 600 bytes
fail with EMSGSIZE; on IPv6 the local MSS goes from 32732 to 1208.

This is an RFC because commit 097576468448 ("ipv6: allow PMTU
exceptions to local routes") allows exceptions on local routes on
purpose, for IPVS with a local client and a tunnelled real server. As
far as I can tell IPVS creates those through dst->ops->update_pmtu(),
passes only outer tunnel headers to ipv4_update_pmtu() and does not
call ip6_update_pmtu(), so these patches leave it alone. Julian, is
there anything else that relies on the socket-less path for a local
route?

Testing: net-next 984c1923938c with and without this series, KASAN,
in a VM, network namespaces over veth. Forged errors come from a
second namespace.

                                                 without     with
  ICMP mtu 600 quoting 127.0.0.1 -> 127.0.0.1    mtu 600     no change
  ... quoting a /32 on lo                        mtu 600     no change
  ... quoting a remote destination (mtu 1300)    mtu 1300    mtu 1300
  ICMP mtu 1200 for a TCP flow, in-window seq    pmtu 1200   pmtu 1200
  PTB mtu 1280 quoting the host's own address    mtu 1280    no change
  ... quoting a /128 on lo                       mtu 1280    no change
  ... quoting a remote destination (mtu 1300)    mtu 1300    mtu 1300
  IPVS: local client -> VIP on lo, IPIP to a     VIP mtu     VIP mtu
  real server behind an MTU 1300 hop, 2 MiB      1280, ok    1280, ok

No KASAN, lockdep or WARN reports in either kernel. The series was
then rebased onto 71a58f7ebc7c; neither file changed in between.

Not tested: IPVS over IPv6, and why ::1 is not affected.

---
James Sawyer (2):
      ipv4: ignore ICMP PMTU updates for local routes
      ipv6: ignore ICMPv6 PMTU updates for local routes

 net/ipv4/route.c | 6 +++++-
 net/ipv6/route.c | 5 ++++-
 2 files changed, 9 insertions(+), 2 deletions(-)
---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
change-id: 20261210-local-route-icmp-pmtu-e7ea486bae06

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


