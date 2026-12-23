Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024874;
	b=yIOv+f8G7dgEyUu9kL/0D4ncWoUkvefW7bP0/i5dctbXNjdPR7TvrHvw3unTynUAVjQW
	 M96iPcKz0eBfGqWgJ1OpY2HD9IoUg0+Jv5IV6Ryrgxe/58NzsEmJiyr8E7Yj1iBlS+J4i
	 XRpASobIRJo+eeiEZWU5oqhEqagOkT41znEEOUcdAcxgsqWtJVgwb7Nk0qMOdw8/dN1D3
	 /AJkuQ+Ss1GQBKnF59/9QbVuZh6RuG2jFm4FFpPTrmAKi6+srDwVfLNH+VE5RylpOHDy8
	 +csK8LSt+54HJVOMUO97Q1aUX409a+4VlFvv4qh/pCTo7+W9zd/wqIiC2XkNH0lD5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=44Lf+8zzUAFmNaLUFJjF+vGbjZAICVosCQbaSxLRz+ynH0+qSMdaACm0tD9GBSLY+caA
	 OpP5KNQjE32IBt/bPXz5ymJSJ1O/u6C/DIvX8tRZXYfGBIHEOdbDstGBuBhnjyZGWUzAb
	 JR2Mwsw7yM1RMsARV5bvcwwuzf4dzukSYAsseVE10Um1pbQYeZQiXoPwNfqMQWr+ES+Av
	 50bU+eKef7uwdXu2+AypDZdYbh/VC0lYRJeU2DjbgqLDJTSERQeMqF/I1csRjXVXboF2D
	 Sl/ow2K6t31B+clpremps4IKU9KYZhFddP+y/25b81hum5y41pQxtlI8pPoCVgWDjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noxLwh2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82618606A333;
	Wed, 23 Dec 2026 11:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noxLwh2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484751F000DA;
	Wed, 23 Dec 2026 11:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024874;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=noxLwh2Rck+CiFNz/ByggvT/w6ku7JfDGo0l9+EMVJIDPicJM841LYCsIZxLHqJlE
	 7Dk4nvnj/fgeCihVOSNrUvF4XiAhufCXm36+3qyKYbJ6HFmlWsVsZW+8EIQNjoeCwp
	 zWBvMHWE+reLzCOiK6VGy4mUm8OMTQyfVzPi5N8KYjr1BVxS5UpP0+5MLsNbs1h1hW
	 NK12F7VCzwApGJ5bxbIGmU+6k/RWOg8IpLmzps/7o9zOcUK2u5Ho7X1Q6ZT5CnGy34
	 rmmoQEdVRfZ3FLYYpYhpsfLle/Tomh0LJR01wW2qabIYDB0Ld1kPjz8FLRTnfpFA5R
	 2bNGH5Bx0+VEQ==
From: netdev-bot+sinfo@kernel.org
To: james@jamessawyer.co.uk
Cc: Simon Horman <horms@verge.net.au>, Julian Anastasov <ja@ssi.bg>,
 Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
 Phil Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Date: Wed, 23 Dec 2026 11:21:12 +0000
Message-ID: <179802487275.3287.11064556551615609623@kernel.org>
In-Reply-To: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
References: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
