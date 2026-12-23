Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798061502;
	b=nlt3NHJzONMIldgf/7KudQBl7pDyo9j3xB4HBUQSWNUUlhGRB//2pUeKUyemj3tY0IVc
	 KR9R2z0BMg+jSvZGQa8LOZ1vVVkaKIL/291WVJU21QJ5xiX3tuHYWtttH7NVrklvGPoEk
	 hJ2uII6JjQt5eZwphUWMJ3st6pX00AAARGFzWxVoOLnNpwN5RfUUvBh173RkDOy5TAuVx
	 7wYjtwmUr/AS2SAfHJyQf8pKNZiN6vd8McBZNxG+epb4zqOj56TAADS5Kn4oqFcCkTrhK
	 sLrcWoZf+GXxbzThEQGwuJgYZ/7esHnemkuTVeTreXTypXnrPuEkIt78yHHdYYNZSuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061502;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BA35PiffAsF8GTqQLewcT2Q+FDiN5NUCJbRI+y+i41k=;
	b=OswSF9oQlJc+TruCWEKNqMxSqY+fdYqPbYgpcsogTVsVXC3bwbBgxtgtdNMv74lLtdyt
	 qzdU+Q0ZwYvuRlc5Q/1OlEJzxvt9O5f32lYzFtCZ7wfF12kdFEf5oSWZgnAC3+uDy9622
	 8BS5SFkp+3zQG4/BQuKIsE5vepwOcpoAmmBMpr6SOKyltGoXTuyUgq5FSmddFmpXdyCtx
	 fMElq3fiDBLHkcEQcGJIStXCH0oDK+/OY7plA0SM8HnVSVh9NFYyBv9ApimznPTfG8Ca0
	 C0j/YvBhdw+C30CYXLSrqezmK44XDYhFE26KlDK6QS4DODSxRHT7XIKosC3otsfS7Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=md1Jqm4L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.28
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011028.outbound.protection.outlook.com [52.103.32.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D6E606A31A;
	Wed, 23 Dec 2026 21:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=md1Jqm4L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fJ8hE2lRGVco1ZOMLzqqaOOHVS42vnQcE3X2HBCDLL1sW28DUSZCDgAekiAJHLyMKmLO9C9lTulO+S+z8xd7ndftGZjWzGcuzGFLfFMdeZbSDr3aWaxxpmcyYwcXsrUb5kYYXCwkQ9WIQwUeh+463sRr1iO/UDkkOFXKwW010U/ueN4S1ogVZLmwtqZ8veOhTVOHg7HLWk9sz7klKiyRj1QMUav8Rta2LsGd68L9XH2odUf23jbNV29KAObTm6xvuo0MTE/e/W0Xzwve0vE2cpxlUOK8qYfToPFf+kaSsEE943woFB2myxaYWgqdNQYDWIM5BZQhetbXVMXxwEUjeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BA35PiffAsF8GTqQLewcT2Q+FDiN5NUCJbRI+y+i41k=;
 b=svAmf97bJGT86aSE/GTxxuEBfkP0vlIz6s4voOVI4cYiDPqiMxLpIJQ7OMRcqVsHqCX489nlst+/FQe0VLQaEksR8nvIaYycj1nWzH7PmPlA9YyymWHHy5xdKdRq6UtfwGuuM3oGY56l1MZw9qLSadJZiZH7vftScpX8QbXKJDGcjUqW1L9QWC2O3pjJX6qrTU0vOy/6V/V01lxysjEkSsGk9bR4biuit/5RvholD8RdAxGDD6e3/RYVTq1C+pN52Z+q6JrseHwf0ZKyS7AUygY5fnlWLlGIUN5bpVhdEGh2uS0f7l1fwyESD+nSjJajxt5riTBeqCAtJUE4vb+raA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BA35PiffAsF8GTqQLewcT2Q+FDiN5NUCJbRI+y+i41k=;
 b=md1Jqm4LkTZ9+ZAmeCZyoArUKNjob0roLDvJxtAsDyp2XX06gNLvDX7nmgQfdF6ahnLSZCK4lksPXu5//ql2bWuaDcgS9faGyZ4iSScaif2UL3mnQOG82k9hhoWXtLnI6mQ8GtDlnqIlMfJkNHlSdplo4HNyhGdD0fZkuzbt/MCgXmMjpl3ZQUTM9+DuTrE+bL/Bk1REEMtESwZWwJD4meDl5fDdfVoZ+6LfODgipvMWNaNhsFbqRm3HswgmeM9EBI19scLy31+53Kzyhr5KPzoE2MZ9zVuKATLMxUg190rYr0j4g+0bZ1roaTMgAH4235d1krAa1N77V7sBhJ6leQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AS8P194MB1621.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 21:31:39 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 21:31:39 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Julian Anastasov <ja@ssi.bg>
CC: James Sawyer <james@jamessawyer.co.uk>, Simon Horman <horms@verge.net.au>,
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>, "David S.Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"lvs-devel@vger.kernel.org" <lvs-devel@vger.kernel.org>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"coreteam@netfilter.org" <coreteam@netfilter.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>
Subject: Re: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Thread-Topic: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Thread-Index: AQHdkyT9w6yPcpN9S0CXhnf/ncu97A==
Date: Wed, 23 Dec 2026 21:31:39 +0000
Message-ID:
 <DU4P194MB29719FB6B433384DD1F483E6A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
 <e505a1cd-a1ce-f49c-ff3e-74b07740658a@ssi.bg>
In-Reply-To: <e505a1cd-a1ce-f49c-ff3e-74b07740658a@ssi.bg>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AS8P194MB1621:EE_
x-ms-publictraffictype: Email
client-request-id: 084bba15-887e-4248-a09b-3c6b32868417
request-id: 1ff54d38-25bb-46bd-e4de-08df613c2141
x-ms-office365-filtering-correlation-id: 1ff54d38-25bb-46bd-e4de-08df613c2141
x-ms-exchange-slblob-mailprops:
 gMiuAN0LASL4Z831lB8tpzpdpKMUIXWlip/dANGjjt4PBnde2mKnVpGoYd2aOf6TNFJHSjojpeehB77QHVuTXen5hkV6GLsL7bhWmfKYKYi1XrCO2dLSbSRNRGLelg/wjVp2MwgU+2Q8MtwCPWUgNKzL7dxdZbwkq7Z9KKl2TDLtJhJDo4WTBHyvzmL/5lE0lhiSn1dpbc9eiPJ/jwGHIw32FJxxpzs0FeWeTYjoS0fjXkBol6WF9sdzDKUaOAiCZbwXuuvYZHf0YUbhgfRK/+Wv7tSFTnfhtfCGboPVyiG9fBhXMMt58rHp5KsXbHoh3eBSRoz7L0MsSq2LtrSikW/L9xy1exNNtebqEFld4isq3ID+WIxW1o3FdXFTPhlbajV+es0c5r7E8i8ZV4GyOWLgvua8cpnGkfvRtU0BbO3M2ggIWIczAVm79zNOlzUaYRSHYKixEA1reDRgvKAJ1e9fxPF8p69hGoG0mQMxq2Kj/gnPv9JctX05wJfYhhsLpiWSIPk35w0YI4OPkNTppoGAww6Ma76ILdVi51lPtC5s4S168VC/J8En1piyGdMYjuQRFR/X2xcs+lttuVYz/R0gHWGRlPWT2B50FTJUb1kIONcOHTHc24OL8go5HF5uIegibCBybZz0i+9IESDKpGbrF/tws3SaLKnsrflaUpH7V+zbUMiZrqN/QNLrK6/s+0xsztZt3GNjtEd+H1wPYA==
x-microsoft-antispam:
 BCL:0;ARA:14566002|37011999003|24121999003|19110799012|25031999004|51005399006|22091999003|31061999003|38102599003|8062599012|8060799015|2604032031799003|55001999006|15080799012|4140399003|25010399006|24021099003|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?V3VNb1ZpbG1yN1lPb1lNK2NlMzBESDFzS0hnZmNPZndTV3oxcE1MK2NwcjBm?=
 =?utf-8?B?TDEzU0pWQ0NIazBJcUd5N2NIbWpFRitndkxBOXlDQXZrQTNSTHJvL1pZeFhB?=
 =?utf-8?B?eFdXdkpOQzhlMUZTYzVjbVVnTEVObU5zWFFOV0hJbmk0ZGdBQ3RocEZ3a2Q3?=
 =?utf-8?B?bDRyU1k0ZFB0ZzBHQXE3Y014c0J3L01wMjdjanB6T0YvMUZhZSsrN01XaU9K?=
 =?utf-8?B?SktQZ2hocXdkQ0gyeDRFL1loU2RmeVBmNFh4R0RjUmptb0JOaWdGM2wrd1VS?=
 =?utf-8?B?aXluVlhmVEEweHo4cTk1RzhIdEdTN2dDUldiZHV4ZEpKKzlubWJzM2pVb0xC?=
 =?utf-8?B?MlhrZ1ZDaVNjK0NNbTY0a1FDSjFkWW1lMzVsWFQwc2FHYkxzeGMybkRSSlZF?=
 =?utf-8?B?WDRudmRyaHhVZEhtTEd0YXo5dGVMNGg2VWNPRG1CY1RkY2lwQlFpNjdMV29x?=
 =?utf-8?B?L3RWcUxEUzlpK3I3bHFsV1dqWEFia2xjRDVtSTNDUHJPNlU2SjloSkpjVFpp?=
 =?utf-8?B?TC90TWFmejNneFZBWEVLa2JyelF1QndLekNmRXdUUmcwaXV3RmxwdWJseDUx?=
 =?utf-8?B?MTROMm5pdEFscHBjRFVjZVROWlRKakF1clBrMDc0Z3MyV2Q3UTFBRStKaHFx?=
 =?utf-8?B?UXJxTVNKeWszM1VFU2pKWVRlOE9yRjFUbkdKVko0TlQrZDFVNnBaYkRkV3pY?=
 =?utf-8?B?Skw4SDVYcXhJV0VFQ25mand1bElPa0thV3JNZk5kSkh1RUd3VVdTRjB0bUVk?=
 =?utf-8?B?MlBUZEtrNVA3eGc2YWlYNzhDMyttQnBCeHBOWWM0VTRVSjVuMmZ3czBmQWZX?=
 =?utf-8?B?ZnhwQkxJMEdEZkVxaDFRbjdCbU5iUVUzOEozWm9GQks0Y2I5TjZ3dERFTVJP?=
 =?utf-8?B?c0E2Y1JYZGNmMno1UkQvVkpoamZyemFGM3FSS2w4VHY3WmZJeUdiYnNlSWRU?=
 =?utf-8?B?YnJTQW5XZmE3bExDUVZ6OWV6RThoN2s0OVk1SjlJOEdsckk3M1pzTHhhMmxr?=
 =?utf-8?B?MEg4UzZ6RFNaMlkxYXc5RC9rVzRMT3luMFhQaWdPaUdySk5hREI3dzVFM2Rh?=
 =?utf-8?B?RytXUVRMY2p4RTJLTGpjMVpXS2NtT2swcXdId2tZcDZLRThpQU9KWWtNNzVT?=
 =?utf-8?B?Tm9hUms2eGVQOUkyV1VMUnkxSU5hSFBwZXhVRDlrRkNvS2E0bkNwamkrYzhj?=
 =?utf-8?B?QzRBNjRKbHhhQzhWRklHbVQ1MzdqRWxoZHBReS9rYVg3NzhwNnJlYnNaMndU?=
 =?utf-8?B?eDJ0dERVZm12MXA5R3dIcmw1eU42a0NscUk1YnhPWXh0SUhoNjZ4OThOQzgv?=
 =?utf-8?B?KzBUZkl5eUZzWktQZ1grdGU3UVA2TUtHTnNlbitwaG9wcjlPUmNuUFpESzZP?=
 =?utf-8?B?ODhyWUdTVTF5SFZzZnFKbVJ0cWptcnJNOVJnVjdXSzZwVzMwRHJNZUZxVWsr?=
 =?utf-8?B?WHY4MndmSHhvTGRHT0RwbjJMb1BweTJlMjhYNHRCQ0pPYmJGUzdaVU9USXNE?=
 =?utf-8?B?YlpnMloyWE14Rzl2cWNKeFZHVG5kUjZQc3dnaDc5ckxKbjFnekI0WkdNV2dq?=
 =?utf-8?Q?UvwwaKOA8IS/V5HrtJauW32+k=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YTBDVEFBcVlTMkkwQkxJUGRBUk5lMyt2SGZxbDRIZDlIbzZUWjYycElBWXFl?=
 =?utf-8?B?ZGZ2ZC9KUEJRN1JieXNYUU9rN3Z1QjFYb1p2MDhncERIVUlhd1h0bnJmK1Zx?=
 =?utf-8?B?dHBQaDgvS2t6N1JmTTg5SHRBYUZzOEp6eDNNOFh4d09HaDR1b0M0b25JV0VF?=
 =?utf-8?B?TnBkWkxxalFZemE5WlJCeEJ3MjdDYkgrWlJjY0JSZUtUZDZucEpYaHpjUDVI?=
 =?utf-8?B?aDNRNldGeE5rQTE3amN1Sm11NXdCcG5qYzZXNm9GU0lQV3dHaEVmVy9GTVJH?=
 =?utf-8?B?dGpFdU9lUllseU1MczlZdGtyL3Q5RStEd1c5bERuWXpyWlVLOURpb1ovTDdp?=
 =?utf-8?B?NlNTbDN1MEtndXpzL243ZzkxZWZyemZNK0VWVzg4Y3hlMnczQWJSTjBhK0ND?=
 =?utf-8?B?eUE5VWkvM0NWd1VCK1l3MGFrVjJrVnhld3JHUklOQ0lGZmFmQ0gwR25xU1lJ?=
 =?utf-8?B?STBsV1c2WXM4TEJvVktSVE1yakxidFkxd012cXFDMHExSlNiOENHaTdOdWNx?=
 =?utf-8?B?SklKMVpYZWJ4d09HVDk2NUR1WHpDQWxrcHc3Y1orQkZlUXlIQi9sNmdBdm1O?=
 =?utf-8?B?dkNva3N4ZitpalBDTnJxNEoxOFlnWFg5WnI0YWxZS2pqQnhEb2hLOXdoenJv?=
 =?utf-8?B?VVNyallsenQ1N1pQVEJiSEdLZncwK2Urd2xkdnB6Q1ZJeGU1MTg3QklOZk12?=
 =?utf-8?B?NlhhekdTQlhDUEJjRS9oN0pZMmhFdU5YWENlY0RlNUc5Wm15WjNTaW8zb0FE?=
 =?utf-8?B?eE1sQ2FFb3Y1U3gyNlQycGpXc0JNZ1d5RW1KM292V1FlTlZVaVoySTJDc1pr?=
 =?utf-8?B?OFB4dnFQVnhLYUtMY0Q5cEFzcnBOT29IOXE1MVpJTGhZLzFpd0R4ZW95THA5?=
 =?utf-8?B?ZUlWVUpqK2EwVDBockhTaTBCRkxrYjJZTjA4ZHphNDdXN1laTEEyZElOV3FK?=
 =?utf-8?B?b0JlWm5LMVg1bS90UFpaUUx2Z3JDQjJVTHFPYW93dUdrc3Iyd09BSjhKMnNt?=
 =?utf-8?B?SmVCQ2orT09jakhoWm4zekZEak9jYWY3MkN4SkZVQ2s3VzRmU2w3S2VIbHp5?=
 =?utf-8?B?S0NwU1pmQk9XZEtLSnAwaUQ1SmtleTQzR3ZJZGg2Nm9QejFQZ2NiVy9DWmx1?=
 =?utf-8?B?aXVSR0JVNE9HMWtzTzNGdlhCeVJQS0o3ckJqOVRzZDFnYlNpMGxhOWI1TjFR?=
 =?utf-8?B?TDdiYWp4N05nS0lOcVRTOEltdEpVcHJ5OGNZelkvSGVUb09aSUdudnVxYTFQ?=
 =?utf-8?B?UVhQWUlza3V5cjJOeVFSV01tQWtGUFdFNWN2LzJxZ3g3NkllSm9uSnUzMWg2?=
 =?utf-8?B?b3FZVm54aHAxUjNReEtzcWRFcUZncnorVG41R3poMUlHczdCNkJicmVPbXpT?=
 =?utf-8?B?Nk0wWjVzZkI3Q3dUMFE5WlF6eFpUd0M5L3R4NDBBSkNzc2p3OHlpd0doYW4z?=
 =?utf-8?B?MTB6Y29kdjN4Vmd3b1B3NzFEdE83d1ZjazYrUVNrR1FPYUFvVmNJNFl5dDdG?=
 =?utf-8?B?WmFVWFdrYm9ZQzRYeHdzQkdUTmhwTnFlOTRsdFFzSHBSR0ZIWVB4cEZHRTNW?=
 =?utf-8?B?MGozdVpVVWlqb05iWkoxR1B5eGluUVVYbExxeXh3YjloV2RCSURUaUdNcHJ6?=
 =?utf-8?B?SGcydGRFbDgrWklod3d2bkUrc0dDeWpoMGlsV1o4cWU3Sm9hRXNSTVpGRElN?=
 =?utf-8?B?cnNUeTdNRnNpMk5tRWZSaG9WWWxzbTJWMVpXbEs3UTcrbHluSWxuNWo4SVVS?=
 =?utf-8?B?V1E4RTV2aERFV1VyT2RNRVJYMnUwRGd3SG1Qb0llZG03ZXJFL1VLQ3U0bXFl?=
 =?utf-8?B?RkNtODcyMkxiNzRReFFZLzJkVmcrSUxsb0docVVZRXJHME9ObkF0TGx0UlYv?=
 =?utf-8?Q?mN7tv5SOVLWFa?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <24D0D4E638D9C24F84FCA4101F12E5F1@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ff54d38-25bb-46bd-e4de-08df613c2141
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 21:31:39.3128
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P194MB1621

T24gV2VkLCAyMyBEZWMgMjAyNiwgSnVsaWFuIEFuYXN0YXNvdiB3cm90ZToNCj4gCS4uLiBhbmQg
Y2FsbHMgaXBfdnNfbGJsY19oYXNoa2V5KCkgMyB0aW1lcy4gQ2FuIHdlIGNhbGwNCj4gaXBfdnNf
bGJsY19oYXNoa2V5KCkgb25jZSBhbmQgdG8gdXNlIHRoZSBidWNrZXQgaWQgYXMgYXJndW1lbnQg
dG8NCj4gaXBfdnNfbGJsY19nZXQoKSwgaXBfdnNfbGJsY19uZXcoKSBhbmQgaXBfdnNfbGJsY19o
YXNoKCkgPw0KPiBCZWNhdXNlIHNpcGhhc2ggY2FuIGNvc3QgdGVucyBvZiBjeWNsZXMuLi4gU2Ft
ZSBmb3IgTEJMQ1IuDQoNClllcy4gaXBfdnNfbGJsY19zY2hlZHVsZSgpIGlzIHRoZSBvbmx5IGNh
bGxlciBvZiBpcF92c19sYmxjX2dldCgpIGFuZA0KaXBfdnNfbGJsY19uZXcoKSwgYW5kIGlwX3Zz
X2xibGNfbmV3KCkgaXMgdGhlIG9ubHkgY2FsbGVyIG9mDQppcF92c19sYmxjX2hhc2goKSwgc28g
djIgY29tcHV0ZXMgdGhlIGJ1Y2tldCBvbmNlIGluIHRoZSBzY2hlZHVsZQ0KZnVuY3Rpb24gYW5k
IHBhc3NlcyBpdCBkb3duLiBMQkxDUiBoYXMgdGhlIHNhbWUgc3RydWN0dXJlIGFuZCBnZXRzIHRo
ZQ0Kc2FtZSBjaGFuZ2UuIHYyIGFsc28gdXNlcyBzaXBoYXNoXzR1MzIoKSBmb3IgSVB2NiwgYXMg
RXJpYyBzdWdnZXN0ZWQuDQoNCkknbGwgc2VuZCB2MiB0b21vcnJvdywgb25jZSB2MSBoYXMgYmVl
biBvdXQgZm9yIGEgZGF5Lg0KDQotLQ0KSmFtZXMgU2F3eWVyDQo=
