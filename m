Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426263;
	b=0v6u5+P1b8GzN4mczvFxtamr4bbmsWZitVw+NUShSLW1rDPmZ0Y6ufZfpxZQaoM7GM3N
	 PkyD5LDMIMBeLOvSA+RTiPWV/YtcmI9do2r2VJZoB3WfsxcVSC7y0EXmzE77s+5SkTDRV
	 lcb+A8MM7T2Uj+BLtPvyd0xe+nmnej0qwlmXz/a/XB/eE8Cn+cPUUvl+tg73swOPIuAzd
	 /FWeGFlqIOVPcmW7Am0GIFat5Y8JAkVzOswioZvUwNZbrThcGI9GstSab/iilOkPhSEi9
	 cMjA0rWwV25pFYIrRbmfac/hkQ9h3Fn+XJCUxIn/SLxrbCfoILY0ZJVgMahoMNmP3Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426263;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j9Ma2jPjy+ItzK68mpwypFs4C81m2Kv+3yPdb1YVB+0=;
	b=GRqNwc4ASc85XGXjpW0zW1rNL6+iZWGfo12lFQZYKCSfMcr0EbBqTJPxqaJVxdt9oBHz
	 AS+GRB/Vise4Ed6UKCxaTGUKwGke6k1GpxTFgKrQahw/gxeDv5UhfAnMsgGHAWJ3fxDdW
	 ykRFQjrAVjSbF3rgiw/ZzahpLJZJQZEWXujfzfD3l5HSf7coKMjczbtYDc47zMtriNJQt
	 eMoWhpNAffC0w12UMduwpTAC80LWjQVVpwop7rb2xZYe5V3iD+Hh5rRxJDz4r0JRhivve
	 ZaP5xBPGNaZDsqkWKatO78P03jDWqy5E4l+rYN6Full9yNGrnf78xL+hdfne++HfNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b="YKTgSB1/";
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55388606A31F;
	Mon, 28 Dec 2026 02:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55388606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=YKTgSB1/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=YKTgSB1/bGi/DuSMu1MTo8bPi70JMzrXaf7+5Z7+bL+c5wbeBvA4Baq6lbh3yEPf3yzVMo29EGERi
	 xvfVC779PQZl5sRLP/B7gpgbqWSx8iY0ahELFyvV+DSPfjOvKbdsVK5c/s8y0K9LN7zahXsC9b7uan
	 YXZx8eTTjyCuoJ1U=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b31ce95bbf-752d8;
	Mon, 28 Dec 2026 10:51:01 +0800 (CST)
X-RM-TRANSID:2ee76b31ce95bbf-752d8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b31ce91ac8-6b551;
	Mon, 28 Dec 2026 10:51:00 +0800 (CST)
X-RM-TRANSID:2ee76b31ce91ac8-6b551
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com,
	horms@verge.net.au,
	ja@ssi.bg,
	lvs-devel@vger.kernel.org
Subject: Re: [PATCH RFC net-next 5/5] ipvs: use inet_proto_csum_replace*() for CHECKSUM_PARTIAL updates
Date: Mon, 28 Dec 2026 10:50:53 +0800
Message-ID: <20261228025055.1313643-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-285865@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com> <20261222092050.523576-6-lvjunyu@cmss.chinamobile.com> <sashiko-outbox-285865@kernel.org>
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

Thanks for the review.  Both points are correct, and v2 of this patch
addresses them (sent as a reply to the v1 cover letter).

Missing port delta

tcp_partial_csum_update() and udp_partial_csum_update() now take
oldport and newport and, after the pseudo-header updates, call

	inet_proto_csum_replace2(&check, skb, oldport, newport, false);

On a seed this stays the no-op it has always been, since the range
computed from csum_start covers the port.  On a complete checksum the
port change is now applied.  The handlers pass cp->dport/cp->vport for
SNAT and cp->vport/cp->dport for DNAT, as the fast path does.

Checksum folded to 0x0000

udp_partial_csum_update() returns early when the checksum is zero and
skb_csum_is_seed() says it is not a seed, so a disabled checksum stays
at zero and receives neither the address nor the port delta.

Otherwise, after the last update, a zero result is replaced by
CSUM_MANGLED_0.  It has to be done after the last call: as you noted,
an update with equal old and new values folds an existing 0xffff back
to zero.

The chained-update case you mention in the review of patch 1 no longer
reaches this code with a stale zero: the helpers in v2 update a zero
complete checksum, so the port update is not skipped after an address
update that folded the field to zero.


