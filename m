Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.238.174.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733135;
	b=z4IIIUbZUZRridtXMZpgFi5v3Vday1QxscMhI8uBT2YwHsa4hPOqCz6+NfSl6ggeekIB
	 hjkFuJZrxpnrW8oaCJ2NSxhGVbz5dj8xhY5l9I6+fPY+o9N4pMRK/ARrgOZpIggk3KVPk
	 AOa9a4FCdNMPTCTwSEw/LWPfzcEGe1pwzriB6nNe1UTht0E6vKmuhr8p8yD1WGm9Qjzt+
	 w9sYlpMWzl/Ugi2yrpqbi744CNfd1BfucdCPMtCUBJ1VOP8OaXTfT3hvcZW8Pg6iePe/C
	 +mmy+NZ6djO5L3KmVuOx+/qzyxsmzcx3oY1Ob7qcxDSDNDB5IfKFB77jbsADyzLJzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=jujyEY8RzdqKeSsDAkfN92fQGiAB5omMjgQF2++R31c=;
	b=JCFdwT4ar7Ss1kxfyoFdUq9/zC9vpDoK/PGTQZRcApebj0yHSh/8jWKECNC4lvZA2vQV
	 XEr26zogNPJT8t/IjjC8JmcVQhKBOULLIAEdAinhKl9HXnrQBwFYvYxFXzmlSJPslqpFX
	 C19fMyS5MrPN25cs6ZfKnKzR4OVvyrqk/0S8D4yIquuNMUUGFJZ2CfGtjiMA0/jP+TJEd
	 ckOC4GDXnZGQopW58jgFiPu2Ar/0KeeXmYJjpf6qBqUo32NmyrvHpfPtQrfQrzQkTlAwR
	 aRK961UOOQnoGD6EGKE56SukCClkhgceJMGr5+ubaoFE1LiMv1X4J7DHXMN81/g/csg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ssi.bg;
	spf=pass smtp.mailfrom=ssi.bg;
	dkim=pass header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=01muGEIO;
	arc=none smtp.remote-ip=193.238.174.39
Received: from mx.ssi.bg (mx.ssi.bg [193.238.174.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C77606A31D;
	Tue,  8 Dec 2026 12:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ssi.bg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ssi.bg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=ssi.bg header.i=@ssi.bg header.a=rsa-sha256 header.s=ssi header.b=01muGEIO
Received: from mx.ssi.bg (localhost [127.0.0.1])
	by mx.ssi.bg (Potsfix) with ESMTP id BE8912151F;
	Tue, 08 Dec 2026 14:32:05 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ssi.bg; h=cc:cc
	:content-type:content-type:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=ssi;
	 bh=jujyEY8RzdqKeSsDAkfN92fQGiAB5omMjgQF2++R31c=; b=01muGEIO9Wp0
	Xw9utLNJ2PB50z9qFJk3L2VXqjletem6PaZWi7iNOW4BwOoMMuiZOPm3v4H61neC
	Es72P4yq69Rd4Yks9QDYztHTo/8BW05tlGWGtSmoJhfjTGcvwIMUT+rAOfuhewaw
	jgYXv7OOCB1q13CuBqsz9I3Lh4mSQJZPvVuH7aRQpRXrQvbu/E/u3wTvYlbBb7uM
	+cutpQFaJArqRKBWCs4A8nmqElQ5NZ1XjLH6TRQT8oSNCvDNIOIt5mVd/UJus8GX
	o6K2Yo6pgnCa6m7ORax+/CSqH1b4YDzH43D374p0TSFlet9QbI2hsX4daIzVCt0G
	eeQzq6OAhmSeM7RpJas8i9axwa/px+w4FBXlxhEat1TK/ZYeocpiRbJWcsojFM1t
	ghafdptBUiCMh60aLTjwaw4ezahxaVoKQqzTeogmeyJ/51iV5y3rFRONLiYkLXWY
	yN/qPJyVOW0OkkiqsfAmloewM7GrMTwM5mezJrN5EHRM3oxfFdt1rFw4fE/oiKN/
	UgIgb7SruTZcsCHjdgtKHvFM7bEccvCPBTJD4eaxFn6+uuOoNDdObYskH4J8Q2O3
	TtKfxkf8AqjAdSopmmRhG7+lGHJHsLNuZPU++mSLsOAbS9gsqKXSidEvVvSEl1+v
	6vmzEQ1APUEun14RRfKSM1dKLmMNm28=
Received: from box.ssi.bg (box.ssi.bg [193.238.174.46])
	by mx.ssi.bg (Potsfix) with ESMTPS;
	Tue, 08 Dec 2026 14:32:05 +0200 (EET)
Received: from ja.ssi.bg (unknown [213.16.62.126])
	by box.ssi.bg (Potsfix) with ESMTPSA id 61AEE607B8;
	Tue,  8 Dec 2026 14:32:05 +0200 (EET)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by ja.ssi.bg (8.18.2/8.18.2) with ESMTP id 6B8CVwfr050169;
	Tue, 8 Dec 2026 14:31:58 +0200
Date: Tue, 8 Dec 2026 14:31:58 +0200 (EET)
From: Julian Anastasov <ja@ssi.bg>
To: zhuorao yang <alex000young@gmail.com>
cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
        netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination
 binding
In-Reply-To: <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
Message-ID: <2bc0a9cc-4662-3819-f94e-bd60f768d1ce@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com> <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg> <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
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


	Hello,

On Tue, 8 Dec 2026, zhuorao yang wrote:

> Hello Julian,
> 
> > Should we instead change the condition as suggested by Sashiko:
> >
> > if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED))
> >
> > because we try to re-bind only on sync message.
> > It is even valid to check just for IP_VS_CONN_F_HASHED.
> 
> I think the HASHED check should guard only the hash-key update, not the entire SYNC inheritance block.
> 
> ip_vs_try_bind_dest() is called from the synchronization path, but it can operate on an existing locally-created non-SYNC connection. That connection still needs ip_vs_conn_change_fwd_mask() when the forwarding method changes. If we make the outer condition SYNC|HASHED, the non-SYNC connection would also enter the synchronization-specific inheritance path and clear flags such as IP_VS_CONN_F_INACTIVE that are not part of this fix.

	IP_VS_CONN_F_INACTIVE is not cleared but preserved in cp->flags,
it is cleared from the mask to inherit.

	As this is a binding to dest, the statements are valid
for any existing connection.

	When connection is created without dest, it is set to MASQ
mode (0), by default.

	Now when the sync message is processed in ip_vs_proc_conn()
it can change only IP_VS_CONN_F_INACTIVE and
IP_VS_CONN_F_SEQ_MASK according to IP_VS_CONN_F_BACKUP_UPD_MASK
when connection is present. So, it does not change the forwarding
method in cp->flags because it always comes from dest.

	Now when ip_vs_try_bind_dest() is called, the forwarding method
should come from dest. Here we inherit from dest all bits except
IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE which are
preserved in cp->flags:

fwd_method + IP_VS_CONN_F_NOOUTPUT: replace/inherit from dest
IP_VS_CONN_F_ONE_PACKET: preserve in cp->flags
IP_VS_CONN_F_INACTIVE: preserve in cp->flags

	All these operations are valid also for HASHED conns.
	
> Checking HASHED after both existing branches gives the helper the locking requirement it needs without changing how flags are inherited. The patch therefore moves only the hashed-connection update outside the SYNC-only branch.

	In your patch, the non-sync conn does not replace the
forwarding method, it only ORs the flags value. If the old value
is 0 (MASQ) this is not a problem but what if it is
IP_VS_CONN_F_BYPASS (4) as Sashiko points out?

Regards

--
Julian Anastasov <ja@ssi.bg>

