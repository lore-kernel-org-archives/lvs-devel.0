Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811098;
	b=ZsF156RdM1X3U6JogYlf70e5oCpFRFWeglW5zoS1y/OXKydUCthJWK9rj8RbMDaS3s3j
	 sbJqA8d/9mPjA4kWvT7VviXoW+wZQ7a797PXRQUiUb2ebdhQ6P+iLCzmEC2tsa/YoDiNB
	 9wqNRiHqQyWoUZmuhiftIS1w/ZNAJFwM4PL9YntQ+BgAobZJSFz/wZnKoMd5nENe+LtjH
	 wVEVj5qb7JusswR9dMTI4Gz86Ovd/haDIXdHmFCFKXtWldIH6Ltxqq8VTHngJcRLnPZ9V
	 Ma3Dasz6swg+A8SrPOemtmcaBVvo1+pXKhgug4zUl+KqBn1AWDsXplep+KiBP4f6BUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
	b=Lnx2oV/qIeicYKntw4ahFQHvDaf668Dz6MuqKM6Kurx8QSj3i7bF1Ehezy5heJDJgYUn
	 1eOA7mOGk/WVUYvbBG8u8I7pzZLzmoRuE5vLt9vY0wlZyNqJmd+bjq9BKGaTcP63MrycU
	 zCmU1WX7fEjzouoy2YYFcCa3Hx/lzhDH7j3Ck7vAV4B018wM1Voa+fi8E8jTZYr7jZU8b
	 IiNyjdwi8KPKBkuyf9tRaMphG+QX651+om6FkOBrOHPG0+AyOS/5ts8JQn889b/wPL8DX
	 t9rGg2J68ujp6EV1Ao2Obv8jUntcORCpr31HWGC/hEaiWcsHvv9R8U21CynfRDpmYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5066606A334
	for <lvs-devel@vger.kernel.org>; Wed,  9 Dec 2026 10:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5066606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so444774a12.2
        for <lvs-devel@vger.kernel.org>; Wed, 09 Dec 2026 02:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811097; x=1797415897; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=qMXJ1YK7iBfb5mQ4A5yObqZ3NQ/SuK98FGHBVsuQYsgbgVgUUvBanrrjqnf/0LZxgS
         RwpzfpRK/m+eLRNr4ctPaz/AxYB22FGNbGnQogiI29l36zEQj61mAQcS0SRLcLpn48iH
         3RvCRQtSRVm1klQZ2xkbPDq/z35tCUD3uSGZ+trH81WzCYrlmUPxTLgnDzZkG6r4KiLe
         /Y64dXhMMVOGM56J/tXgpVpXMeS0yyeiuZy1zc24XCWGmXPgwOHNUaUqzw16UeFlz81p
         4vu8hio17BPbXMm9vF4kwHiLPj5VOnVc1RcpcJf54YsoJXHfETO8z8tJyHcCbrMzWu7m
         7x7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811097; x=1797415897;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=ZfWl8E5Nk7Mb7SMfh/7EDJY1yyTeFJRCFy8I3hvWj8UsGcH45Xl8WFpKzDQN57uYrT
         Hi6M+oEBVSVvxxrToUdF+Vxz/Pnhte5Ni0acEPQr9v1PTr4dGPynmxujM0Yvoo2s7H++
         I/H4tNhR+qM5T+llyoRTurXmQT0IonFAj4tCgfVqoHuOK3DTDcvb+ALkq0apFQ6CHYa5
         RqTm+x78IRNqw8rF5MHCxO0THg/6zsmIBQOTtE8eIUeF816Ae4/wzr4SDT8K95ix2qsP
         BTz1hthP44p89yYlHJbURQ7NvpaK3ku9U/CZt3GK3uf9WA2RsXsiAMJPXe3gMxlz73jd
         xrHw==
X-Forwarded-Encrypted: i=1; AL+hErEk7QTs7uoVn2OQxfLsmROoAGhIKavI+DV7ryAVpOjOaE9L6wGvt60rEBdSy/qJybJuaaFUNfAwOyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdMlqGoTS+9M+c/XyjqsY7Z4bJ1vQNIQQkbOGLXrX3I5lMI4FX
	B8wR7MWcGNpllNQFeAWlnRN8Cci7y2tZNP7MRgpbGhhInq2lD1gZ1TLR
X-Gm-Gg: AZFdTZf4ZDK33XsC+QQYpmdtrNYuv47U3kz6M+aWVbQ2iIK2opoJZLwijtY0MrWonbO
	beJOM0kjG93ObSNxw7YNTACyVrtp1EFT1wLbKhXQZese6nAI6COt2vM04b2g4A57Wclbe6T7Urf
	+AgDxnlqEz+Fn3ZEOiK0puV2k6EgN09fgZIUbsBxO2RDBnyR26+l9ZSvwCZv+hoTEATpOySmpMI
	pDQTjC3DLTfDrOWf9RU1B0dqlgRQDKzTILYE00KG2lbiRC0XeZN1VKhfkSY8Zugn43zO5rB/+mO
	61KeWUB6A5LuNceOvjWUrV0IqEFYDqHqmwaCPsKAmRuDiX3ttqgcQ9eUzoev/ME91opTl2A18XA
	XfMC6lBcSPGeWr9wrVqCNQflQ6v/lpxT4ur/4nDZ6FvLajkyMaLdGO51c2KbVj4S2mI70++IE2O
	In35aI9Zmn04U2u2PuTb7dabf1q0sCS4xh/I6tGYwWtcEy9JP6jBjuTDi+52tmpS2OBR8uT/clS
	dd7/WlBEz1FKUTuDJRX4r8mBJRG0kykqOyhQiIPxSl/Xus3RE6b1eLmfzmpquhFh4I9rF+kuhC6
	3BS6T8qcWOLNNbw3pbILnzSN1uIMZszkMV7bs9ymGKG3bBUMRkXqIK0=
X-Received: by 2002:a17:902:e884:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f42c41c40emr24809775ad.28.1796811096664;
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm12965155ad.26.2026.12.09.02.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: [PATCH net v2] ipvs: inherit forwarding fields when binding hashed
 connections
Date: Wed, 09 Dec 2026 10:11:23 +0000
Message-ID: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

v2 now follows Julian's suggestion and treats hashed connections like synchro=
nized connections when inheriting forwarding fields from the destination.

From dd441a3be7713fa67a9d450b70b5890cca3aafb8 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Wed, 9 Dec 2026 18:02:54 +0800
Subject: [PATCH v2] ipvs: inherit forwarding fields when binding hashed
 connections

ip_vs_try_bind_dest() can late-bind an existing connection that is
already hashed but does not carry IP_VS_CONN_F_SYNC. The current
non-SYNC path only ORs the destination flags, so an old forwarding
method such as BYPASS is not replaced by the destination forwarding
method.

Treat hashed and synchronized connections alike when inheriting the
forwarding method and NOOUTPUT flag from the destination. Preserve
IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in the connection
flags and update hashed connections through
ip_vs_conn_change_fwd_mask().

Fixes: f20c73b0460d ("ipvs: use more keys for connection hashing")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v2:
- Treat HASHED connections like SYNC connections when inheriting the forwardi=
ng method from the destination.
- Preserve IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in cp->flags.
- This addresses Julian's note that a non-SYNC connection can already have a =
forwarding method such as BYPASS.
- Link to v1: https://lore.kernel.org/all/20261201110012.77694-1-alex000young=
@gmail.com/

 net/netfilter/ipvs/ip_vs_conn.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 83d8a9153a34..bdc5b4d2e755 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -1122,7 +1122,7 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_des=
t *dest)
 	if (flags & IP_VS_CONN_F_TEMPLATE)
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
 	/* Bind with the destination and its corresponding transmitter */
-	if (flags & IP_VS_CONN_F_SYNC) {
+	if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED)) {
 		/* Synced conns are hashed, so they can not get this flag */
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
=20
@@ -1134,17 +1134,16 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_d=
est *dest)
 		/* connections inherit forwarding method from dest */
 		flags &=3D ~(IP_VS_CONN_F_FWD_MASK | IP_VS_CONN_F_NOOUTPUT);
 		flags |=3D conn_flags;
-		/* Changing forwarding method for hashed conn can
-		 * happen only under locks
-		 */
-		if (cp->flags & IP_VS_CONN_F_HASHED)
-			ip_vs_conn_change_fwd_mask(cp, flags);
-		else
-			cp->flags =3D flags;
 	} else {
 		flags |=3D conn_flags;
-		cp->flags =3D flags;
 	}
+	/* Changing forwarding method for hashed conn can
+	 * happen only under locks.
+	 */
+	if (cp->flags & IP_VS_CONN_F_HASHED)
+		ip_vs_conn_change_fwd_mask(cp, flags);
+	else
+		cp->flags =3D flags;
 	cp->dest =3D dest;
=20
 	IP_VS_DBG_BUF(7, "Bind-dest %s c:%s:%d v:%s:%d "
--=20
2.56.0
