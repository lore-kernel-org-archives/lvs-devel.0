Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796333799;
	b=LCiTZXeRXNY1M13j/aFkiJsbmaeeQUEHTbl3a+usi7lbVJFyUiDiLslEDJEjvLW6bQ7G
	 GcAafEaahQrF7FJBBKJxhl8lCsdcOBifl7oU4sefCrYMitjzFTrA8l5cXw5z9FGS8iade
	 FfF7NYOdSUoCzL64dLhJsQjlCWFzXbcv6znzAuIN+swT2ekBdRUYfBBHkosLic3+ME/nJ
	 3ZSKriiYIaV7el+JM8Em5jiikn3taOQj0Obf6nce2P//P0KphMlw9pWVbSafucqz6WaFm
	 bzo3HWYavTQ9gORw1aZCOw92gABRmY7vJ4qqIhDguxTUeQgzRDIfXsxASn82sB4qkFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333799;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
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
	bh=2vLqZlij4FUd6D7Qhc2gDDwlpmrZQJjEZQzF1Rg4pc0=;
	b=xCFDL/rbi/4YFTrsx+q3UL895thOcnd+DO3Hc5adJKE1rKtDddHK900P7nIGEQHUnD93
	 2eVFOU8AjNnKp6yWoDObz6SW2Yu19YH2lrIGKeZK4cxR7u/QHQwRznJEx1jA5x8qjBrTQ
	 s70dNQ+JXdpKlWH0thRb9xUDYagOFXGtrKJX+0fQdbiBHHWD6WEAxFtZVHLYcUnx/ffwB
	 st2gD+5rBQzfeNxpOWg48TJn+hzWlSzGSXEcpqW5fpBUJrR86ah3RzrradjNXnmw9FWUl
	 cfnfoqQV6ODbONjqS2CimKmRTQyMzpDoxfpswwVyo0CcA4SPp6ev3OI1hfWlMz3ciZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sOReFCHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.8
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012008.outbound.protection.outlook.com [52.103.32.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A78E606A32C;
	Thu,  3 Dec 2026 21:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A78E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=sOReFCHw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BH2Th7iGw+7iVZTI1drQ/B52saziA8kZKZne5hCFFSD28RTM4FtEPci84FnEn0DLlPBlhAl4BDjL7OksE6ABg3z2vyF5iY0qxRdBoqbbv6+KptpFuQNbUoMArTwZNYis+yIs9qGHjcf2KyZMDhN3iWQ28gH1EY/V5IzqEwXbLD8slzi5CKbkwJxeIJBOnGehY9J/TysQIC3Vy10KGyIHsjzMvj4AJOHNOHqvTRn6OG0j3RnmqQd+WlqKwgd0MrKrfSArzkQ8Z/5PWjL2TKWekoSbessqb3ikXNll4WzVr4QM5Bjnyt1GeKhppeJH66EpF+3sEtP/Ol7D1ImOLE9f9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vLqZlij4FUd6D7Qhc2gDDwlpmrZQJjEZQzF1Rg4pc0=;
 b=e8vI6Gtglc5E28WdhDeA+CLdxDLOHLurf1uNebaEQqwA1E5kLbKEcGuxab8iw1fEU6pri5A8Q7qSX+A6SEQBJ5e5Nhn+Ykv7MC+8K1+iBTfcJmz+SULNQjob68QEzW4Uq+k+4UMZVkMAqVIV8tZfCDU+I1BfYisHTTwRihpr5fcAcununW1FRFgiEqb11wcrTH7zfw0nkoXMhkgRmG5hqmfd7aQl4My/DbyV1F6PFDrEmVNwydYDfhVzzTdCA0JwvCGwVVGz3Py1omYYkdGEAwAhPacePZsIa8OO5mtrL7P2toL7tzlQsLqxx/UfplrKFf5czTHjL+QlQyWLI84U+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2vLqZlij4FUd6D7Qhc2gDDwlpmrZQJjEZQzF1Rg4pc0=;
 b=sOReFCHwr+VbxT3Y3kQAa7lhZ74M29eBOKn02jeWI5p6gLCqob+isWd50OG0tBbuWuc0a1OhiCNJjDqJDljMyXqWT5sd1vY+nmNe/IN7O8hLCifl9tnscuwwKWO0iluqyRp0e585bfA42srTxkK4egziBm6G/k8d02WskLiCRYlaPh3uRvQI9TnPYYrqFUnjJeZefdwUx/ZIFe2dkq9iEd4R0PW0bu++RTIqC69Ea9PJddeoEGbOcx1BxeHqpPSoW7tkaY3DPDNBIoWaG9Do6/xHhdFyT/EWlwW6t4BQqtQCxsVoxB+DtPuxN1sBeWarNMocfKgfXV/dXowGxAGnjw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM8P194MB1521.EURP194.PROD.OUTLOOK.COM (2603:10a6:20b:3d8::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:36:36 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:36:36 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Julian Anastasov <ja@ssi.bg>
CC: "horms@verge.net.au" <horms@verge.net.au>, "lvs-devel@vger.kernel.org"
	<lvs-devel@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
Subject: Re: IPVS: forwarded service traffic honours a forged (unlocked) ICMP
 path MTU
Thread-Topic: IPVS: forwarded service traffic honours a forged (unlocked) ICMP
 path MTU
Thread-Index: AQHdgzFdGn2Mwd+tw0WL1XRIWaZ2ErdLzQ4AgAAJTIA=
Date: Thu, 3 Dec 2026 21:36:36 +0000
Message-ID: <179633379578.44577.12267838159508866647@jamessawyer.co.uk>
References:
 <DU4P194MB2971564ED6D50F3D437B05B2A74B2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <ef76e7e5-9040-bd0e-3d26-58dde98f6232@ssi.bg>
In-Reply-To: <ef76e7e5-9040-bd0e-3d26-58dde98f6232@ssi.bg>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM8P194MB1521:EE_
x-ms-office365-filtering-correlation-id: 68456f86-482f-467c-b559-08df51858238
x-ms-exchange-slblob-mailprops:
 02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/LaCaULQqxmzKNbTpqkWhqL9MqElc8DXngQlQkf8reAEj4Ng+f/ZD8ooHIDu+7JWs0hdm1NOJrKy6ImL25+joEuwFjjBOFIXYwuxBS+Vwx5oQLLkyu0/yMLl8NRpkLSOpAntKo6o3sn6SSBVIwb4ED4u1CD10cORNTntTXRA3Q/unFlArYCMUXcxApBJEtGvK7yUtAQilfocDwwr7DHBhiessnF5bkc9TDb1Mc52N/e/1OFfBhI/WIm6h5qWshWwduBwSobIoa4cxjO1mDE2gIJTtIAB7nAkdE6xlnN+hvva19GLNIwjGfsm6Vv3XGvwp5ZmHF62oLlWn5x2zc8x80G3ZCOAlAh3B+d5DTaMLzB43w1LxGnQYmAWY092RnKlr+PEDDLwZ1fHjof+shrIWroughcRxvAHoEgUk8mr88AeckmSVMhOoEmoPGKc8lVQdDpdtKO6nKmvx2tIwfdT2lCaBHgCluiRUZ0gh59ZrcDLjWCxM2szMuoEldJ4b2+LZ73Z7LIO1Q289i6DNAjn9D2WSwaQGc1AGsai/ktMpLSG4OA0aGHvr5HENoKitwP2MPelxrS0YNIPHvFXc+odI/crzZ2/suu9DL4RlMoQnS1mniBWMwGvTyBpD1DXhd9gsrvPMqrklTy4Wm6ucopymFllYZEetN56/aKXCtsMaSXZBSgOX0NUQSrPvaQX5SV9qq0rl+L6M2Eks1WxdfpvpcdrZ5IKTMiu9
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|51005399006|25031999004|55001999006|24021099003|15080799012|37011999003|22091999003|24121999003|25010399006|8060799015|8062599012|31061999003|19110799012|38102599003|3412199025|440099028|102099032|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?MVl3cWtlNjA5allYekUrbDc2T2dtR2VyWkRHMmtzU1N3TGZGKzNYOWFiWGlR?=
 =?utf-8?B?cmx2YWlQL2tzMEY4cDRRV2ZQL2dtUlhSQmx2MFBiZ1VKZFVRa2VZdCtpa3hh?=
 =?utf-8?B?dHBqWUJJMXBKKzAvOUFvdTZZMlNWVmpqTDdUUm1CL09VbndkK280Ynd2bWwz?=
 =?utf-8?B?aGdXK2FUYUtTMmZKK3RITmVhN1FHTEhIcUU4K2k5VVZwY0NzWDFiY25ZcEt2?=
 =?utf-8?B?OUpFRG0yVGdjYmVubnVQUklQdGpnV1J5M3JxQmRMenNRUjFiT1BxdW9DSm9i?=
 =?utf-8?B?dlNSdE14eWtBUnE4emNiZ04xUStBZlF5UFBkQ0QzdHlaTFVpZFNlMUdtZ3p2?=
 =?utf-8?B?YmZwV08yQ3pZU2NIdEhYa0czbzdhR1FiMjlLc0FXbTVjZHQ4eE1DY1hZZHFC?=
 =?utf-8?B?akxyM0pHeVFYZTB6b2dlVllTVURNSnJycGhtZktxVXVtRjRDSUpPalhVT3BT?=
 =?utf-8?B?dnUwSmc3RStpL3J6Vk4wbmIwZXFiazJEM3lqV1NFWnJIQzA1WGVCbDUyWENY?=
 =?utf-8?B?NnNKcURlU2VUR0lXMlpKd3RPL3RYL1dCc1FuQVp4OFNLQ0RKdGpmV2ZHTWVr?=
 =?utf-8?B?MkV0bnhIVDlEKzN3U0o1SnVGYkptcklZVnBHNU1ndzdoc0NlR0szQXRFV3kx?=
 =?utf-8?B?RmNLZERTWk1YZStISU1TaHNUYmZDMjk2eTlWbDJzSzlwd1pGUGZpeUNpaXNR?=
 =?utf-8?B?UWNhczBrWlNSMmdVRmlWd2ZvQkNneWFmelZkUTFRNGxhUVVaUzdyejR4WFF3?=
 =?utf-8?B?Ry9TMDNXYWFsaE1NV3hiTEtKcWY3cTVXOXR1eU41VEYxa2VsSE5wTmdOQzNw?=
 =?utf-8?B?cGpxMVI2SVp6MGtDbEVXSTN4WEhJQllrMTlBZE42RHhZanNWUTdVUUhKTVBa?=
 =?utf-8?B?WXNPTGJLbDRrZk81ZEtEWXRnUWEzMDM1UHVpRVhIWGE3UnRST2NRSUhGREN6?=
 =?utf-8?B?aG82VUM0SjM1REJIRVZSc1YzLzl4amovYlZpMXZFTXdBZ2pCZFQvOTFqRDF5?=
 =?utf-8?B?ZTB1T1JOdC8rSW9TOVErbkF0OTI0R2RXWmhKcjlTamFoeXo4cUxLcU1QOXdq?=
 =?utf-8?B?NXNvTHlEM1hHWlNnTnNCNGwwOGZMZVhyN05aYWFJbGp2ZlBMUnM4R01qL3FF?=
 =?utf-8?B?YXBXWTRQWFc1TU1xMitUYnV0U0lGZThoSW9MNVJoT0Q1SUtGR3R5RnAwMkZR?=
 =?utf-8?B?bjFKMXFjdklLd0hNUDd4TnJXTjZkcS81UWg5Um5ZMEVlRlpSYmZ3ekdPamkr?=
 =?utf-8?B?ZkYxdEU0WDREc0NPeTZXNHBRQWVFbWs0MnFwU2QvZGJsWEgrUkNEZmMwRUdG?=
 =?utf-8?B?YURrVjduaU1uUmtlR1pHQjdXa2lxb1NmVFZzRjQvQUdjdXJzKzRXOXRPRStX?=
 =?utf-8?B?Rlo2WXpwTkRpLzJ5bStENVBJK1hrSEpsQytLd052bEIrUG5qdXJwUmlaTFJq?=
 =?utf-8?B?NmZwRExueWMrZmlVZjNXQTFwOVlEdUh2ZkNFVURSVlBCUzMxWVgrS09ZUm0w?=
 =?utf-8?B?SEZrbmlHanlpaXoybmgyeHNPWXRTYTRNQmpzR0ZsZUtaRkpqNDhOMTlMTS9C?=
 =?utf-8?Q?djA0R2+Kg5/HpMHyZmZTDcpnrukEMVWnTB/UVlmHan5XeP?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VnY0eG9tQm04ejRQaUs0MUc2MHcwQTRLTFAyUW02eWR2QkZlRWhDbW5XeHJp?=
 =?utf-8?B?YjlzendUYnZaZDd4dnhXaHd4a2gwWUtKOVBRN2VDeWl6ZVdKaXc2bDlmR0Fp?=
 =?utf-8?B?Z1Q0a0Z3S0l5dVhNd0FYMEtqaUtjbDNFT05QbXVjcnpLVnV4ck5ZdE1sZ1Bu?=
 =?utf-8?B?YzlkRGNhZmJnb2VqdEorRHRoNytCUzhZVjhrQlpmczM1UEo4UlNxRFljbUFE?=
 =?utf-8?B?VGxxem9Lb3JERlhLd1BDb0czZFpqUTAxRVJGSFpkcXpCd0dmQkt4SFlZZjlX?=
 =?utf-8?B?dHJQemtkcVhUMEpZWU84dnY5cm5JV3U3ZXBiZGxDUXZPS2k3U3lQZnl4L3Vq?=
 =?utf-8?B?QzhKWENaZ2J4dVhNOTBvK0J0elJzN3kwbkp2bzYrYlpKUzFsOFdSdlcvMGJB?=
 =?utf-8?B?dkFua2JEVFliZkt6TXBmWituUW5zM0VodHduMTlaalQxWC9kUUR4cU56Vmdh?=
 =?utf-8?B?TUFrQVlhdUZ4czZKOVJld2NHSFpKdjBEOFY1SEE0RFRaNzhGRG95TTZ2UjFQ?=
 =?utf-8?B?azBDODlEWGw5Z0xjUnhXaVVCdjlHdHhYNC8wcys5a3VaSXQ4c0o2d0FtMHlj?=
 =?utf-8?B?aUVWckVBeEFtQUdDUnBlLzVNVlJsZGJuZUdqeTdYbGpRcGdLTzdRUTRraHNO?=
 =?utf-8?B?a3dUWG9TV3gzM2s1SWN5Sld5V0xIUGtvY0FuNlBMRVJiL0w3MnVsR2pxS0FZ?=
 =?utf-8?B?dUhlVm9QeSt4Uko2c0tGMGJ1a1ArK3VjLzEvblFsMmxCZ1MrbU1zd20vc1lp?=
 =?utf-8?B?ajVGdkUydFo5V2QybDNiVzJ2dGxlQWJyVVFJWWNIcDZDazB0OTBpdWlTQWRT?=
 =?utf-8?B?cHFmc0hnRjQ5N25iTUI3MWFUZkh2TVhIdWRtMDFCNTJlbWRzQzlKWDZBS3dB?=
 =?utf-8?B?K0ZkYkUrU2dqT3FZZFljQ1VjMllZdFhxNGRISUZmaFNUYm5qSVBtSHBBdkZT?=
 =?utf-8?B?SzgrcGloQkErVkF3Q2lFZVArU0MrTGI3bFVDb2RLMkthQ3Q3S1hxWlNZblNt?=
 =?utf-8?B?bFQyWlNidkFuZ3g3SUlRVmgwNGQ3L1ZLazVTRjROVEE1d2dUZ3JpYUFDaDh2?=
 =?utf-8?B?dVg1aWlxZDFGa2Myc1hDbWMwSXBDSnN6LzRpZS9HMmRxMks4Z2x3ME9xTkkx?=
 =?utf-8?B?UVhWNHpSRWRxWDYxR3FFZkJqYXpacS91czYvalROcjU4VU5HTkc1T0piZS91?=
 =?utf-8?B?eEhvb1ZIQXJnOE1vWkQ3dDZRdUpoMHA3UkU0YUkrUnBrREJCd0NOQ2tSeGJN?=
 =?utf-8?B?WnByYTE0R0ZIZUxWS1hiTzN0LzZDTmRWcDlGZk1rUjIwcm1ydnpWNTkwYWt0?=
 =?utf-8?B?cG9ZU21BUjVkWUdzUEpFSlBLQXQ1eEMyZllucmJFQlIzdW9jL25nN3duVEdB?=
 =?utf-8?B?S1FyTndHRi94cXVScGpjOVFYSVBoc2JmQ2Y3TXJITVZTVzJhejNQbzdORmVk?=
 =?utf-8?B?U0kzc3B1VmtiTkRZUmRKeHAzdmVJaEhvQTdzay8yWlN5VVFVVW1rZ1lZaEJa?=
 =?utf-8?B?VVVVWTl0czIxNlRZWnJCaDJmZ0lpNkl4aEYydUZ1ZVBkNEw2aHdmTGR4U21r?=
 =?utf-8?B?TDVDaTBUbkZNd2NPckRRYWQ2ZVBjbEVwaVE0NE1VMHFZRDdxdTB4STZ3UjdI?=
 =?utf-8?B?aC9FbWQwQitUdXowYVh6VUFiMHhyN3Y4YURGMll5U084RVUvZTZYaDM2VnRQ?=
 =?utf-8?B?TE45VkNOYWgzb2VZZGV6enhhdXl4emNLQkV5SDZwbHVyNFhyV1dZQmIrNi84?=
 =?utf-8?B?Q2x1U1NUZ3ZwUFF3V1Z1T3RmZlRaRjRJb2oyV25jcHZ3eVNxY2ZNRlUxU0VK?=
 =?utf-8?B?RVBxZjBQN21DOUxXYllJRWVtOXZLSEprOFd1dzNuUGpQMlJzbHRKWGd1b1Yv?=
 =?utf-8?Q?m80V4DuGncuy2?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B57369A0AC7ED746B34BB0487C57A6FD@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 68456f86-482f-467c-b559-08df51858238
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:36:36.6644
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P194MB1521

SGVsbG8gSnVsaWFuLA0KDQpNeSByZXBvcnQgbGVmdCBvdXQgaG93IHRoZSBNVFUgZ2V0cyByZWR1
Y2VkLiBTb3JyeSBmb3IgdGhlIGV4dHJhIHJvdW5kLg0KDQpPbiBUaHUsIDMgRGVjIDIwMjYsIEp1
bGlhbiBBbmFzdGFzb3Ygd3JvdGU6DQo+IFlvdSBtZW50aW9uIGluc2lkZSBjbGllbnQsIGlzICJy
MSAtPiByZWFsLXNlcnZlcjo0NDMiIGFuIFVEUA0KPiBjbGllbnQgY29ubmVjdGlvbiAocjEgdXNl
ZCBhcyBjbGllbnQgYWRkcmVzcykgb3IgYW4gVURQIHR1bm5lbA0KDQpOZWl0aGVyLiBUaGUgY2xp
ZW50IGlzIG9uIHRoZSBkaXJlY3RvcidzIExBTiBhbmQgdXNlcyB0aGUgVklQDQoxMC4xLjAuMTo0
NDMzIChOQVQpLiBUaGUgcXVvdGVkIGRhdGFncmFtIGlzIG1hZGUgdXA6IFVEUCBmcm9tIHRoZQ0K
ZGlyZWN0b3IncyBwdWJsaWMgYWRkcmVzcyB0byB0aGUgcmVhbCBzZXJ2ZXIncyBhZGRyZXNzLCBw
b3J0IDQ0My4gSXQNCm1hdGNoZXMgbm8gSVBWUyBjb25uZWN0aW9uLCB0dW5uZWwgb3Igc29ja2V0
LCBzbyBpcF92c19pbl9pY21wKCkgcGxheXMNCm5vIHBhcnQuDQoNCj4gSXMgaXQgcmVkdWNlZCBv
dXRzaWRlIElQVlM/DQoNClllcy4gV2l0aCBpcF92cyBub3QgbG9hZGVkIGF0IGFsbCwgdGhlIHNh
bWUgSUNNUCBzdGlsbCBjcmVhdGVzIHRoZQ0KZXhjZXB0aW9uICgiY2FjaGUgZXhwaXJlcyA1OThz
ZWMgbXR1IDEwMDAiKS4gZnRyYWNlIG9uIHRoZSBkaXJlY3RvcjoNCg0KICBpcHY0X3VwZGF0ZV9w
bXR1IDwtIF9fdWRwNF9saWJfZXJyIDwtIHVkcF9lcnIgPC0gaWNtcF9zb2NrZXRfZGVsaXZlcg0K
ICAgICAgICAgICAgICAgICAgIDwtIGljbXBfdW5yZWFjaCA8LSBpY21wX3Jjdg0KDQp1ZHBfZXJy
X3VwZGF0ZV9leGNlcHRpb24oKSwgaW5saW5lZCB0aGVyZSwgY2FsbHMgaXB2NF91cGRhdGVfcG10
dSgpDQpiZWZvcmUgdGhlIHNvY2tldCBsb29rdXAgKDRjMzQ5OWY3OWY4YywgImlwdjQ6IHVkcDog
Q3JlYXRlIGV4Y2VwdGlvbnMNCmJlZm9yZSBzb2NrZXQgbWF0Y2hpbmciKS4gQmVmb3JlIHRoYXQg
Y29tbWl0IGFuIElDTVAgcXVvdGluZyBhbiBFY2hvDQpSZXBseSBkaWQgdGhlIHNhbWUgdGhyb3Vn
aCBpY21wX2VycigpLiBJbiBOQVQgbW9kZSBJUFZTIG9ubHkgcmVhZHMgdGhlDQpyZXN1bHQ6IGRz
dF9tdHUoKSBpbiBfX2lwX3ZzX2dldF9vdXRfcnQoKSwgYW5kIGVuc3VyZV9tdHVfaXNfYWRlcXVh
dGUoKQ0KdGhlbiBzZW5kcyB0aGUgY2xpZW50ICJuZWVkIHRvIGZyYWcgKG10dSAxMDAwKSIuDQoN
Cj4gVGhlIHJlYWwgc2VydmVyIElQcyBmb3IgTkFUIGFuZCBEUiBmb3J3YXJkaW5nIGFyZSB1c3Vh
bGx5DQo+IG9uIExBTiAobm8gUE1UVSBkaXNjb3ZlcnkgdG8gcmVhbCBzZXJ2ZXJzKSwgc28gYSBs
b2NrZWQgdmFsdWUgc2hvdWxkDQo+IHdvcmsNCg0KTWVhc3VyZWQgb24gVWJ1bnR1IDcuMC4wLTQz
IChtYWlubGluZSBjYWxscyB0aGUgc2FtZSBoZWxwZXIgZnJvbQ0KdWRwX2VycigpIGRpcmVjdGx5
KSwgMiBydW5zIGVhY2g6DQotIFJlYWwgc2VydmVyIG9uIGEgZGlyZWN0bHkgY29ubmVjdGVkIExB
Tjogc2FtZSByZXN1bHQgYXMgdGhlIHJvdXRlZA0KICBjYXNlIChyb3V0ZSBnZXRzICJtdHUgMTAw
MCIsIERGIFVEUCB0byB0aGUgVklQIGdldHMgZnJhZy1uZWVkZWQgYW5kIDAvMw0KICBhcnJpdmUs
IG5vbi1ERiBhbmQgVENQIGFyZSBmaW5lKS4gVGhlIElDTVAgZG9lcyBub3QgaGF2ZSB0byBjb21l
IGZyb20NCiAgdGhlIHBhdGggdG8gdGhlIHJlYWwgc2VydmVyLg0KLSAibXR1IGxvY2sgMTUwMCIg
b24gdGhlIGRpcmVjdG9yJ3Mgcm91dGUgdG8gdGhlIHJlYWwgc2VydmVyOiBmb3JnZWQNCiAgMTAw
MCBhbmQgNTUxIGFyZSBib3RoIGlnbm9yZWQsIGZvciBib3RoIHRvcG9sb2dpZXMuDQoNCldpdGhv
dXQgdGhlIGxvY2ssIHRoZSBkZWZhdWx0IGNvbmZpZ3VyYXRpb24gaXMgYWZmZWN0ZWQuIElmIHlv
dSB0aGluayBhDQpjaGFuZ2UgZm9yIE5BVC9EUiBpcyB3YXJyYW50ZWQsIEkgY2FuIHdyaXRlIGFu
ZCB0ZXN0IGl0LiBJZiBkb2N1bWVudGluZw0KdGhlIGxvY2sgaXMgZW5vdWdoLCBJIGhhdmUgbm90
aGluZyBmdXJ0aGVyIHRvIGFkZC4NCg0KVGhpcyB3YXMgZm91bmQgYW5kIHRlc3RlZCB3aXRoIEFJ
IGFzc2lzdGFuY2UgKENsYXVkZSksIHBlcg0KRG9jdW1lbnRhdGlvbi9wcm9jZXNzL2NvZGluZy1h
c3Npc3RhbnRzLnJzdC4gVGhlIG1lYXN1cmVtZW50cyBhcmUgZnJvbSBteQ0Kb3duIGxhYiBydW5z
Lg0KDQpKYW1lcyBTYXd5ZXINCg==
