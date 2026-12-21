Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861806;
	b=pJAYLOWSr3PMUosV2IwqYMHsx4DYPcO0CZPWtfi1yjLV4blhKgmgJMDwXSo5477YGHnj
	 j2rBTyXP4dhBicVJxleO7zBQt4RymbT1V59GgfLyFQUs6pCMD92XCNsnmnNOdGPxEZ3IR
	 DefhrYL6HrIPSYENIVl+AR5w4k/Lq+3Xe0v/vAWTJQWr8mbKT6WDtVWHbDMmpICnMZtFj
	 u+HoU3dnQokwnp1cni160+09a/x4ER6WjUKIbCG26QmDDQxs2ixEi6wXzF253AhY+hjNr
	 V/XNpbwvBeGbFeWh1pB6HRt3CDZH6I27iiUFjoilxSH3bdAauQGNDmYm8+A3Dou4E5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=/n0FFxVIJ958RHDQcQY0p1G+pxdO/Lzfdxn85bjFLSQ=;
	b=iXnJ+hoMrI4PERjiok3b/K5TmW2u3SLrij2gv5wcJL1GJwb6tpJywBnZCwar2SOSC+zW
	 v4wp8jT1WtfyWbHV9/EiimLhJoTIQzpXU5ysuBsz9wUYOEWuE7LJQs9dyQhWdOGBkPAnI
	 0t6TA15fzvr3cnna/6+FD4DmmSQtH0rZlat7cunNNxrvjQ4wCOGNyIhT4sr2XJKxt+QiC
	 Nk4ogW20VogS5sKsdHljeXrLEw9RBfYLLYst+lWMVF+doaLrCP6r58KrHfI5DGLJ5KXOA
	 1rR92hNUHkj5Mt/wHqNbAY31PLnnadjGdxL4ievTilUSLTARapvm3674nccBwUHaBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=nuY09Yq4;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB8F606A31A;
	Mon, 21 Dec 2026 14:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=nuY09Yq4
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id 43C6720639;
	Mon, 21 Dec 2026 16:03:17 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=/n0FFxVIJ958RHDQcQY0p1G+pxdO/Lzfdxn85bjFLSQ=; b=nuY09Yq4zqeF
	VGNWUYPrrlDdaJo5JZqXdnLBAfUW46CTTuPLtxmfhFRvbj7CA/M7qVxySD7c+v8l
	E+k+mBj4BeceI9zgAzYpQExLdZEX4Ka6E6kKCNGT9oCizzg8acrv+Sb/QWXmo5DU
	Q+8C8CwaxGyhDunID2hCqQFLsHjf4X7l1S5xKwcBV5b2/3YVTuCxxdDqyio03WmK
	BO42dHdQvOBLtocbJIvEiOyq7tYNvdSW8XrBYYlztxJWKSTZFg3l+TVyKmq2jYQ5
	yM1EmcTOej6m/94DbJDo7smvSYwxIZjKqCK27OPUsdUhnSIiyD70zMGdc9uake/r
	pOPDEOpMq5TtMbK8idknR6QwHATSji27+L/DMKSMHSPMAjnMehgqid2CMvIRfc2F
	60C629c3sr+HPqEk16ftuwG3cESPyALXIB6sYR1g7fA7turAvLK/KKfw9uzNNQiH
	28cZVD5S/290KHlCgLi5FriX8/XUh7XSng+XlzitWQnuvlVRe6JBt1zBjaeiuKU3
	ppWzeYiTudD0naRQIqPjJ5JZsJKlQWhzqnJjxfU/MkWphuuv8FR9cIsiiL/fqGwj
	gx0z8McqqJq+K2aoRG12y9IxESAPSo7JaN/uDtDWm9O7XN2hhAp7rQIIqGM1hliq
	Lrjz0gzENfOs3yZobGYiubR3Hwa0gfk=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Mon, 21 Dec 2026 16:03:17 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id C76C7601D8;
	Mon, 21 Dec 2026 16:03:16 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6BLE34Cv013134;
	Mon, 21 Dec 2026 16:03:05 +0200
Date: Mon, 21 Dec 2026 16:03:04 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: No Thanks <lord.xidious@gmail.com>
cc: zrgu@stu.xjtu.edu.cn, horms@kernel.org, pablo@netfilter.org, fw@strlen.de,
        lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org,
        netdev@vger.kernel.org, regressions@lists.linux.dev,
        xingfeng@stu.xjtu.edu.cn, p-zhang@xjtu.edu.cn
Subject: Re: [BUG] ipvs: replies of a connection leave with the address of
 another virtual service after a conn_tab resize
In-Reply-To: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
Message-ID: <75188c7c-2073-52e2-2a2e-047a76270bd9@ssi.bg>
References: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII


	Hi David,

On Sun, 20 Dec 2026, No Thanks wrote:

> Hi Julian,
> 
> You said the NAT-collision patch in your reply was not tested yet, so
> I tested it.
> 
> Setup: v7.4-rc7 with your "[PATCH RFC nf v2] ipvs: fix connection
> reuse with the resizable hash tables" applied first, then this patch
> on top. Two network namespaces for client and real server, two NAT
> virtual services (VIP1, VIP2) sharing one real server, rr scheduler,
> ipvsadm/iptables NAT as in the bug report. I wrote a reproducer
> following the scenario in your and Daniel's messages: a client opens
> a connection to VIP1 from a given source port, the real server
> closes, the client reconnects from the same source port to VIP2,
> repeated continuously under load for 30 seconds, while watching with
> tcpdump for a SYN-ACK whose source address does not match the VIP the
> client actually connected to. I ran three variants of this: one that
> forces conn_tab to resize on every check (conn_lfactor=0), one that
> only lets it grow, and one that holds the table at a fixed size, to
> see whether the bug needs a resize in either direction or happens
> regardless.
> 
> Unpatched (v7.4-rc7, no ipvs fix): misrouted SYN-ACKs in all three
> variants, 771 to 1223 wrong out of roughly 6000 to 7000 pairs per
> 30-second run, resize counts (checked independently with a kprobe on
> conn_resize_work_handler) ranging from 21 to 169 depending on the
> variant.
> 
> With v2 and this patch applied: zero misrouted SYN-ACKs in all three
> variants, with resize counts in the same range as the unpatched runs
> (21 to 169), so the fix is not just happening to avoid resizes.
> 
> To make sure the NAT-collision patch itself was doing the work, and
> not just its v2 prerequisite, I reverted this patch alone, rebuilt
> with v2 still applied, and reran the same three variants: the
> misrouting came back in all three (923, 359 and 1016 wrong
> respectively), confirming this patch is what is needed, not only v2.
> 
> It builds with W=1 and no warnings, and checkpatch.pl --strict reports
> no errors or warnings.
> 
> The test setup and analysis were prepared with the help of Claude, an
> AI coding assistant. I read the patch, built it, and ran every test
> myself.
> 
> Tested-by: David Fisk <lord.xidious@gmail.com>

	Thank you for the testing! I'll push it forward soon...

Regards

--
Julian Anastasov <ja@ssi.bg>

