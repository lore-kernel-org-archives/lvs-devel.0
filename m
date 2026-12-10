Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913924;
	b=YEcqHcms2Hl2Kbn4QDwW9n/C2Ftp50Iir8MHc8qqbr8re0WhW6eP79T+l0WLSLjB3phX
	 faIWQgZqErDoYG9yHXRMVXcSn56LW8Qyv+ZyTxlEVSCcffhYO5DEKx3kcUZsD25KKxZt2
	 H7qDSKzHKNUxSTu4NQL4MzM4HjdRS0efEAVHttdY7hiXUBANpdQb6R7Wtr/H5ryPJb+N/
	 pfEqGWTxOHdKjevMsCVITMVr81jrNnkXVDCEZIngrF62LS6Ay6qcmpQCHndoaiICrisBO
	 wpvBOX7KEuklWtkJIsUSEObi5cpetBDZu5juJJUDJprlAMeAbkIbJJVRl+v3pd05uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=JhX+rDIwTwjLqK3KCqz0lSELXYT4GjzsdZHeC5bn0ESDj3VPxN4UIA8A0IEt87RRIhV+
	 DSiLORSD/XLUJvOEELwPYQS9hE6kenKfuCyPGBABuUPiOwGNO+vjA/WJRBXxjeJd4XttV
	 /TIhqghwIFMx79GF+SEh9Z1FblZbpmDV/Izfij42ocyanPc5toxErXahLHEhDbpCRKx3H
	 FZOnhyJe1vmj4ARLiArGEsYfCPEiOlBioXViVUkIblG2LJ8hkYeqIKtedK8DBCJG5GzCH
	 Bn3jKi0KUAiC4OfG3sW3rWWHZjIFnFzISUGcOlpNQJD9d4LVnV6n62q+YuKOMo51Oww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjCvB2Ug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BC9606A31D;
	Thu, 10 Dec 2026 14:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjCvB2Ug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D571F00A04;
	Thu, 10 Dec 2026 14:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913924;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjCvB2Ug9hU4tkQOFs5q0NLirQ+bdfDbp6ofNY2KS4Bu117AN7gsrflG4z0uvDcDP
	 5sU2DJcWnicEyhb8xLHSricvadrjkaRL/J84kFOvPdNMFlFPfHSKPDcVvGY9OFXHJa
	 F1Kr/LRpR/G/agwgN8HsbR/nl5Xar5wiM5mb+7dt0hZ74T33G0mwj0KsNi8sH1mQBF
	 2obxAkJRqPfFsXiLZC3HnBxseWuy+Ymiqh1phhPK+BkBNgoFI26svCWECtOc3fwdHB
	 52HP0G4QJWyxsDFk5qm2WeNvpOqrL4d/J+grZVreSKcQNL38swaNxKbPcFDDLSLtZ/
	 sKfOJ957uy4qw==
From: netdev-bot+sinfo@kernel.org
To: James Sawyer <james@jamessawyer.co.uk>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, Julian Anastasov <ja@ssi.bg>,
 lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 0/2] ipv4/ipv6: ignore ICMP PMTU updates for
 local routes
Date: Thu, 10 Dec 2026 14:45:22 +0000
Message-ID: <179691392273.3307.8255468227847552367@kernel.org>
In-Reply-To:
 <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
References:
 <20261210-local-route-icmp-pmtu-v1-0-7ea407a05d22@jamessawyer.co.uk>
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
