Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.84
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027460;
	b=u2no2UFMEGYex9zvK+b9WuSrMgDy9I482Bqe5pAqNYXpP76ciaeVpk4MtpGtyeMM2grE
	 Pkv+mVo8/0bwHIFWkqyBuKvm1mPvgSwKlDsa9Myph4597PULyvjN4aaZEzEG6bqCpekkC
	 c2PE8jjEvgKxel8hdbQYPSww6b6XlUMRkBGh5BY6YaKeK55FRRI97wdIAD56zteLgdAfB
	 kOkAUg439PsTUeIhUs9VDmxcOOaEtOjx+mPc0JQHGtMxfwhSPnOCgxX/0p6/ZH9ythUFC
	 zRQxxmo+OmDtgPa/zY+ZVI7DLyJKOQchtBBuB7LJunSA4R10gi9spQhMQNtsrqZvWOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027460;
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
	bh=S8cvSk1Wot2IbdAgjPsXrzgaSk3k7dubHVWgmf15FmA=;
	b=HwL68+G7uRGSMT+qmvKQJCOpfwRORTVYuEK+OCc4kY6HZ2jruoUq2iWeZcfHc12vs5m6
	 c0OtFiJK6/BJWxOESAz5OzjwF9d3COKbxR4G6G4N28ub9E+PqcqkIQf1igg3UVO3Eotbz
	 w2ku28GMkGeIHQ4gDEhLy3IJMUd+wVQUFS8wLAciUPLb1lN4nb+c+4VJ9WUEgsD8i4pT6
	 xsBwWZKsUayUbOaeF58TyauhTg+JFD5viRAMo6RECpRcvfvRkL9jkFRGud+4sg1C9qZe6
	 S7smki3rkjUJkgogEcKbrA3Z9d9xYBX6JD2wVZBQB60XYb+Int68vWwI+O35ugtRIzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=t62ye5aR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.84
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013084.outbound.protection.outlook.com [52.103.46.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E01D606A31F;
	Wed, 23 Dec 2026 12:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E01D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=t62ye5aR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qNK3k3oWb8xGIKIUo99Rqrtshl1Rt7s1Jfpp9Q6lxuI98m4cJvqCDE6z9WVm//jADoxwSlxS4aL7q40vZ8FWNdSLduC8NqRvoJiJBIjpBVhiRiEEBeTu2xbj3qlQuVUCvA8xDTJUQLet1J/kjW19aTslGkEHGGMhIM2HL3qkMvAk/yzjaGLNntrh0T2tBHfg2QlXWaOWwzhDZ+mLrcKaWFtyxPQWE2TKXhLYUadezs+e/BAKTFcHnHHYNAWVEYEETWJI+V9iInrgecxphVnJ4lCdaaIFRIsh/yD/eagmvswkoBmjZDRvE8PLBGvAA1bXY3ZHqKjq8lpP9nxuDcJS1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S8cvSk1Wot2IbdAgjPsXrzgaSk3k7dubHVWgmf15FmA=;
 b=Kf9N/qybgxl6ArhhqE+VUDfJsIRT2cm5Cf1H3lW4S7Eti8E+l7UodkwLycBdOuRbukNSJt3xdptCDtbNxg3/Wg64lZd1H4yKEm1+HBwctiW1Q0gd5c605D6F2j+QjuFo/67X++R509qsJR9qA3/0qorY95ttXl2+F7mPJWFVgc+zuIZ+F9oz0HLMMdlCW/6tazr0wXmUAbJZ384UstWKoRCRzdynz1YdMOSTgAlBZYbmQhcqt73i4Nc/VJlged1mumHFlm/r+F/ti7zIdY1HxfCVdgT/MIhdDplL1bb4tq6HOvLpp8JkiDUVoeWFYK3fLYHBjMtRaRXHLfjmXESMbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S8cvSk1Wot2IbdAgjPsXrzgaSk3k7dubHVWgmf15FmA=;
 b=t62ye5aRwdOUQAXI/zAZ+sLfsx1LqyHiMNLd6305doS1UlSXgNBtDDoww99RQMxBGEcCTTLrqdaXGjOy/HE2A4uFC48Hcl97G4zy4tVnd4QX56cu7CEkTvPq9jYVFKecaYdchgIaAR5T7PkO8Qpd8jl+4t37yuil1rjtwGRuCxSsmKW9af+YUUZD1ACu1erAlUTg9hlZSb6kg97Efut/kGzY4VQS5MyIUiz0h61y3Mv5Bx+8AqqNC79zqFs7DWnS7w30ODPOxsb7lSxD9bPS0a5Xl44gC/C5YIElyWPjpN4nIyEOgrvRKUIRP1F3BWmTkcAd6UI947Ygb7I/Vrw0Wg==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PA1P194MB2223.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 23 Dec 2026
 12:04:15 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:04:15 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Simon Horman <horms@verge.net.au>, Julian Anastasov <ja@ssi.bg>, Pablo
 Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil
 Sutter <phil@nwl.cc>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"lvs-devel@vger.kernel.org" <lvs-devel@vger.kernel.org>,
	"netfilter-devel@vger.kernel.org" <netfilter-devel@vger.kernel.org>,
	"coreteam@netfilter.org" <coreteam@netfilter.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, James Sawyer
	<james@jamessawyer.co.uk>
Subject: Re: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Thread-Topic: [PATCH nf] ipvs: use a keyed hash for the LBLC and LBLCR caches
Thread-Index: AQHdktW6w6yPcpN9S0CXhnf/ncu97A==
Date: Wed, 23 Dec 2026 12:04:14 +0000
Message-ID:
 <DU4P194MB2971AD0021E0E456ACF95532A727A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261223-ipvs-lblc-siphash-v1-1-148742b106ab@jamessawyer.co.uk>
 <179802487275.3287.11064556551615609623@kernel.org>
In-Reply-To: <179802487275.3287.11064556551615609623@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PA1P194MB2223:EE_
x-ms-publictraffictype: Email
client-request-id: c46f47e9-01f9-4f98-acb3-c7fbd78b22fb
request-id: ddfbcf4d-8c7a-4015-a034-08df60ecdd39
x-ms-office365-filtering-correlation-id: ddfbcf4d-8c7a-4015-a034-08df60ecdd39
x-ms-exchange-slblob-mailprops:
 ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4fAjuOrYteh3+Tv9Ib80a7VMM+sOR/+LyJ5BPdshRBtumgh9NG+T//6IOu5iUrztyhcK0Dl48Dcuw5bTdux+z4Ss8ctkQykDwpzDrcpZ9EOUbTPxJwreV4FMKJzHifwk9mc5K+PCf+5ACgyEREmVckTWpmOD0+nrAT2ZmthUia64PjV9vPc12r2v+DH4+mmQHdadlCuIRDHfYqQz4ugxL7mW5Ou9KtnydIJuLgMbhmDA1TWDfmX2jMBX0ez9/TqcV2BwREwh4zjsdNON3Iani/BKmUiPPOsg+H0eQmqvwYK+6ZLQbWs87amOKvG1omnukEYiIizj4lKoruTdWGi//tAKY0jnSMyouoC91QrdRWKyeUOs1iT70IW2yc7THxu6mQAgt/XP/4pm57IuBKkD47oAIHYDQFBMJWuyYG3lIrHi9ZsUKjQ9U8H4X93B8KxN6JL90E9YctqAXoVKVq1zByX7KGIOhl8Q6kXW+IEca7cygCWCXgLSmaHxoO+bR1h5R8u1A6zWJgGcFzsu5x7T0iE/lUr0FpvivplZ8VxW8oIugMZkp6VFWLtpkR+M5BZjMstpJByFbizS4LmBs0+N3qWObtLTSOUR0p6/MIxtTCoXfh3Cn9sZUfCKGkiq0ZisMAHfFfoYpRJapT8PLiEaSlDro7wOfcX9RaTVxBlylhnZ3PTz6up5HmIicQODM2UhOtKZaQHODyLI=
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|4140399003|24121999003|22091999003|55001999006|37011999003|24021099003|25031999004|25010399006|8060799015|38102599003|31061999003|8062599012|19110799012|440099028|3412199025|102099032|53005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?Z281a2pTdWxFUTh1SFJ0L2ROZFRVbFFGWnc5N0ZmTVJ5cThjUE5HUmdXeGd2?=
 =?utf-8?B?V0N5Wlg2cng2TTQ5M2FRMC8wZFFVdk1ZckRiNGhqM3RtaytYaEl2Z21SbGhy?=
 =?utf-8?B?bVNpd2N4bzlJc1QwcHhweVIrY1F5OUNvblhBdkl0VkFaRlBYL0ljYU52SFl0?=
 =?utf-8?B?aTBBQkRQOGVTQnU3NlQwejA2YzgrdmxUWGtVbnRWRHVkTlRYK1RHUGFsTEpp?=
 =?utf-8?B?QjFwcUxJL0NqLzBKR2lsVGFrQS9Rb0o0UnF0SHFnSGNpQWtKWjZIaWRTT25a?=
 =?utf-8?B?RGVjT2VlY3hJbWZIVFFWSlNHVkZGY3p3bTBYdGhKbzBqbDJpR2Fpdm5ibEV0?=
 =?utf-8?B?VE91bkNFTUU2ZkRIem1PU0hHWWZ6LzZYWFQ5cGdxUm1IcURpcWJLNWh0d1lW?=
 =?utf-8?B?SW1CUkRLVVFINllPczlKWjJRQ1MvUlBhTE1YQzlDQUJqc2dZVDhnZ3pkanp1?=
 =?utf-8?B?aDhSYTVsSlZCdjVpTjFpbEdtcFY0NXhQWWZDOWlTTkFxVXRHdFlRV0lUTm12?=
 =?utf-8?B?VWsxSWdLb3pVWWhpMkRIZW9wbjVDbTlKdWlsUkhFTW1DUmNvaS83djdOMjJ1?=
 =?utf-8?B?cGdMTVV5Tm9sdkVjc01Ba1c3UWZ5M05yTEUxcFpBOTk3emxBMURpTEVUOTJN?=
 =?utf-8?B?NWhHY2FMZUZkUjVFK2tDbjY1dnErZDNOY0lreW1CSTFhRzNucVZ5UittWUM3?=
 =?utf-8?B?S09jK05vYW1MYmRNU1cyTzVuNDdqOXJ4Wk9ETzJESXBad3ZmaXdvd2pKTmxt?=
 =?utf-8?B?WFhSTlFDUUE3UjJjNEFJNVNlTWphMGdyZGtOb1FzbHRLRjg0VlZoMWl2RG00?=
 =?utf-8?B?T1hsMCsrdXRaQzh1bXZFSmxtcStyVGtrTzF2SUdMQzNjaUgxUS9SV2Q0ZWVm?=
 =?utf-8?B?WDNwN3dlMnlrVEl2b29vUUM0aktkUnpESGkxTXlweXR5cjREcVBwVlRUTEFV?=
 =?utf-8?B?emo1OUx0akRlY1FncXQvL2VEalFJOTVEQVFCbHh5dkNPSGV1RW5ERVBBODRC?=
 =?utf-8?B?R1ZFdGMxVSs5VG1tQlJoYXAzYThiVmlBemhZTFZrRE1oQ0pUZ1hPY0RiSFBw?=
 =?utf-8?B?a1NSMW80ci9VY1YvNndONUllSXY0aEIzdzVKN3NneVBmMVVZTVdtVDhuaW0v?=
 =?utf-8?B?K3BpUXprYlFLbUpzTE96NmxsQnk3MXBXQXlsOFhUdFBLbVBpWlAvRVBBZUxp?=
 =?utf-8?B?dEZXRmxRQW5Qem40Vy8rdkFxd2FRWE82dlE3Y2JBdGovV0x3QlhJcnhUMWo2?=
 =?utf-8?B?TzBXbW9sTStlZW9lL2NpZU0xckovQnhISEtCb0d4NjlzdWlVWmFMeUVDMlZM?=
 =?utf-8?B?NFhEdlRPSHJHZDh2MjRVSzJYQU1sdFRDN2NDQk1Ha2tIS0FNVTFkY1ZqbWZJ?=
 =?utf-8?B?YlJPK1BxeTlwcUFXMHkwWmk2RkZGMGdVUzl3eENJd20wTlFENW1nTUUybHcv?=
 =?utf-8?B?bGY0c3J1WW1aN1dCeHZHZEZOVTlQcUM1ZCtZeVllb0FqK1JuNUFJMVJhVkFx?=
 =?utf-8?Q?dtaS3JLXBrV/UpnvGZp9Y8bftWo?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QS9xR0xvSUhTSGxzbnNSNmV3KzJadDFtWVhUMERNWGs5ZlphcG43Z0lGeSt4?=
 =?utf-8?B?L3NuQUFEcXJzaTl0bVlYWmFwN1FubHRWRUE2MFRYRHMyOEVUTUdlZUU3dFRl?=
 =?utf-8?B?TUo4OEgvMlpNaVREbHBxU2dRc25uaU5kenpUZ1VqbmMwK1RieUVESXlKNCtB?=
 =?utf-8?B?SHZlQzBHTjdjdE8ycm5VQkFkL3Z1QXZFb2ZzZG9lQXZjUmE2bjZOVWJIQmFH?=
 =?utf-8?B?RWJVekpyZzBuTHZUSGNRSWhWMkZSUnVnQUl3RCtRdHpJQ0ZoL1VlRW96ejBo?=
 =?utf-8?B?NmNRTHdRaUtLaEFGLytSMnl0d0xJWVMzK2hZQmViYVd1S05XSzNUUTVldkZw?=
 =?utf-8?B?cWxvOG9FNXJqbDE0WW40OGRIdlcxcWpzYnBuSXJWS0tFeTVzc0s4VVR4SU0z?=
 =?utf-8?B?ZE15Yzl1R2ZycDYyT0VJbmFZaUllUXRETVMzT0kzMWUyTjkyTU8xcGFPb294?=
 =?utf-8?B?QkNmNkR3bTNvSWFpdmtjQU1TRFlCYmhnM2xWT1IxNG83MWtZMHphKytTT2pm?=
 =?utf-8?B?NWRzODFWL1dPRWJsNHQybU00NG9jQTBiVVRwWUI5RVhpZDlmN3BBckFrTkRU?=
 =?utf-8?B?cGk3M1F5UXZrMHYrdGh2L0JWOTZWRjdnUkxZdHJzYVoxS1czb2R4SVdpeDN1?=
 =?utf-8?B?VEdOK1kyNFNtMjFsVE5qUFRUYkZLeHlidUpIK2p5M3oxdVpsV3VGYjBud3JM?=
 =?utf-8?B?aVB4ZGpTeFlCdEhWalVyNnIzT2plMUVhVjJIcTFxRjJxMkwySm5uZkhJQTF4?=
 =?utf-8?B?MTJyNVNkbDRZSmRIbndZa3ZaSW5xaG9JajhNYTdCNG5BdGkvMzNIaE1zbzhv?=
 =?utf-8?B?OUowZGk1WVo0QVAwTmQ4UTJUVWNMenhrcEx0ekMyWVduYTQwNk1kNlBYR3Iy?=
 =?utf-8?B?TDg0SlRYdGovQXl3VnY0KzBxZzNTZnVSUWhpN29UNG8yakJkYzZCTE94U0hM?=
 =?utf-8?B?d09FRng4VUthYjZNUkZLaDVVNm9QWmZWQ1NjUm82cDV4aWVRaWh5Z1I3bGRi?=
 =?utf-8?B?VmlHSUFmOTR1dEJTOTBiWEVlZGVrQ2p1dXphbnh3YkhXeTVYVEtEdVkvMW4v?=
 =?utf-8?B?MkNvM3R3UW4wR09yZldNYkhLdUdQQkVyeVhhZkR1R2hZT1hUekg1TkpjZW5i?=
 =?utf-8?B?VjE4MDh0dmhjeTBBUmd5WklHclptSVNjQ3NTekt2V3Z0bVE5RnUxMjhBTlBh?=
 =?utf-8?B?cDhKeVRCY2JoZnRBOGszL2RIaURMS0ZlektZc0ZQUm9Cd0VmTExCcGlFMlNS?=
 =?utf-8?B?UUhZRlBNbXAyYVZrdGxoQlQ5MWsrYWFxbi84MVpmcVlFSkFiVnJMUWY1eUVi?=
 =?utf-8?B?Ry9TeEVpWEFrdlJSMXBnb29JekQ4YVJoa3RjeEEzRDlHN3ZDVUcrSm1ac2ho?=
 =?utf-8?B?d01HdHpnaDlmL1ZsWklOVEFHK0piUnJMampoblo3YWlYUTdJL1BGUHBBYWNS?=
 =?utf-8?B?RDNRWHVDUnhwOTJIWWVhVjZNZUhieDNWNDh2TCtqVEpTWUwwT2twQlBMRkRE?=
 =?utf-8?B?ZDl2c284UEJDdjQ5SFlPNFFEUWJtaDQ4OEpCWEVtU1IxL2xkaDRHc25DeXQ2?=
 =?utf-8?B?Nmx5dVRhL1lhN1g1ZEM4cHhLOWJmdjVGODFJOUNLWTZqSG9tNFVReGpvYlV0?=
 =?utf-8?B?S1BhVENaWWtlWnBmNzhVcWZhM1U1MWpQT2NkaDhZSFpSWlBEZzlPeEQwT3Mw?=
 =?utf-8?B?MzFUN0diT0hDaHMxNC9TUUw3SDlpZWxQMVJEdlZ6Q1Vqd2U4UURKQXZIY1Yw?=
 =?utf-8?B?MU1SV0hxTzZPdXFUVlFMa2ZUcGZ6NjNKQ2R4TWhVMVRXTVNZSXpzZHhVTlJn?=
 =?utf-8?B?N0FTVE9oeWp3anRDQjdocmZBRWRXZ3d4RXBtQmxzc0dHY2haN2UxanppaG13?=
 =?utf-8?Q?+Em+n+qiJwwuK?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F8B225894CB6C42824903159636B6FF@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ddfbcf4d-8c7a-4015-a034-08df60ecdd39
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 12:04:14.9383
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P194MB2223

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTE6MjE6MTJBTSArMDAwMCwgbmV0ZGV2LWJvdCtzaW5m
b0BrZXJuZWwub3JnIHdyb3RlOg0KPiAgLSBIb3cgdGhlIGlzc3VlIHdhcyBkaXNjb3ZlcmVkDQoN
CkZvdW5kIGJ5IGNvZGUgaW5zcGVjdGlvbiwgd2l0aCBMTE0gYXNzaXN0YW5jZSwgZHVyaW5nIGFu
IGF1ZGl0IG9mDQprZXJuZWwgaGFzaCB0YWJsZXMgd2hvc2Uga2V5cyBhIHJlbW90ZSBwZWVyIGNv
bnRyb2xzIGFuZCB3aG9zZSBoYXNoDQppcyB1bmtleWVkLiBJdCB3YXMgbm90IGhpdCBpbiBwcm9k
dWN0aW9uLiBUaGUgbnVtYmVycyBpbiB0aGUgY29tbWl0DQptZXNzYWdlIGNvbWUgZnJvbSBhIGxh
YiBWTTogdGhlIHN0b2NrIFVidW50dSA3LjAga2VybmVsIGFuZCBhIHJlYnVpbHQNCm1vZHVsZSwg
d2l0aCB0aGUgY2FjaGUgZmlsbGVkIHRvIGl0cyBsaW1pdCBieSBjb2xsaWRpbmcgYW5kDQpub24t
Y29sbGlkaW5nIGRlc3RpbmF0aW9uIGFkZHJlc3Nlcy4NCg==
