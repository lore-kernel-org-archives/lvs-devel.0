Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544714;
	b=1a8BFoDKx2goJkeanKrp2zepMebVDhv1TeX7u68vHt9zlYOaYR3WJg6rPAbg/Nv59l26
	 YJ9roy0tjVoIIsAU+8T2N5noX+bdB80nJiNk4+WblY9xIL7RqMj7tF/BaI36aGllJq4Oo
	 fkS7NvW2e0Lsc3Kc9uMDXM+m8E0AmdXBFPWALAEB3YjAQgAcq4P5+J5k7UyYROXHPof0e
	 x1lLq4EvB4TRwK3O8BoDabZC2PuPmJtt1BYFu7UAp5qvngYNktByckSYOeKLSluvg1z0G
	 WdDS+JbCRNVp68BeF19/rODGLxS5cQ39td67TpU0QaSmhRIf87FElBcBrp3fv8DpTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544714;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0yc8R5dzi7XixJ7F0M9yMqyFpCubEPdUXQk/nvIbaaU=;
	b=0uZhDUIuGDrk9O0eXlBQPjhWGSANefU0OiWdmojOecYJBT97UE0Fbf8enzpI2r1EcCCJ
	 kOqz6Um4Iktt+9F02fuxQjeeOfILgzVye25qze+BpXvwAeg4Yj7M+XqmN/+t/VsvUdUh/
	 4A2nLl/SqEFzcQUSBUqCQOdJXhjNjV+E6S++hRkleIMjGvgkt3Kv7oPdxUsLWV9awglGa
	 o9DHB4KjSRyUGd3LA84KGAC6zf0c0YIWp1hZqCrCMBSiT4C1dk1Bg/+AdcCuRaDdXW8DJ
	 JrRdieYqB8zcB73+w47VD/X7GGIMUN2e68+Jcw1859mjC7lFPX/AtnRVuY57/yleZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="dkyqOL/o";
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67659606A684;
	Tue, 29 Dec 2026 11:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67659606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dkyqOL/o
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jzBGF5ZRqzQN;
	Tue, 29 Dec 2026 12:45:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798544709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0yc8R5dzi7XixJ7F0M9yMqyFpCubEPdUXQk/nvIbaaU=;
	b=dkyqOL/o9yA9CJPkm0LwdVV8o9s+XauHp4X4ugh6V1bSuuvFzzp1/dsejwqT85faJO5lKA
	aCY8nK/CNP6Nii8PK/my9r/WP2Oov+wdoC/s45cqZU7ZgR2aFxqNBsvxUu9kkMrX7D/24l
	DgcJ6aB5xv1do1cEAqJ+RI9eYI2Gb8PfpPV/Kn6RTiLPAp8WYNgynQVQdQBJAf2LBYHYz9
	GdzP9bZ0JoZA77/dxvVWrk7l5Cizq5Mz51L2WbRXhthZQm4UtkP/aA8+KhI/t+Tht0TcEu
	/auDsn5zv5FFazKIcnx5Y8dL6MWj1givzFWj3U+/NLP4qjuzIJjldllMPvbsaA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: lvjunyu <lvjunyu@cmss.chinamobile.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	Julian Anastasov <ja@ssi.bg>,
	lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next v3 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Tue, 29 Dec 2026 12:44:59 +0100
Message-ID: <20261229114459.395885-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091148.1522972-6-lvjunyu@cmss.chinamobile.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261229091148.1522972-6-lvjunyu@cmss.chinamobile.com>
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
X-Rspamd-Queue-Id: 4jzBGF5ZRqzQN

On Tue, 29 Dec 2026 17:11:48 +0800, lvjunyu <lvjunyu@cmss.chinamobile.com> wrote:
> tcp_partial_csum_update() and udp_partial_csum_update() open-code the
> CHECKSUM_PARTIAL update as a pseudo-header seed adjustment.  That is
> correct only when the transport header is the offload target.  When
> ip_summed refers to another header - for the outer UDP header of a
> locally generated encapsulated packet (LCO) - the rewritten field holds
> a complete checksum: the delta is applied with the wrong sign, and the
> peer drops the packet with a bad checksum.  For a disabled (zero) UDP
> checksum the open-coded update writes the delta into the zero field.
>
> Call inet_proto_csum_replace16/4/2() instead, which tell the seed at
> the offload target apart from a complete checksum.  Pass the transport
> port delta in with a separate inet_proto_csum_replace2(..., pseudohdr
> = false) call: on a seed it stays the no-op it has always been (the
> device or the segmentation computes the range that covers the port),
> while a complete checksum now picks the port change up, as
> tcp/udp_fast_csum_update() always have.  The length and port updates are
> gated on old != new to skip no-op calls on the fast path.
>
> The port rewrite happens before the call, so the handlers pass
> cp->dport/cp->vport (SNAT) and cp->vport/cp->dport (DNAT), as the fast
> path call sites do.
>
> UDP only: udp_partial_csum_update() returns early on a zero checksum,
> leaving a disabled checksum alone.  A complete checksum can fold to
> zero, which the peer would read as a disabled checksum; 0xffff is the
> same value in one's complement arithmetic and is written instead,
> after the last update, since a further update with equal old and new
> values folds an intermediate 0xffff back to zero.
>
> Suggested-by: Ralf Lici <ralf@mandelbit.com>
> Cc: Simon Horman <horms@verge.net.au>
> Cc: Julian Anastasov <ja@ssi.bg>
> Cc: lvs-devel@vger.kernel.org
> Signed-off-by: lvjunyu <lvjunyu@cmss.chinamobile.com>

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
