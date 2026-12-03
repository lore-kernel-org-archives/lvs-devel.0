Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307599;
	b=SqAQoMKHK2rgXnw2R9sY34U1tB+sslN+7+FfXahcuyu279NmG87e5kMK21bkV+Si65cW
	 T86cWfXcpZzR7+BxR4tvjkJnvuQFkVcRB36y0EOLc7xyKsECqSD0FFh7pQEOWC4++ivyE
	 DMCPWI/uDQWoIec0cmWdnZiwaLYFRVxQw9SminHr3RvbtUvxi7TvfbyhxXwLPGxbRrz7B
	 Y4nwZiIVJM2mLN/SAXy/BSKoYnNOeYwznIoWk6eAPke9mhJJMRLgZlH90EmPbQnHpMvHN
	 EZL7dT2kn1gqlgFG3IHRAdLG8HiGhUTubOCgYVyLpumIqo1QV9ayuttNv12+oiRbAjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307599;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+L53uuPcuYKU0c5woMnM/gcZg6WTK3imSypGq4ktmJw=;
	b=HLar6Dc5ju5wc9ViYK8e+QcFjdqQv/RmdHKj2rOVdXpaZTj0l06kaaXUTub/qV61TUdv
	 kaF6Zko9OZxU5J2/iCTazoOuE2QT0WwgEDrB3M8y4fORKtNgAeXl7A6F1eIiph/8EA271
	 W/OSh9OuSYltIdQF/Dj8m6m5lqcdZoKtouPbV/+5vjp43IkCGs+ZWKwa3Cjsliwc5OgTw
	 +eefIIPkMdLFNHMq/9llImRmqHFXx6BDXm/tayvWHcLzVSeYzI7CqeAx7D2mRdOEf9LNx
	 nvniqfll+GLWsFCJWLN4pf1GDW49uy0oir4CfBSuq4Og5B9Tg9deqvi78WQ678sJplw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hKxi8sgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.20
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazolkn19010020.outbound.protection.outlook.com [52.103.33.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB897606A336;
	Thu,  3 Dec 2026 14:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB897606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=hKxi8sgK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpg9EgS3Q+IpfOVuOouAVjOq4jdpuBa4kWttSE38DSCvMNtf+8H48jk5tkNkyTk08696s3ialeBaZJPdOUAi+uiFQZBsTpXoVRqAItrOxupkbYplALYrudyu/zqcGVCkL8kcGrUAP6hYchHcfUNinla/EKqqXSrb8If1qAOTFSk+bJUyT65ec4Ifm/zXGNVueY14Aj6h+09vgoyUXhPsrzGcD1K20qh5OGikZUId8080heFHRuYi70ti8eSluGxnR3JPS59KzkyP9JHe2GQ45Q28be7DuiGDguyoUx29pvgqnwQAjhJFoSVNTouz1/jC5oTbxIHC98goLCoq19sGRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+L53uuPcuYKU0c5woMnM/gcZg6WTK3imSypGq4ktmJw=;
 b=q7eS1EJyEm4Bf+oqTlxrQoeqqlp27VJHV7SqMza9fh/0ueDyNUnZNKVJDfWV+l1vB3O/8BPcxLcO7xB/GcfGG5c+xEHgPsrEojPPxaTbQ+v1zi8BbKXqJTE8q84oHYQOYzw8fmHygxHWgZJ8izWs9e5rbZx9ZJZUIwY18n116i3qrChlW+1YLO+Jtolyi3CuyX+QyV3AJ8bWaDyEymbn4j3Mw+arL4sWH5+r7Jhi5Jl8an3F4MFnUArwGnTQZKOsqb1mM9sZnzj/UPQBiZ5AwXAjVyjZSYCyyBTmEWA2JA8WQYyfKj4E6dLdhA7l5eYJfwGppGHHa2UzN2lywqLiXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+L53uuPcuYKU0c5woMnM/gcZg6WTK3imSypGq4ktmJw=;
 b=hKxi8sgK0BaV6y7pP2KdL4LHWU+H+W4raUeB3Sv92p03CwkWejc5yZODNq0D96I9mmlxP/Sv37UYgLVZjDSmKon87nJY3eVDkT73zM/fQOmSh4WWGdDUN/BkRiyUMVFnjNaYNbCLD6mevkrAdWO6MfoorakbYJVaEgyWZrshTTgJJJ1cc8+yTegDLobuDs2p5PooIUtVh6zZqj6CkPBdMs/YCwWK19bogfWLkIRUKigsu9rSAlMhoaBpGj+u4ox4ZlDndLlnz6h9JgMWN7sMNeiRdj1wCz9W+UT3JyWK7Ep05zvXLkVUNwgnnBiGQASXdtqwTaeiQqShazfizWexbw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DB8P194MB0709.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:151::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:19:54 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 14:19:54 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Julian Anastasov <ja@ssi.bg>, Simon Horman <horms@verge.net.au>
CC: "lvs-devel@vger.kernel.org" <lvs-devel@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: IPVS: forwarded service traffic honours a forged (unlocked) ICMP path
 MTU
Thread-Topic: IPVS: forwarded service traffic honours a forged (unlocked) ICMP
 path MTU
Thread-Index: AQHdgzFdGn2Mwd+tw0WL1XRIWaZ2Eg==
Date: Thu, 3 Dec 2026 14:19:53 +0000
Message-ID:
 <DU4P194MB2971564ED6D50F3D437B05B2A74B2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DB8P194MB0709:EE_
x-ms-office365-filtering-correlation-id: 95a92405-d9ae-4b84-5ffa-08df5148802f
x-ms-exchange-slblob-mailprops:
 vuaKsetfIZn9IFDOZRHBr3PkJ6iE+FIkOHvzpBeZz8Z+TNRb72QIRFHcnaXflYQrk2QfDsAivOKKJ9/2Y+LOmScEGhtOMe5JVraX2TQ7vzmpiAMzvfMzePVCjMimbpNiWVK+uqwt9IDJ/zc/RLWP+UCUYf/QClXbRaXiePWNaOkQqzDYA3GoUFX/sYukR1K7/HHIJ+tjNG8iY3gcmrpK1Bx+ZJ0mGCl4k/I7WyrY1NGgbIPhfxg514sUOnTi2cLh1a+j13mRJleTOoP5A0DMc9+2GQiFR3qqkZp6KG4FIFd3ZNYYjacYJq8+wDz9kMnMDPQnTz+l3b8LkqGHMi5hyNp7o4g80UEpDLYvO5Q3OmTUXyzk8tlvHFUJ4mtE4YABIPyLnkv8tB55U8MU1dhImsZ5yYFGj+W018BQ9RvirAx3poR1pVF7tLlLlAtOYJpupuVV0ysVlGUNyoam0Hfn5fzmVr1BwoUMCD3ad9eDTfgweDaU5yh25vlqEicjQUbMyojqHd5qA1q+bAECsG96lvAzPFy6WFy8lkt+L6wBzwL+gqzxvUl1jEjFEIAnurybqWIyNVvz9Yww+g+c2D1ix8seAp76zFJY5djYYoFT6S0tPZXV5yGE3PRaLvPdC9zc9KMm8JkGGRRS5I2kY1hVt7SbG13hSy4cuXq4eTu1xparbh9XcZ2ZtR2dQNa3D44yd3UvTo6Qr4cGTqQG6S8C7hjVaQ98vCo+GsZgz8hr97oKUwzSEsdniNvvq2dJr51ihuicaU0ij22QGBDBasrqniKf5wj3O1Z2xYMzlI6VPVsT//tvC8mw8v8ZveQSAe55
x-microsoft-antispam:
 BCL:0;ARA:14566002|39105399006|25010399006|4140399003|22121099003|8060799015|19110799012|31061999003|8062599012|55001999006|24021099003|15080799012|37011999003|24121999003|41001999006|25031999004|5062599005|22091999003|38102599003|1602099012|40105399003|10035399007|102099032|3412199025|4302099013|440099028;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?KWc5bEMhAkeeAa5aRfVSALJ/L5FZ8jKdA/ZSJWqpBRAy2USbtsycV5yh8lXD?=
 =?us-ascii?Q?NuFRSgU+Ha1OBPWUK4hMsdqwql7CXH4nV/DmL5onMbVW5lQAlGBPzMh1qNJ4?=
 =?us-ascii?Q?ZnOAul2paX04yrLlh1IAr3sJQAwAIOwU9b8oA6GCQc6dBRNWpta5t79SsHC2?=
 =?us-ascii?Q?kYrxnzx81A+9UPRQTi/YozIYouj9Hq9yFMPmVQ4J2NgLVt4GHQ9zB/hRmn6e?=
 =?us-ascii?Q?Hn5D4kB1zK5uZ8sjYSM9tefCTHtB4ZMwnWC80oWMxdZGRnJQ84O2o6m6Xtzf?=
 =?us-ascii?Q?djaQ5LvmWkzBqLKgN6MWsFFBtbvvh+BaCoov/bc1O+bHZppx8KCjiYIIP6a0?=
 =?us-ascii?Q?akNOJbGgMJwbCESY3h2nnfHJdFtE9srZAURmTq8RYDAJcXD++Dzn1frGhT87?=
 =?us-ascii?Q?CQIeFtGnSSM6YPsHN/ngSHeyzZE6H1y0ZPjgmi4ZsMll4wRZWwYVt8Cv470p?=
 =?us-ascii?Q?QisfXNfbEdV+apDKWNeOGguq3yn+jPURU/CgRFCIr/GKH3nPup5bFaMEsChf?=
 =?us-ascii?Q?wSXAxLpyHQOSQp8+AhA/is4WUDEvBGIMQZQ8VERiClxWP9mYjOJSW0rHELIu?=
 =?us-ascii?Q?kP3CPb0WnPNu8GeyGbAhNvt9H/g3UpD7MjPO29cRBX4jwYAUQiWAji8ffj5d?=
 =?us-ascii?Q?rGsc54hgklfYMz4HU+Fu0amsiN/+IFnfOMzwkvg1x4BiG52epYZe/UilLWsK?=
 =?us-ascii?Q?MZAcv6k49OCm/x0HUran0gW9B1N//cJ8kjHV/bzskJOVk/ZbcnaAS8+YnmYI?=
 =?us-ascii?Q?vTMoCaZiR/mGVmAva06AqVX1U6aBi8rLDifvg3LWbtj8j97d7gq82p1gFKDx?=
 =?us-ascii?Q?bLus3PqXbgFLQxW3RGzGjbC6VLgtzaINeRthOkZyuNDMwlQNNOpRlX09+BGk?=
 =?us-ascii?Q?LbXCV0Wd2kOtD3Cot4zZ7Rma75g285jNgsn8LMLLudDuEF75JU+P9Xq6AXS6?=
 =?us-ascii?Q?SE78IcHz3s0RYGRPpj4mvw5wdPvRKp2q67jvqYOdOhf8JBDjl+RXlp0XOndQ?=
 =?us-ascii?Q?proIGSPLdFzG4jFNLTLSDQp0vFA0WVC/6WSMLzmGijYbHI9YOAYAqQVp/oWS?=
 =?us-ascii?Q?bsvx7kPUGA5Hg1sNPpNSAl5I9AfcIQtwTaAa/9lySubxp80iPgwpbcOmBrL0?=
 =?us-ascii?Q?hTKiEeUhmgxBhdQaT9mWxZcQYmCMyhFq1UElFumJLjsPDLrRsNOCxtRdBkzG?=
 =?us-ascii?Q?Q+XzrwiDI1secIoLxZ9PH44i0xlAnJCA9iZK4FlilK3vCA6H5xRzjOCC0Z5d?=
 =?us-ascii?Q?5BBUSv9oxIRCuVAT8QyBD4DJ/oTbtAmDz+Xy5PBCrg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?MBgAQKqCZlFBC17nlZ2l8Z8VA4YJyHBhRlyjlbR+snboPRK0w/ey0mL5YD/D?=
 =?us-ascii?Q?QdjC67aW7rXpFJKsDi0XHWmPvEdXGtEJD2FZqYRaEiFE0A5KxsU7EpKMcOnx?=
 =?us-ascii?Q?xNJUoCyAAfO9BPFgVTZOPCrrBKPPRUb5njmGhLDKJ/BmEZ5mtj12rgZ5M1xy?=
 =?us-ascii?Q?B6J3cNIcWYQFRHEgyLM13tjAwQwFg3O1kS6oMQS8B0QOtAyRMcQSOi91rhzM?=
 =?us-ascii?Q?Xp4lVLzNgz+Iip429xRVV6D9D7lpGTfC+iIJs2FxPlmTX8PM2lyJWCLsHvyW?=
 =?us-ascii?Q?oGW16uOODBxgwtsls+AyCqzh9Bmv4s6XaQsibrDw4r3XIlrdPTFqUhbcKIA/?=
 =?us-ascii?Q?jgMG5799q184SJpRQ9bHvSJu8xlDSOEJvyz8Ak+5JZuYGBBnOmHN5oh5bOy/?=
 =?us-ascii?Q?yokivXn4Ae3DsCmAFaVOM35cYY57yl38tJQoD8/+JU+HGEzDECi3zshpkMNe?=
 =?us-ascii?Q?GxoxdS76brpGqo7iM8sZSrBt3Dloyyr+c42xRhLKSo+lDxCRqP8kKljwOk6l?=
 =?us-ascii?Q?+cvB9+io3Fz0E8YmlsYajQFEFXJO2GO6ys5Z7q/LlFg6Mi6CJ+1GjHOA6FW3?=
 =?us-ascii?Q?EZb95N/KIbkewcx2YC54wWmQPS0lLYpGXInrP4lg7mBX+ziEHDUv7Gus3Lgl?=
 =?us-ascii?Q?4KcDa8jOrKyTH6sftU/uKyEeT1rVHeFYMTfBxApWnwED9pmu/k1cFCMb8R87?=
 =?us-ascii?Q?MVuznSgjlGs69UCzz7JQ9cXBoZc4o1bFpjk2ZotfFJYepbOukjfQp7tU5PpG?=
 =?us-ascii?Q?EPRFHU5rKRPw0MB5w4NIvLwzJAThGYf0xNqmIGDd2dLaiHsaF8dbQMrLggag?=
 =?us-ascii?Q?iq6W1941JBT1DoNbxyTxFKvRf/aZGy8zht7ul/jwgDHqnzSFsCnKDabQYZ4p?=
 =?us-ascii?Q?mQUzA2zv3hrGUcstSwmIykD/o5dgOCHH9UPwPcY7Fd24T5dqoD79n0u32R24?=
 =?us-ascii?Q?AByVdxBz0tRs71ydQwX+31YAEw+NhJHb1ttK7OOkZLpRWfaFnC6cToe2Ydk2?=
 =?us-ascii?Q?EonvvWRXhMM8wquyHfWIOn1esaXNeF6RhwxZTr7gFhYU4slqLZAGOxOUskCp?=
 =?us-ascii?Q?6afyahAMVQPrqNEkC83pf0WvdeXxx8pPnzRm7/9rHrczWXDBgO+JKWdMOoK4?=
 =?us-ascii?Q?9f1bqAE5iOEviKp6RLXgcSffqHADQVrlnw12ekrAj5k8imUQPc3oM6+ha9wf?=
 =?us-ascii?Q?cdQ4EUNnqX9jPdd4sj/jQ1PhB7LYK9ihKN/aS8zdahytr7fJpW7txT+L+aoq?=
 =?us-ascii?Q?pT1E09ghaD7XGmLxZdc4v5aQin3h7EyX7TzeKudsSWtok3bxB73Oi9PNxcDZ?=
 =?us-ascii?Q?lMomklkMfItZS3eBjtOU+9Q5/kUTlEKlabAwPP4RPKgGA1Ot6qguwqcJjQqC?=
 =?us-ascii?Q?0yUhBTgIRFPdQF91zNgtZbVkyMDg?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 95a92405-d9ae-4b84-5ffa-08df5148802f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 14:19:53.9197
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P194MB0709

Hello,

A behaviour question about IPVS and ICMP path-MTU, with a lab measurement. =
I think IPVS
forwards service traffic using non-forwarding MTU semantics, so an off-path=
 host can shrink
or black-hole a virtual service's traffic with one forged ICMP. I'd like yo=
ur view on whether
this should follow the forwarding path's anti-spoofing stance.

Background

Since f87c10a8aa1e ("ipv4: introduce ip_dst_mtu_maybe_forward and protect f=
orwarding path
against pmtu spoofing"), the IPv4 forwarding path ignores an ICMP-learned p=
ath MTU
(net.ipv4.ip_forward_use_pmtu=3D0 by default), because it can be forged, an=
d honours only a
locked route MTU. ip_dst_mtu_maybe_forward(dst, true) implements that for i=
p_forward().

IPVS reads the MTU through dst_mtu() in ip_vs_xmit.c (for example __ip_vs_g=
et_out_rt(),
and ensure_mtu_is_adequate()). dst_mtu() -> ipv4_mtu() -> ip_dst_mtu_maybe_=
forward(dst,
false) (net/ipv4/route.c), i.e. the non-forwarding case, which returns the =
learned rt_pmtu
regardless of the lock. So for traffic an IPVS director forwards to a real =
server, a learned
(and forgeable) PMTU is trusted, which the ordinary forward path would igno=
re.

Measured (kernel 7.0.0-43-generic, network namespaces)

Director r1 in NAT mode, virtual service on r1, real server behind a second=
 router; an
off-path host that can reach r1's public address but has no route to the in=
side client.
One ICMP type 3 code 4 to r1, from the attacker's own address, quoting a UD=
P datagram
r1 -> real-server:443 with next-hop MTU 1000 (an ordinary, UNLOCKED value):

  - r1 route to the real server: "mtu 1000" (unlocked).
  - A client's 1200-byte UDP datagrams with DF through the virtual service:=
 0 of 3 delivered;
    the director returns fragmentation-needed. Non-DF traffic is delivered.=
 2 of 2 runs.
  - A forged value below net.ipv4.route.min_pmtu (551 -> stored locked 552)=
 does the same;
    with net.ipv4.route.min_pmtu=3D68 the value is stored unlocked and the =
effect persists,
    which shows it is the learned value, not the lock, that IPVS is acting =
on.

So unlike ip_forward(), IPVS acts on an unlocked forged PMTU, not only on t=
he locked
sub-min_pmtu case. The gate is only that the director accept the unsolicite=
d ICMP on its
input path (the default on many setups).

Question / suggested direction

Should IPVS treat the packets it forwards with the forwarding path's MTU se=
mantics, i.e.
ignore an unlocked ICMP-learned PMTU the way ip_dst_mtu_maybe_forward(dst, =
true) does, and
honour only a locked route MTU? I have not sent a patch because the MTU val=
ue in
ip_vs_xmit.c is used both to emit fragmentation-needed and to decide fragme=
ntation, and the
right change is your call. I'm happy to prepare and test one in whatever di=
rection you prefer.

Related: a forwarding-path fix for the locked sub-min_pmtu case is on netde=
v:
https://lore.kernel.org/netdev/20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f4=
8573bbf0@jamessawyer.co.uk
The netfilter flowtable uses ip_dst_mtu_maybe_forward(dst, true) and is cov=
ered by it; IPVS,
using dst_mtu() directly, is not.

This was found with AI assistance; the measurements were run in my own lab =
and checked
against the logs. A reproducer is available on request and is not being pub=
lished.

James Sawyer
