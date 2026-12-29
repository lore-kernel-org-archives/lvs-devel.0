Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535590;
	b=zFvPrIDOfUAy4XN+xB8sWBTnaF8d1QVFhFpQNQSRlIQPFCVhQ2heJPA6Vj5Mrkbqbwa9
	 nWhP6jGAP4echtc9ZS0JVCbBOIw5jIR9YPAyAPs5KjoeTnr2a+RkhGxi+mVSAfpgB2gEi
	 aSHCWfvjhlH4w5JiE4XNLZSRvZZBIlHukhAJFotUFlVl5gXxF6vxg7iLd0oXWGGxlFBYI
	 pipuSvB0Wu9rP0LaedWlzZxg1toMenk/Y3gTGSQuxw8EYNxEZq0lzVWRmta2bNPtWRBEo
	 Mb7NVkD3HWpktG1ToTgA0G2rIJqvU7aTndvr5oIKrj0vI26hCp59ooyUoWQFAwgFYYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535590;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFDgZaGwAD2pqoohvdjNyq0+2bFjofgpbOAqUitKuUY=;
	b=BXgTwgby/EMUl8JJTS10SN+G6k8QnA9ZYAUVebFc9O7lYJcXrgdYkzROFUHV4eVb1RSv
	 Fbv1y7rS1hofoKmW329wxQONtR6Ebv+ay7XUTC0Q+mIRyRk2TYfShu3TjjoRQssokGJU8
	 hpnFF39qk7cURNrFzbnFCVys6q1SAa84rGHgbzZVjlqaaYToOUc4ZaYO+/RN/j+MjUx9k
	 MUfA6kx0RqvlfniXp7Q9LrkHRk2Ibw4YmJbOFzJvkU7pyWr0DzFplYqR+oyOj+xraln9R
	 hTspRCjnvEA0S5Bex8YJI9kPhxBbCx3rEtttfNzD9zaLi7rhk9qURwB741lX2cvQHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=heTuOcKD;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D17DE606A31F;
	Tue, 29 Dec 2026 09:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=heTuOcKD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=heTuOcKDlGFFSGVEJZaaNw035O0gCfA0/McI4xyNrX9KAzRIm2ncdmOQg4YfR9lapJEjeuKrpdxm7
	 YxXhvKiaw4zLv8oe6H7OVVKrcNBGK9mIXgzLz2B9YbmzdbnlSmHzP3x0WZwIelf9u4OP4HBjh7rDu/
	 Tcy5qX90E8naQXt0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b3379a2741-7e8db;
	Tue, 29 Dec 2026 17:13:06 +0800 (CST)
X-RM-TRANSID:2ee56b3379a2741-7e8db
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b33799f17d-a10c8;
	Tue, 29 Dec 2026 17:13:06 +0800 (CST)
X-RM-TRANSID:2ee76b33799f17d-a10c8
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: ralf@mandelbit.com
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	horms@kernel.org,
	pablo@netfilter.org,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	ja@ssi.bg,
	lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Tue, 29 Dec 2026 17:12:59 +0800
Message-ID: <20261229091302.1523148-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228161603.778860-1-ralf@mandelbit.com>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261228024749.1312869-6-lvjunyu@cmss.chinamobile.com> <20261228161603.778860-1-ralf@mandelbit.com>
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

Hi Ralf,

All three points are taken in v3: udp_partial_csum_update() now returns
early on !uhdr->check, the length and port updates in
tcp/udp_partial_csum_update() are gated on old != new, and the redundant
comment on CSUM_MANGLED_0 is dropped.

Thanks for the review across the whole series,
Lvjunyu


