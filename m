Received: from mout.web.de (mout.web.de [212.227.15.14])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20595.1798411514901027652
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 27 Dec 2026 14:45:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=sven.reschke@web.de header.s=s29768273 header.b=GLiTjGxk;
 spf=pass (domain: web.de, ip: 212.227.15.14, mailfrom: sven.reschke@web.de)
DKIM2-Signature: i=1; m=1; t=1798411513;
 mf=PFN2ZW4uUmVzY2hrZUB3ZWIuZGU+;
 rt=PG1ldGEtdmlydHVhbGl6YXRpb25AbGlzdHMueW9jdG9wcm9qZWN0Lm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:m7jJmVEO2sZNiV8W1QLixk+iT4WY
   99q/GthHSldUXTXAOan9EopmDj6/93jALL1M/8jzXRbxJ3FKSKA3/A3V+98tUm8ggBnYlrU/oEq
   RE9CSLH8Ja+Q18M1K0R2aXlG/x2dsjTqfQVKLI0kSUdK1/75IPVJKEZr7WgyZ15hBcte4D5RKme
   V+CNYNSitDmW4yAE6S/UtK6N7EjAa7NIkRVqa3CX5CsrJYLd90y824UdcCHNwPkAPfZA8DVncbW
   VBUab4iWx/scIaUPw+Hllva3K4393ZtikomjvGgbhWwIFbi4INcgFSab/HW8Rn4nXyk0zVb9jc9
   iIdOrWfrRZYfOA==;
Message-Instance: m=1;
 h=sha256:
   hJyz+lrBjem5YKFr6I8KYGWQP8ywMAf8fcvmkuZjUp0=:
   mwPcSWhZY8wkUys3EBX6EN/G8+sHPZt3WZcTgGfu5rU=,
  sha512:
   57UHKAsIF92ULfQU+i32uHcBEukj+yJeY1C7Ig8mQXReHZVtUkiP8Wr04t9vQRmcNJ4cHIOzgPPN0aWIZSmguQ==:
   IDJk6+OXfGjH1p1SiUg5wV2Pe7hMR65W0+64OLSIYX9k9V0atGGAj5ecJVonCKcLJyLAjar2rfGJfvS5O5Y2ow==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798411513; x=1799016313; i=sven.reschke@web.de;
	bh=mwPcSWhZY8wkUys3EBX6EN/G8+sHPZt3WZcTgGfu5rU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=GLiTjGxkbCqn+eHRl3j/A6F0JUbgCTsl3h+PN2wlzRi5ibRfKkSCL47H58L0JHFK
	 wXwJ0XjOoStyRNIomycLpL506QN4KDKpFIQLXCqZpDxoXP4bJqlXjY6IckXUPUK32
	 phCUEWfc5KQGIis0ppk2s5sRKu5Zg5hlmjc5qAPV7dYbTtMcWTXmJH7pw5XTNJ0u5
	 LV6fTxIZhkqhqRB1B/D8rcFFgV+DUCcT1nJyRaiN2JCqZbUyA0Y8etvzJpV01s+jz
	 oFesr6mG54FqJTaZd5yeymwO2egVkg4luxy9NKvX3ZdZ58SB35VK56b1sd+olXmcv
	 9+akjNyAJE17pMM7vQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mf3qY-1yFLzW2EMU-00amvW for
 <meta-virtualization@lists.yoctoproject.org>; Sun, 27 Dec 2026 23:45:12 +0100
Message-ID: <9e359ff7-e427-4a69-8af6-481b9c959123@web.de>
Date: Sun, 27 Dec 2026 23:45:10 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-virtualization] Thanks and possible bug in
 go-mod-vcs.bbclass
To: meta-virtualization@lists.yoctoproject.org
References: <3a6ffa40-5a87-4845-8dc5-d721ebb5c912@web.de>
 <6b25d5f2.738847b4.370ad4.d8ee@mx.google.com>
Content-Language: de-DE
From: Sven Reschke <Sven.Reschke@web.de>
In-Reply-To: <6b25d5f2.738847b4.370ad4.d8ee@mx.google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:QdgEbkxyMpDPWWwt15V6bAC9m7H9z8gfrVV4iTvv3uSlrIOo+AE
 qC8koWUG3MzIV4EtZFcYJjP8SPJGuF/m4R2atNDAFK/LgyYT/U1gHeTuWbbBbYNHfZhv879
 ymD0BG6qxQ8DgN1cuV97PJm0EBobfjjDZgzeiJ+Jwz/KSOeBy8vb+hde3zoEQdXrfyNhn2W
 ogQ0QH0GLwVg+yTUtu94Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:F6VZojGZWAw=;pD8PYOOVipy5ft25PVjPuoCYrcX
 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
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sun, 27 Dec 2026 22:45:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10257

Hi,

sorry for the late response:
I:
- reverted my local changes
- cherry-picked your patch to the blacksail branch
- deleted the previously generated go-mod-*.inc files
- reran the=C2=A0 do_discover_modules task

With that the build worked out of the box, so I would say the issue is=20
fixed :-)

Thank you again very much for your work.

Cheers,
Sven

Am 19.12.26 um 01:55 schrieb Bruce Ashfield via meta-virtualization:
> On Fri, 11 Dec 2026 20:42:26 +0100, Sven Reschke wrote:
>> First of all I want to thank you for your great scripts for generating
>> recipes for go language software.
>> Before I was using your old oe-go-mod-autogen way, which was a bit
>> cumbersome and required manual work. Now I wanted to switch to the new
>> oe-go-mod-vcs way and it worked much better :-)
> Thanks .. good to hear it's working better for you than the old way.
>
>> I found one issue during the compile step, after the do_discover_module=
s
>> step. I've received the following error message:
>> ../../pkg/mod/cloud.google.com/go/storage@v1.71.1/grpc_metrics.go:24:2:
>> github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/met=
ric@v0.63.0:
>> parsing go.mod: | module declares its path as:
>> github.com/GoogleCloudPlatform/opentelemetry-operations-go | but was
>> required as:
>> github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/met=
ric
>> After some back and forth with the AI (sorry for that), it seems that
>> the problem is, that the .mod file contains a comment as the first line=
.
> No need to apologize, the diagnosis is right. That go.mod starts with a
> "// Deprecated:" line, which is how Go marks deprecated modules, so it
> won't be the last one we see. When the class couldn't find the module
> line it fell back to the root of the repository, and picked up the
> wrong module.
>
>> The following is the patch I've applied to my local environment. It's
>> not beautiful, but it seems to work at least on my end:
> I've fixed it with "go-mod-vcs: find the module directive past go.mod
> comments", which will be on master-next shortly. It's along the same
> lines as your patch: both places that
> read go.mod now skip comments and blank lines until they find the module
> directive. It also fixes the subdirectory search for quoted module paths
> and ones with a trailing comment, which had the same problem.
>
> If you get a chance to try it with ntfy and drop your local patch, let m=
e
> know if anything else turns up.
>
> Bruce
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#10245): https://lists.yoctoproject.org/g/meta-virtua=
lization/message/10245
> Mute This Topic: https://lists.yoctoproject.org/mt/122718281/10795448
> Group Owner: meta-virtualization+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/meta-virtualization/unsub =
[sven.reschke@web.de]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-

