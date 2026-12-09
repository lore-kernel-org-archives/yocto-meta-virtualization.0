Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6517.1796809047249501104
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 01:37:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=GpiRsBlJ;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 6F1463D805C3;
	Wed,  9 Dec 2026 04:37:25 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id P-cAdNNmsdwQ; Wed,  9 Dec 2026 04:37:24 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id A75373D815E6;
	Wed,  9 Dec 2026 04:37:24 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com A75373D815E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1796809044; bh=UIlaoMNwLnIhNZJeKcyLaGj6y3v19E5ufjC/LZPv11Y=;
	h=Date:From:To:Message-ID:MIME-Version;
	b=GpiRsBlJe/0QgQkQkzOkAtb/C2Ejxen4b/+OA5SF7F5A4Ht2is7CBKqO31/MfpHcU
	 asfDiHGRe3Pf1oSY/0ALR4CCVGdIXHdjtlvCDhkxqRcPEIBijiihv77z6lpF5YlAXy
	 zAy+zBaFloXq6VlMnzC9jIppEj9DRVuYLxA7cegnOTHvgf8LqNn4mXcCSIl8Y9A0xM
	 iBq9M6CdiXDPcswDWlBL29nWisiUh7KWXlmQs/pczwXyiSy7wMTcwgpi9hg4pU0gn6
	 T3/s7jhBu9tybfGXkHQ4CFTVE/7dtgj6GIOQtPl5mk9Wq78T94SBVLoT6TpSo2uet+
	 uzvrS5nyVWJdQ==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id z58y90urTJ8C; Wed,  9 Dec 2026 04:37:24 -0500 (EST)
Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [192.168.48.237])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 6ACED3D805C3;
	Wed,  9 Dec 2026 04:37:24 -0500 (EST)
Date: Wed, 9 Dec 2026 04:37:24 -0500 (EST)
From: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: meta-virtualization <meta-virtualization@lists.yoctoproject.org>
Message-ID: <1668184833.964989.1796809044394.JavaMail.zimbra@savoirfairelinux.com>
In-Reply-To: <6b0cec53.bef3c80f.218fba.5e25@mx.google.com>
References: <20260930144705.64792-1-tanguy.raufflet@savoirfairelinux.com> <6abd3113.e51cd04b.1fe4c8.0684@mx.google.com> <1760387508.1766093.1791807841997.JavaMail.zimbra@savoirfairelinux.com> <6ada5b42.4bcc4235.70a25.8048@mx.google.com> <1074218742.1918618.1793711762503.JavaMail.zimbra@savoirfairelinux.com> <6afa820c.01036f89.11cd8a.6ff7@mx.google.com> <1294544681.753540.1795102531174.JavaMail.zimbra@savoirfairelinux.com> <6b0cec53.bef3c80f.218fba.5e25@mx.google.com>
Subject: Re: [meta-virtualization][PATCH 1/2] image-oci: add OCI runtime
 bundle output
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="=_84f75bd7-e106-4c25-b0b0-2f42f9f0c010"
X-Mailer: Zimbra 10.1.21_GA_0426 (ZimbraWebClient - FF160 (Linux)/10.1.21_GA_0426)
X-Zimbra-Message-Verification: hash=SHA256;guid=NGIxZjc3ZTRjOWZiODZmZGFhM2JiNjM4MzFiMjYyYzMxYjEzZjg0YTBkMjNiYWY1MzQ1MjQ1MTNhMTExZWM4NQ==
Thread-Topic: image-oci: add OCI runtime bundle output
Thread-Index: FqL2sQK5LuiBP7wem+kdEUve84ri2Q==
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 09:37:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10218

--=_84f75bd7-e106-4c25-b0b0-2f42f9f0c010
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

> Agreed, that's a bug. The runtime doesn't change the rootfs owners, so
> with the mappings set the files have to be owned by the host ids. The
> fix shifts the owners through the mappings in config.json when the
> bundle is archived, so with your values root's files are 231072:231072
> and a uid 1000 file is 232072. A file owned by an id outside the
> mappings is now a build error rather than a file the container can't
> use.

> It's on master-next now as "image-oci: own the bundle rootfs by the
> mapped host ids" .. let me know if it works with the ISMS container.
Hello Bruce, 

Sorry for the late reply, yes this is working ! 

Thanks, 
Tanguy, 

--=_84f75bd7-e106-4c25-b0b0-2f42f9f0c010
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><body><div style=3D"font-family: arial,helvetica,sans-serif; font-siz=
e: 12pt; color: #000000"><div data-marker=3D"__QUOTED_TEXT__"><blockquote s=
tyle=3D"border-left:2px solid #1010FF;margin-left:5px;padding-left:5px;colo=
r:#000;font-weight:normal;font-style:normal;text-decoration:none;font-famil=
y:Helvetica,Arial,sans-serif;font-size:12pt;">Agreed, that's a bug. The run=
time doesn't change the rootfs owners, so<br>with the mappings set the file=
s have to be owned by the host ids. The<br>fix shifts the owners through th=
e mappings in config.json when the<br>bundle is archived, so with your valu=
es root's files are 231072:231072<br>and a uid 1000 file is 232072. A file =
owned by an id outside the<br>mappings is now a build error rather than a f=
ile the container can't<br>use.<br><br>It's on master-next now as "image-oc=
i: own the bundle rootfs by the<br>mapped host ids" .. let me know if it wo=
rks with the ISMS container.</blockquote><div>Hello Bruce,</div><div><br></=
div><div>Sorry for the late reply, yes this is working !</div><div><br data=
-mce-bogus=3D"1"></div><div>Thanks,</div><div>Tanguy,</div><div><br></div><=
/div></div></body></html>
--=_84f75bd7-e106-4c25-b0b0-2f42f9f0c010--
