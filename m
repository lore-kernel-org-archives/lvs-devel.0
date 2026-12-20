Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797765599;
	b=X7xeXv8rkK7kBT2mTkMKPhiRBsPVuATk6sliqQXRnks8CrjgxUo5tAVmXcjDb+rMGCym
	 KkDUnxMudovmcjM9TBqlrsEAAQR46mWK8ECacdHnznC25cbOzvFl9K1+n+pvANqq6SzLA
	 tJdcI3lUvLre5lXJuVBsFTOrWq5NNV+9HIl8ebWO8TmK23hv8XGuO/ZR6u8sOTg4cwM+n
	 rJMVAWZdMkkr+YNm6Kcc0NLPAiVQnIIqlzdxZi02QTz4BiTQA1TFpM3mHvAMIEfd3ekK9
	 DlVnaKwKDFLgKn+CBv+WioDC4zXQwZSOD0PkXfnQDdpf8huB23dL+FVUh0rytiITFIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
	b=KrThajwkoo1BaiH5TkTr1esM62OjzwgqkXBLV3hrW0BSSH88GLslGN9fXHOQACyHfBIT
	 uaW5E7snFyhTAo0RWLkqIgynwQs5pWffUk7z5VqSHt1k/+nmCgwLRSMHOjA0N0/yIDzmJ
	 kEYvmLc+hC0XoseXCxJv9QDw57MuG2lcMmGNE2r6ft5/LI5FTNFbZllkg16blwwSoHJpx
	 FUcGR/ysO47juPNKuXc1HzVyYXCl9yFO+nAuBSXH4wiTheI3Lu+70PmgBzfNMNKB5QENL
	 C9RJteRYuisCLdrPar/Iza03uzSMPsY7Tq+PdUyPbJOvKZQbcNusGPBlcGk6if9pVQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7E5606A332
	for <lvs-devel@vger.kernel.org>; Sun, 20 Dec 2026 11:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7E5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8q62QIK
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68093fbb824so2524269d50.3
        for <lvs-devel@vger.kernel.org>; Sun, 20 Dec 2026 03:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797765598; cv=none;
        d=google.com; s=arc-20260327;
        b=rgL/qIDsp9wqWg50veAt6WJHCV5lpuHbKbT9MU1Idr6vG+H8iZdy8MUxFt+vjz9qeR
         Bs3QNtsOrYc8Nld2zRiFhCmLwgnyaIreH44tGfU6J9dy5SiiH23xdUhOyOoWaRCq4JJ3
         g/mgWbStnSKNFPjqafGghW38NfH9s1vfiHxwhKU37wJSMukMxEYfWXSjtai/SgAqZmpO
         0HD0u7FPV63pJC0gWgBsyFsFFaPbz9835rMNHw5FSf5PM0K48w/dVKztRXfUousK1twf
         HK80oZKEz9CaIIRLLtiEki01cPAOoH/CNc7I+wDXl78CkcvDe76jkxgdISJpnw7paQ2T
         2HQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        fh=0/p5JbIZITbGiH4e013c7NEInJaYi8W7XStGyeCI7VQ=;
        b=YW5K++70TIVGhiicvMkkpGOAalKxaEaQ80lJEJAQsmKZCOFtm+P3xMICVH/qKkLs/r
         yPn5Dh3wJfzgT7BbsVuUspXTiA6EUHCforraBXgOUwLjzpghny1U9jmG+5bx43vawDD0
         CdNA5zQZDKnCjBsxc2yJRg084RfWyTaCPF3cJGNt8PZPB7sW3DlR/lt0CrrC9yoWuGax
         bxwZmORTWUzqywl1nivvVyLPSUjaCpNu1DJ0GkiTVFjhj517WvPoKfAIcanjIqDtrHla
         iuUQd2hgciOlYip5PRW7ssX/IFUOd/sYJl9LWF4b/pvYRruJAtm8nl35QT9tsKZUlZNW
         vMBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797765598; x=1798370398; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=V8q62QIKVMLblGlLfTbuzcYzBdmWq9yxy3YjzD3U/tI4sEKaq4Ri/eNs0EOglTZa19
         OEZLuUgIIaEzPFy64oMlKlSlxcxzwDHmtZ28HI8ZEvTQ07Ta5YYeI+NlkZ2zcRw4vwX1
         uUxi5UqI+X6C7WtRfnVco2YW2BYLDTNL1JEwSEmh5i1JoktA0P0jaOxOfaJyqBI6jYeF
         4KO9kEH2ZboDTc7txTduUswkIJtGNVxTwhemFmOhjVhA6K1wcKA+DSSP+oWhFUV7qBDg
         QkaUEqJufZuS6O7zHD9lAI/bWYUDFPYNh9lqsP86EGU27F2/jtYCBuqGKfauvYR+BhGO
         cBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797765598; x=1798370398;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8DjbUEv6lXdZYmH+17EVQxpGlxE52nFkzqIgruy6Iik=;
        b=Ksdm9Rg6yfNVv6NBmA1J9tXFtjvjGziC1UC4NW6LcmWJq/cuy1bLha8psVWzpTPW5V
         HqAyGDPWypMX0hD4aWAydauQhob+5gMfzGF3rMiaU85CLoF5TI3jCOzu3ko5U/f4g+ve
         YaxTL83b+sDLBd0U68Oh1WyD1GGDd4lLg/DZMndCXEycgM0k6V3ROo+RJbmQI7ROreTK
         lUVlH6QNG09mE7bu2iEliu9qAoZWIJu93FLOGBcA5IPxOnYnTN3b4CUE/2nDzIrBBJHi
         sbyxsMswH7PVQqDo63JhXBhK99BYHShlBnqO/YyWvAhzBVqy8UBTYBMPziU+IM4jRCqM
         ehtg==
X-Forwarded-Encrypted: i=1; AL+hErGfgb/wND9FuEXl02XzFwjsnPi5IyiumC/13prCLHRX0mcrQrMTleRncCgGSzPcDVqvs2RHhXTmpDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3Td5XvMmPZJOsnFC7buP4kHIy2rFKbeq3V7vXkOfWLWGUwphm
	aFDoXnRam0q4xLTrzG/h3fYXvuiV/TjXjNjAUYoozIZMFVaF79GCRjMtRjXtfac2z4kOFFf7JF9
	hbGizQ7WC1sExmO+XHtl9Q7eb0ulvGHg=
X-Gm-Gg: AZFdTZdfke/1BmJ8uQ8FGdrvL67rnUDanzYeFc+x/DJXZ6fjxPfFy2P/mCqk5eIZv+e
	6TS/FJd+anymdHzN9i/ekz0OHEqtYNdmmh/Mrz+xnbxDfrtvK4qPA9Run3925JWJPvOsr9a68jd
	9RzfFOocVcsf4O/DDbUr3YPJEgMlZOAIv4dXMhsscz7wwCr4jJw0GJroTtmw6pLoTxlb76Gyl6p
	VxJrlbaYNmP/Sj3nmIeJd/KyDggGjJNFzOvNQ63UV+nNafSM3snvKmpXcsNo/yb/ek9FSRhMObo
	lzUQGCr1FWR4eB9gC82SvYaE/3pQpvjcfWpZ/+Lu92Ba2ppZ5DG4wSkukgJA7SCiX5LkUGCW1Fn
	tphDRDxMJCy7czbtnGzOgEgPsSwxN6sYZNdVUGTivlh8lZ1w8IQQlSh4nQiCKlDqMk7Depb9KKS
	/XDXQ7yWVEz9q6qdxAjAZ7BotoJg7G7PuMrS5i/lRNgAB5cm/RHvLYZ569cw==
X-Received: by 2002:a05:690e:128b:b0:67e:63cf:63d5 with SMTP id
 956f58d0204a3-681d9f94ed6mr1058684d50.94.1797765598471; Sun, 20 Dec 2026
 03:19:58 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:19:57 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: lvs-devel@vger.kernel.org
List-Id: <lvs-devel.vger.kernel.org>
List-Post: <mailto:lvs-devel@vger.kernel.org>
List-Help: <mailto:lvs-devel+help@vger.kernel.org>
List-Subscribe: <mailto:lvs-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:lvs-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:lvs-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:19:57 +0100
X-Gm-Features: Aa3M54ryifoLy5F4XXdGAl0f_epninnpDpzx4heo5SkTf_yx4J68sqnjLQItp3A
Message-ID: <CAJiLh+1RkVZA+AH_eEDYvW76Jpa4vMgr7wayFxQVg4XZttuOsg@mail.gmail.com>
Subject: Re: [BUG] ipvs: replies of a connection leave with the address of
 another virtual service after a conn_tab resize
To: ja@ssi.bg
Cc: zrgu@stu.xjtu.edu.cn, horms@kernel.org, pablo@netfilter.org, fw@strlen.de, 
	lvs-devel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	netdev@vger.kernel.org, regressions@lists.linux.dev, xingfeng@stu.xjtu.edu.cn, 
	p-zhang@xjtu.edu.cn
Content-Type: multipart/mixed; boundary="000000000000e3220406630eeb12"

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="UTF-8"

Hi Julian,

You said the NAT-collision patch in your reply was not tested yet, so
I tested it.

Setup: v7.4-rc7 with your "[PATCH RFC nf v2] ipvs: fix connection
reuse with the resizable hash tables" applied first, then this patch
on top. Two network namespaces for client and real server, two NAT
virtual services (VIP1, VIP2) sharing one real server, rr scheduler,
ipvsadm/iptables NAT as in the bug report. I wrote a reproducer
following the scenario in your and Daniel's messages: a client opens
a connection to VIP1 from a given source port, the real server
closes, the client reconnects from the same source port to VIP2,
repeated continuously under load for 30 seconds, while watching with
tcpdump for a SYN-ACK whose source address does not match the VIP the
client actually connected to. I ran three variants of this: one that
forces conn_tab to resize on every check (conn_lfactor=0), one that
only lets it grow, and one that holds the table at a fixed size, to
see whether the bug needs a resize in either direction or happens
regardless.

Unpatched (v7.4-rc7, no ipvs fix): misrouted SYN-ACKs in all three
variants, 771 to 1223 wrong out of roughly 6000 to 7000 pairs per
30-second run, resize counts (checked independently with a kprobe on
conn_resize_work_handler) ranging from 21 to 169 depending on the
variant.

With v2 and this patch applied: zero misrouted SYN-ACKs in all three
variants, with resize counts in the same range as the unpatched runs
(21 to 169), so the fix is not just happening to avoid resizes.

To make sure the NAT-collision patch itself was doing the work, and
not just its v2 prerequisite, I reverted this patch alone, rebuilt
with v2 still applied, and reran the same three variants: the
misrouting came back in all three (923, 359 and 1016 wrong
respectively), confirming this patch is what is needed, not only v2.

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings.

The test setup and analysis were prepared with the help of Claude, an
AI coding assistant. I read the patch, built it, and ran every test
myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000e3220406630eeb12
Content-Type: text/plain; charset="US-ASCII"; name="0004-reply-ipvs-natcol-tested-by.txt"
Content-Disposition: attachment; 
	filename="0004-reply-ipvs-natcol-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: cf1fe6494c893a8_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiA0IE9GIDQuClNFTkQgVE86IGphQHNzaS5iZwpD
QzogenJndUBzdHUueGp0dS5lZHUuY24sIGhvcm1zQGtlcm5lbC5vcmcsIHBhYmxvQG5ldGZpbHRl
ci5vcmcsIGZ3QHN0cmxlbi5kZSwgbHZzLWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZmlsdGVy
LWRldmVsQHZnZXIua2VybmVsLm9yZywgbmV0ZGV2QHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lv
bnNAbGlzdHMubGludXguZGV2LCB4aW5nZmVuZ0BzdHUueGp0dS5lZHUuY24sIHAtemhhbmdAeGp0
dS5lZHUuY24KU1VCSkVDVCBMSU5FIChjb3B5IGV4YWN0bHkpOiBSZTogW0JVR10gaXB2czogcmVw
bGllcyBvZiBhIGNvbm5lY3Rpb24gbGVhdmUgd2l0aCB0aGUgYWRkcmVzcyBvZiBhbm90aGVyIHZp
cnR1YWwgc2VydmljZSBhZnRlciBhIGNvbm5fdGFiIHJlc2l6ZQo9PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09CkVWRVJZVEhJTkcg
QkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZLgpDT1BZIEFMTCBP
RiBJVCwgRVhBQ1RMWSBBUyBJUy4KRE8gTk9UIENIQU5HRSwgU1VNTUFSSVpFLCBPUiBSRUZPUk1B
VCBBTlkgT0YgSVQuCi0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgU1RBUlQgKGNvcHkgZnJvbSBoZXJl
KSAtLS0tLS0tLS0tLS0tLS0tLQpIaSBKdWxpYW4sCgpZb3Ugc2FpZCB0aGUgTkFULWNvbGxpc2lv
biBwYXRjaCBpbiB5b3VyIHJlcGx5IHdhcyBub3QgdGVzdGVkIHlldCwgc28KSSB0ZXN0ZWQgaXQu
CgpTZXR1cDogdjcuNC1yYzcgd2l0aCB5b3VyICJbUEFUQ0ggUkZDIG5mIHYyXSBpcHZzOiBmaXgg
Y29ubmVjdGlvbgpyZXVzZSB3aXRoIHRoZSByZXNpemFibGUgaGFzaCB0YWJsZXMiIGFwcGxpZWQg
Zmlyc3QsIHRoZW4gdGhpcyBwYXRjaApvbiB0b3AuIFR3byBuZXR3b3JrIG5hbWVzcGFjZXMgZm9y
IGNsaWVudCBhbmQgcmVhbCBzZXJ2ZXIsIHR3byBOQVQKdmlydHVhbCBzZXJ2aWNlcyAoVklQMSwg
VklQMikgc2hhcmluZyBvbmUgcmVhbCBzZXJ2ZXIsIHJyIHNjaGVkdWxlciwKaXB2c2FkbS9pcHRh
YmxlcyBOQVQgYXMgaW4gdGhlIGJ1ZyByZXBvcnQuIEkgd3JvdGUgYSByZXByb2R1Y2VyCmZvbGxv
d2luZyB0aGUgc2NlbmFyaW8gaW4geW91ciBhbmQgRGFuaWVsJ3MgbWVzc2FnZXM6IGEgY2xpZW50
IG9wZW5zCmEgY29ubmVjdGlvbiB0byBWSVAxIGZyb20gYSBnaXZlbiBzb3VyY2UgcG9ydCwgdGhl
IHJlYWwgc2VydmVyCmNsb3NlcywgdGhlIGNsaWVudCByZWNvbm5lY3RzIGZyb20gdGhlIHNhbWUg
c291cmNlIHBvcnQgdG8gVklQMiwKcmVwZWF0ZWQgY29udGludW91c2x5IHVuZGVyIGxvYWQgZm9y
IDMwIHNlY29uZHMsIHdoaWxlIHdhdGNoaW5nIHdpdGgKdGNwZHVtcCBmb3IgYSBTWU4tQUNLIHdo
b3NlIHNvdXJjZSBhZGRyZXNzIGRvZXMgbm90IG1hdGNoIHRoZSBWSVAgdGhlCmNsaWVudCBhY3R1
YWxseSBjb25uZWN0ZWQgdG8uIEkgcmFuIHRocmVlIHZhcmlhbnRzIG9mIHRoaXM6IG9uZSB0aGF0
CmZvcmNlcyBjb25uX3RhYiB0byByZXNpemUgb24gZXZlcnkgY2hlY2sgKGNvbm5fbGZhY3Rvcj0w
KSwgb25lIHRoYXQKb25seSBsZXRzIGl0IGdyb3csIGFuZCBvbmUgdGhhdCBob2xkcyB0aGUgdGFi
bGUgYXQgYSBmaXhlZCBzaXplLCB0bwpzZWUgd2hldGhlciB0aGUgYnVnIG5lZWRzIGEgcmVzaXpl
IGluIGVpdGhlciBkaXJlY3Rpb24gb3IgaGFwcGVucwpyZWdhcmRsZXNzLgoKVW5wYXRjaGVkICh2
Ny40LXJjNywgbm8gaXB2cyBmaXgpOiBtaXNyb3V0ZWQgU1lOLUFDS3MgaW4gYWxsIHRocmVlCnZh
cmlhbnRzLCA3NzEgdG8gMTIyMyB3cm9uZyBvdXQgb2Ygcm91Z2hseSA2MDAwIHRvIDcwMDAgcGFp
cnMgcGVyCjMwLXNlY29uZCBydW4sIHJlc2l6ZSBjb3VudHMgKGNoZWNrZWQgaW5kZXBlbmRlbnRs
eSB3aXRoIGEga3Byb2JlIG9uCmNvbm5fcmVzaXplX3dvcmtfaGFuZGxlcikgcmFuZ2luZyBmcm9t
IDIxIHRvIDE2OSBkZXBlbmRpbmcgb24gdGhlCnZhcmlhbnQuCgpXaXRoIHYyIGFuZCB0aGlzIHBh
dGNoIGFwcGxpZWQ6IHplcm8gbWlzcm91dGVkIFNZTi1BQ0tzIGluIGFsbCB0aHJlZQp2YXJpYW50
cywgd2l0aCByZXNpemUgY291bnRzIGluIHRoZSBzYW1lIHJhbmdlIGFzIHRoZSB1bnBhdGNoZWQg
cnVucwooMjEgdG8gMTY5KSwgc28gdGhlIGZpeCBpcyBub3QganVzdCBoYXBwZW5pbmcgdG8gYXZv
aWQgcmVzaXplcy4KClRvIG1ha2Ugc3VyZSB0aGUgTkFULWNvbGxpc2lvbiBwYXRjaCBpdHNlbGYg
d2FzIGRvaW5nIHRoZSB3b3JrLCBhbmQKbm90IGp1c3QgaXRzIHYyIHByZXJlcXVpc2l0ZSwgSSBy
ZXZlcnRlZCB0aGlzIHBhdGNoIGFsb25lLCByZWJ1aWx0CndpdGggdjIgc3RpbGwgYXBwbGllZCwg
YW5kIHJlcmFuIHRoZSBzYW1lIHRocmVlIHZhcmlhbnRzOiB0aGUKbWlzcm91dGluZyBjYW1lIGJh
Y2sgaW4gYWxsIHRocmVlICg5MjMsIDM1OSBhbmQgMTAxNiB3cm9uZwpyZXNwZWN0aXZlbHkpLCBj
b25maXJtaW5nIHRoaXMgcGF0Y2ggaXMgd2hhdCBpcyBuZWVkZWQsIG5vdCBvbmx5IHYyLgoKSXQg
YnVpbGRzIHdpdGggVz0xIGFuZCBubyB3YXJuaW5ncywgYW5kIGNoZWNrcGF0Y2gucGwgLS1zdHJp
Y3QgcmVwb3J0cwpubyBlcnJvcnMgb3Igd2FybmluZ3MuCgpUaGUgdGVzdCBzZXR1cCBhbmQgYW5h
bHlzaXMgd2VyZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5n
IGFzc2lzdGFudC4gSSByZWFkIHRoZSBwYXRjaCwgYnVpbHQgaXQsIGFuZCByYW4gZXZlcnkgdGVz
dApteXNlbGYuCgpUZXN0ZWQtYnk6IERhdmlkIEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+
Ci0tLS0tLS0tLS0tLS0tLS0tIEJPRFkgRU5EIChjb3B5IHRvIGhlcmUpIC0tLS0tLS0tLS0tLS0t
LS0tCg==
--000000000000e3220406630eeb12--
