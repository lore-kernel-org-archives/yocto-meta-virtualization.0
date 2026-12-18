Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [208.88.110.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7055.1797585466725188019
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 01:17:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@savoirfairelinux.com header.s=DFC430D2-D198-11EC-948E-34200CB392D2 header.b=ENRdi3Ya;
 spf=pass (domain: savoirfairelinux.com, ip: 208.88.110.44, mailfrom: tanguy.raufflet@savoirfairelinux.com)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 56B5A3D815FF;
	Fri, 18 Dec 2026 04:17:45 -0500 (EST)
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10032)
 with ESMTP id l56slip6jivZ; Fri, 18 Dec 2026 04:17:44 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 97B3E3D817C5;
	Fri, 18 Dec 2026 04:17:44 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.10.3 mail.savoirfairelinux.com 97B3E3D817C5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=savoirfairelinux.com; s=DFC430D2-D198-11EC-948E-34200CB392D2;
	t=1797585464; bh=6gAr6aHJ/fB07xL4SjQNMjhP7DljpEAlqoFy9r6Sims=;
	h=Date:From:To:Message-ID:MIME-Version;
	b=ENRdi3YaQrXx+RqAmwRnqGYJ2tBfIxtPZOa3UOCbJDSlQD9kpc3l5WF2pBJkpODbt
	 O2QImPMI1XDgpBMqaMoQivOvmLLXJ0xoG/wImsR05RXX5CozNAhoLDHpkRLHx/XTMJ
	 ZqB/ILBmWyH+BqseQEnxM0t5i8XSJDCjPhAz0gukSMVzOD8GX99g3Wr38OlIRe3tjW
	 tKeK/AWth0KYto8N/K2R1ExFUMw8nUQYgG1qNNbwp+gh8bvBHZyxY4qvi2mdy0XbO9
	 SWvtcbkWRWFP5aJgaP4WZxe2gF9WAQor1yT+eFudoyvEuhRGeSulR7xtoMhiQMx9A9
	 bxUdfoTFArc+A==
X-Virus-Scanned: amavis at mail.savoirfairelinux.com
Received: from mail.savoirfairelinux.com ([127.0.0.1])
 by localhost (mail.savoirfairelinux.com [127.0.0.1]) (amavis, port 10026)
 with ESMTP id bz3sEZx_ZBzt; Fri, 18 Dec 2026 04:17:44 -0500 (EST)
Received: from mail.savoirfairelinux.com (mail.savoirfairelinux.com [192.168.48.237])
	by mail.savoirfairelinux.com (Postfix) with ESMTP id 5109D3D8166B;
	Fri, 18 Dec 2026 04:17:44 -0500 (EST)
Date: Fri, 18 Dec 2026 04:17:44 -0500 (EST)
From: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
To: meta-virtualization <meta-virtualization@lists.yoctoproject.org>
Cc: Bruce Ashfield <bruce.ashfield@gmail.com>
Message-ID: <502420093.1728325.1797585464299.JavaMail.zimbra@savoirfairelinux.com>
Subject: [meta-virtualization] image-oci: ownership lost for non-root files
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mailer: Zimbra 10.1.21_GA_0426 (ZimbraWebClient - FF162 (Linux)/10.1.21_GA_0426)
X-Zimbra-Message-Verification: hash=SHA256;guid=NjBiOTcyNzNjYmJkOTc5NjA0NTc0Y2MxYzg3MGU0MWEyOWRiMGNjYmE1MjBlNDY4ODk0ZTBkNDUxZWE4NjU1YQ==
Thread-Index: 7ylE9STkvdmKfDiMTe5P8aOncFYShg==
Thread-Topic: image-oci: ownership lost for non-root files
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 09:17:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10234

Hello,

I have noticed that files intended to have non-root UIDs/GIDs can end up
with incorrect ownership in OCI images built with meta-virtualization.

The image generation flow copies the rootfs into a working bundle with
`cp -a --no-preserve=ownership`. Pseudo tracks ownership separately, but
umoci is an external Go program that bypasses pseudo's syscall
interposition. As a result, `umoci repack` cannot read ownership data
held only in pseudo's database, and the OCI layer can contain incorrect
owners.

The Yocto flow runs umoci's unpack and repack operations in rootless
mode. In this mode, umoci cannot always set the container's UID/GID as
the host file owner, so it uses the `user.rootlesscontainers` xattr to
record ownership for repacking. I have also observed cases where writing
this xattr fails, for example with read-only files, and the failure
appears to be ignored. In those cases, the resulting image uses the
default ownership (root:root) instead.

I have a local workaround for one specific case: a single-layer OCI
image without a base image. It archives the rootfs under pseudo and
adds it directly as a layer with `umoci raw add-layer`, rather than
unpacking, copying and repacking it. However, this workaround does not
cover multiple-layer OCI images. Handling these cases would likely
require to define a dedicated mechanism to re-inject pseudo ownership
into each layer.

Regards,
Tanguy
