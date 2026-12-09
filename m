Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811427;
	b=bLAT6McOhFQ42VUgVbHyCdt/d/P91iOE/2sljYL74swwWK6tcRq58pHAM1Jyleo/9TSQ
	 jETOfnVfwMBo9kapOeI1/6palEuX8KRJCGHs7S3flmbG8KaNit+OV3cpt5fp1nAaMi0/v
	 W9cNz1aO2J7dKW0Dzk3+KBHbHK6JHOWjGceGFyipSRqiGDDjShjEROP7Uxjb2KmyCqyDl
	 ZmZwPBgDTMvj888m7nb7KeTTsKeRUPzn/gtE6O8dub1F3pGo0NLZYLXXtoZ6QbVXi8dqG
	 hgmx15t+QIu/EjoJhI9oeqoPswP1GgEQ6yZg4/dD7hiv1O+d8AY19RBPax6EMRA5eGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Kgw6sge9JKka61WpBPDMyCbVzV/pssx3bernX8rxUfIEhkQDAK1iNAOPFmMgy2QmyHWi
	 cgBXtjBQJ8RUIcuEKj/F7sKXXc+In2gFwB+uS8dqPvnFSc8nsdCK0laay4NmCtrHRw7Kg
	 bCW07L9bvQI3GAyiP3sU5n4K3oyeyB+xmnUOWOBksBLCXwgO1HQlId+ADkF2vXmnQ6hTb
	 Er+7C6EokEY2HVKWbvVtzhiJZP4zZfwZwxOX7C+3tSj1ZiDHjUX9KRT5sS/olhEiU6FEi
	 Ije2WB8CIMifCwMptkdj0VY4UFMkBEu7+ccS0jyHIWn1ykzgmenLV++/SGQm0SFkjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJvKWADA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E74F606A31D;
	Wed,  9 Dec 2026 10:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJvKWADA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B50D1F00A04;
	Wed,  9 Dec 2026 10:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811426;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJvKWADA0pwixHtaPZqpSLW6kZdDwfgzBofvJh5HRtokXtpU4PohSph6yeG/EMK2K
	 I3mQbOrgAMO66dXoLtBMYWc+bZ20WBcQaDbj1pqr538I/gDYZjsDkL0zE/V+QSpcCH
	 4T39W35DF98EXex/yd+bmS3SS9gHItkxBBRFW0fFJlalCzrb6g0IfZ+v+TiQ0rs7St
	 8BgSOtASyLrl1hUAt+x+yR2o7dILci2csB9pNvBZ9LUL3wumvQwQ22vWULic7H3o6S
	 o/Ws5QkIL/jNy7lv5LqMgnKMwlOvnezPK+KmQSvxeh4jJ38u5Ddm/rQC464e/RyWWJ
	 OpCYjjGf/7poQ==
From: netdev-bot+sinfo@kernel.org
To: zhuorao yang <alex000young@gmail.com>
Cc: ja@ssi.bg, pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH net v2] ipvs: inherit forwarding fields when binding
 hashed connections
Date: Wed, 09 Dec 2026 10:17:05 +0000
Message-ID: <179681142560.3307.880014345822182011@kernel.org>
In-Reply-To: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
References: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
