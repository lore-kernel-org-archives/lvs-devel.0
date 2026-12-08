Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718646;
	b=aK33Tr2AAmPqZIzQ+bdUuZdKqqyD1TIitGdWMRBx4VGiEMXRuI86xuMkLAYXs0rjVtna
	 cWhlQCltBpkr0PRDDq6TxqCnh3KXjsp+/iqmw5zucSE3eFPVXqfm2z1Rz5RbMeVQsh/1I
	 CYJ9FQ3WeyEZr0G2phd+baUu2FqGAjGBcUQVvOrd27SPHXWJE2kYuX/Gek9ntXjvk/P0N
	 xeS7tLY1Xf9dLbxuP49VEpv28I/kgvrPAWJIxu1mymL4/cYYpMqVReu/faCSDZUmCfYLE
	 gnSQY0BseoS9kAclnci0noiOS+i5WmkXnHgrR9DNKJ53nSzZysPbYkvZbGKYEwUtDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
	b=aMx9RFl9UJjuPpXTGGRrl9Q9S4cCWjYbSvyUZUzFl2urBPTh/EO/r55cbTnf6of0y+lP
	 fAwZkpB8J+yWwzuPgl80n7KD/hIY7e+U03CHfWYQYP3I6R/rdUOZ1rW/mPCgqms5jLAlW
	 k5GVRY5tnUTYLtjsh+Ck0KDAST5JD6pU+j+E60QT2BQz6JHTHguQX2oxazwJI0IvK9XnN
	 jTrgpTkpgMSWzBodb12MPkO04Ou5ww6eyT0viS72o4ziCraCSRKDIvia4o2YUMSgwEFd9
	 V9+eMZIaaMewVOit9Wrte2z1X/2i6wvdhzFzCS8Un+9fDckg7mfQE3iv4fI9evGnDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDACB606A338
	for <lvs-devel@vger.kernel.org>; Tue,  8 Dec 2026 08:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDACB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU5pByvN
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so29071015ad.1
        for <lvs-devel@vger.kernel.org>; Tue, 08 Dec 2026 00:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796718645; x=1797323445; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=BU5pByvNIzNjfE+6Dudg2YSaTGeW53zIkZ06q+IbftMdCVgPMlRR0E4QMDSrhw4LvY
         uoDjdTOzExarc7MNWllY2drDFXiDTYPLBHpIdZbGniVhUQQ56499dHoIdtT+R4O6e+7j
         oQKB7RK4MbqlOQ97GWfXw9MjEYL/mPJynhsdqfwgXcpzYWn9I+S/dmqXTTuNNPvxvH9H
         4UfLPNpUTueWNP9BjgbFu8WquxZXOM49Z9BtXXhEWE5wggKJAPylj5qKLWPgC1Gdnhpd
         3/cxk3IRHzpNHw8PxDuO/6dG6TiX7uHyb+CEMtBdktU5bfUc+jrRQIlvBEGKhkGKjwkH
         Ccww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718645; x=1797323445;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CiCa3P7P0Ym8eCYG9YybwmzWVSrduxAgMO3zIAnBMGM=;
        b=dg/S+dzIB+EJEG043wdP8jWAce0OhRvpvG+u3rgZctEJ5qcz6kss2itDWNLw7ECxFu
         ZC+IztTztUA5oel9+jogZeilAvbADRYlbCMQMSzE8EOHbNndMwHbj3r1eEZ/01kvztLw
         D1wzlrPv0w9XysKrJ7OCGbMNCEbFlLon/5ZqMzazLgTws7zITb7sKgZTRWvAKVafHOG0
         8gP3A2i2Wv2B3G4c2/yJPhEKadAiTTOucsrKgAMbaFa5LUzrxNE4mrwRNnRDgWyEAlZZ
         BLwrs/VXS5QMahgakdYEe8R9ikPHUwMgJB9ViTFty3t/9IKFaTmHA0WEsI70xyogy01p
         g7WQ==
X-Forwarded-Encrypted: i=1; AL+hErEvhEXjx6D2Yns1qAQB2Y/CR57AF6skEe7xbuj75t9DoS/Oep9pl8nnAi/CTGv9IEyGDaOLzasJrPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3Ze2do+V3MlUhbRgvBofHASrMlhVQSqOLqZrvN33E86xqLqMA
	8JdaN39DWEEggnBR0rOLY8CvznxXigmwvSENb6SeN3qsLIB60k0Hydpr
X-Gm-Gg: AZFdTZe+cWoIblGgM4CSPDCMJ65VSg6uLgbBNFtCxcCYrqQnBGNeHlkMUDwq5QuVb1u
	ux7PjQQhJqbX/uKoyGTEwt2wk9ab3ZkGnn2/KIHiY4gN7w+MPBEvfREKoE+3Nzlqbk4is4Eui2U
	UexG7ReYlMM0EWJBtsTAMTghInZ++pPb9d8BjhaOpY1XRB9fSAyX0tidBw/yX7bS8tYbKc7QZXC
	/jCCRDr05rvYjG38vpRtS8NwrCZNeXQDVQe770r6+4HidIk9ixsC2fOip24r/jLbbWl7zfViChk
	3RLPbt85iG49j5lN2omq03RwPHRkjrbqh0A2slODlwkjKyreNcdQ93jSkUokozilKvI07QTetY8
	KaStKaYAg+ldt9apwDGB8da5CFoZCCBux/OgvaQMjIcrsCFuD7MiMY3caCsbB8uDhSpaqntawOa
	SLyfSqTfQ/ogO9lBa1j9L+3EUiu7UwvYcaMRR1mxnIh91q86smSQGJR1431OaqBnD/gSDocJnHU
	Jf6G5rslp7obisFLec6Wco5S0g8C/+NepZzji76jN+WrOv4vEZdzGH3QHgOs4FAQ7qateXDWdqS
	f2493uvj9rYacFfMEmpjHDYvLR/pvC16dwiq+x6YcR9S9x+uUmSov0c=
X-Received: by 2002:a17:903:22ce:b0:2f1:6fcf:fafe with SMTP id d9443c01a7336-2f1ba2588e0mr116151365ad.61.1796718644710;
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e7a0sm63462145ad.6.2026.12.08.00.30.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:30:44 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject:
 Re: [PATCH net] ipvs: adjust non-SYNC hashing after late destination binding
Date: Tue, 08 Dec 2026 08:28:40 +0000
Message-ID: <f9d2087e95994e3fb7bfbf4bac31ed90@kernelpatch.local>
In-Reply-To: <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
References: <20261201110012.77694-1-alex000young@gmail.com>
 <baf2312f-21c2-1eff-f940-fd37a3969081@ssi.bg>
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

Hello Julian,

> Should we instead change the condition as suggested by Sashiko:
>
> if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED))
>
> because we try to re-bind only on sync message.
> It is even valid to check just for IP_VS_CONN_F_HASHED.

I think the HASHED check should guard only the hash-key update, not the entir=
e SYNC inheritance block.

ip_vs_try_bind_dest() is called from the synchronization path, but it can ope=
rate on an existing locally-created non-SYNC connection. That connection stil=
l needs ip_vs_conn_change_fwd_mask() when the forwarding method changes. If w=
e make the outer condition SYNC|HASHED, the non-SYNC connection would also en=
ter the synchronization-specific inheritance path and clear flags such as IP_=
VS_CONN_F_INACTIVE that are not part of this fix.

Checking HASHED after both existing branches gives the helper the locking req=
uirement it needs without changing how flags are inherited. The patch therefo=
re moves only the hashed-connection update outside the SYNC-only branch.

Thanks,
zhuorao
