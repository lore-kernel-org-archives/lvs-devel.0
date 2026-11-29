Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978806;
	b=SZK31kL7AKmjhyeq7nZLdRET0MQnEoycknd3jhhpphPeu/+qzPQ8QsckS3lBP6UPA9NR
	 f3ZYpsj6+AFmbc1RDxaU77wa/gLtjickePGf8kqmAMPjZG+KPJO8QVxS6gfmp1ku3VDEQ
	 clPFmnocF8ArI/gNIkFDd2LXlR0ZDlDY7AxQHzP41Z0rvtu1DFDZKs7kdhNrrgIdRnBeF
	 Fey37u2f6PoCgHl2rlcGkjCS1SqmbHdZZF0XpwQILWQawKj8225blIite19vRv+RpPvg3
	 E/sOa+OFovgxzG7TI2Fs4eYrpeBX/QB6axOImdhUc5d2kjTOROflLzs9bTZUOjTm1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9+uerOFF1aZeLUZVk6QbFPg1j6Ld1Nuq3tX/1AIeTyI=;
	b=N8a7SN+MsVixYHpfQdzhyBJuZVTj51PM8/+b+A3k+B6fjgWxuRC19dZhvaH4Ttcpeofn
	 Lt1qY3D75Ricq/TTJy/A8LGEYipPkQsVuc8PQHfHLaz3q0nVHhcxoG2DpXCo6u8KSkZdA
	 JpL4uBZ47DYFVcsA+HjlKezq3eID3tNPLmKw7UelWo8ixCIMgBidfa62lmhyRKD4yovxo
	 nV+NGc3CyWY6tETNd1APJF4wEMo3SV0GINwW8uQRTl6Rv8G6pCesgrv8OnBfBsWYI6lIh
	 FJn8Msb/Dt8SCWhcqHF75ztqK0hUrUypzL4pjpm3c8/g9TDDgiulCOHqDIrJyjT3X1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bY0FsQKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A72606A323;
	Sun, 29 Nov 2026 19:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bY0FsQKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081C81F00897;
	Sun, 29 Nov 2026 19:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978806;
	bh=9+uerOFF1aZeLUZVk6QbFPg1j6Ld1Nuq3tX/1AIeTyI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bY0FsQKV5dqHGzsaQhBhpxdQnLrkY6aQ8VWQE9Z0sahgRerNrXiHLme3e9OZOZV8A
	 8pQI9jZVfci7LxUN7iSj7KlMy1A6y4HqbBSu5sEy/QxY+KUAUwROdOb6FthGy9NnVI
	 dSXwczSsuAGT1jyLy+gp14YVvTbkHvjtOPeyUJttgrmIH7+sjjlEE/iF51wiQIdXVT
	 IbDA833nJpIRhM4KLaTRXNT+RAw8A0xz1Q6/9AdRBXgLVFBVxatkllzz0xBkuVnkrj
	 GPQ7Hjbrc8WkZSXh41BclI24lni3Xw2Y4dTTGsz+TLOXIaT9QUwxAqUYTmrgGCBwZU
	 6PHRFscFwnWhw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Simon Horman <horms@verge.net.au>,
	Florian Westphal <fw@strlen.de>,
	lvs-devel@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	Gyokhan Kochmarla <gyokhan@amazon.de>
Subject: Re: [STABLE REQUEST] ipvs: two follow-up race fixes for 7.3.y and older
Date: Sun, 29 Nov 2026 13:59:30 -0500
Message-ID: <2026-11-28-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127142432.1266575-1-gyokhan@amazon.de>
References: <20261127142432.1266575-1-gyokhan@amazon.de>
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

> Please consider these two mainline ipvs commits (v7.4-rc4) for the
> stable trees. They fix regressions in commits that stable already
> carries. Neither commit has Cc: stable, so they have not been picked
> up yet:

Queued both for 7.3, 6.18, 6.12, 6.6, 6.1 and 5.15, and the first one
for 5.10 as well, thanks.

-- 
Thanks,
Sasha
