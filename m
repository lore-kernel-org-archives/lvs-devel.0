Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938522;
	b=hij4gVRPE+vQcQs0/CzQn5uVxxxYwYDfV7wmMoKXDQpGsVV8VJrQ9A31nOCqOklE1Iov
	 9jwes6rJ7rn7m2J1K3m8EuS50i26tIJaRoJcdQ8+JPHJLHSEE/6OWgf/1m0hkiZjWpckC
	 I2gXV+sUt7CqzFibx/bo9s6wKNPEM6IqWVAASBr9Hi1Vgt/M89WeYVJ2TgBPLHVBetDj3
	 EGz2huIEYuQCMe9qlGEAm4zvuvnN4s43Dy37O40qodGsIr882cj5VWJP7kyIGEg94YLYl
	 FBXJ4eSAPOym/dODFgKtVOSPnYIxADVPcXet7j/+CTtAQ96Q0gXU4mDL/SQo3oJ7hyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938522;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FwcdNk4F/GabWOIQrkWGSxCMJi3DEsnRAEOksatWaNc=;
	b=yOJLhtCvx6NLfGtj50fil5HUWE5pDG8Uf+yL240PQRWN3lQo5P9D4s2LZzJ5gZLRxvV+
	 BkUV32bCrvKj/hsSI5hNidlrKruR4FJ87leiiI8gu0eu0EM5butpxgkZOG0eZwd3u9deC
	 YWYHw682N3H+QgmVzPz49h4XjoDPiXABSFKQK6tX9vqbDQkqm0MZfZEJEtkIYa0eSogeG
	 1STMLII0HruWKjRjkRxVgGlQlnHKwftortHF0adQ7BAu3PBOqDwp0wOYYuZL5M6Q4pdtQ
	 rH09mAmjwmOvwNibaFN2BO4uygbWqntn71yjjVy+W9rWvnBTz3h7FibjQH5ddULK4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="U0t/CLCz";
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BF3606A329
	for <lvs-devel@vger.kernel.org>; Thu, 10 Dec 2026 21:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BF3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=U0t/CLCz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796938520; x=1797197720;
	bh=FwcdNk4F/GabWOIQrkWGSxCMJi3DEsnRAEOksatWaNc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=U0t/CLCzoXZWlsqXfLwtFQAZa7NNaIdAy+4GrhWs2/qIb+4rWd5DskpUtrYklxOnf
	 yIwK8X2Xwl9zgfjS0sLflrLxiGLvdgag7Uk/O4Z8dG69et1DBH2bMAEYvMCOzZ2oCe
	 C9EVixnKP8YUF8eURV7hbGYOOd+nL/mRknutlGbWS34UC9QYnEF0NOns7bfWWxxbt3
	 Iz0sk58dSbiYAoCaRqyrk/pjqKF9Ei4wAInVDP0/s9s2P4n+xwwk9MIJW9E4LXesAo
	 nRA7Zv4rsOtYlLsTxwfmsr2dIN+g3BPVFFgaV7Cyu3UzkDiOOSzupuaILhfcGKiEdv
	 awrgHYeoR8zlg==
Date: Thu, 10 Dec 2026 21:35:16 +0000
To: netdev-bot+sinfo@kernel.org
From: James Sawyer <jamessawyer@protonmail.com>
Cc: James Sawyer <james@jamessawyer.co.uk>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>, lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates for local routes
Message-ID: <HEGiRrsgoh9hA4oVXtnTmBVrw_RvEsSSA6H6UbNyAkfBD0F1qbx-1xQfPrtsCe16ctVfvUL0AQhMJkIuB3MBt61HeGNUoWWAMD0QjtuDT9M=@protonmail.com>
In-Reply-To: <179691392273.3307.8255468227847552367@kernel.org>
References: <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk> <179691392273.3307.8255468227847552367@kernel.org>
Feedback-ID: 659972:user:proton
X-Pm-Message-ID: 30dc23c1a13db820f4a029eca010775303405e02
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Manual code inspection with AI assistance, then a runtime test.

I was reading the ICMP error handlers with one question in mind: what
state can an error change when nothing about it is authenticated?
ipv4_update_pmtu() and ip6_update_pmtu() look up the route for the
destination quoted inside the error and apply the MTU to it. Nothing
stops that route from being local, so an error that quotes 127.0.0.1 as
its inner destination lands on the host's own loopback route.

On stock Ubuntu 7.0.0-48, in two network namespaces over a veth, one
forged frag-needed with mtu 600 quoting 127.0.0.1 gave
"ip route get 127.0.0.1" an mtu 600 exception for 600 s. New loopback
TCP connections then used an MSS of 548. The table in the cover letter
repeats the test on net-next with and without the series.

I'll put this in the commit messages if there is a v1 proper. It's the
kind of digging I enjoy, so I'm happy to run any other cases reviewers
would like to see.

Thanks,
James




Sent from ProtonMail, encrypted email based in Switzerland.

On Thursday, 10 December 2026 at 2:45 PM, netdev-bot+sinfo@kernel.org <netd=
ev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
> 
