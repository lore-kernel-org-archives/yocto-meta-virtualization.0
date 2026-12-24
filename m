Received: from v5232.v57ae4e16.euw1.send.eu.mailgun.net (v5232.v57ae4e16.euw1.send.eu.mailgun.net [161.38.204.232])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12256.1798131007892358570
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 08:50:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@roosesweb.de header.s=email header.b=Odyz2Feb;
 spf=pass (domain: roosesweb.de, ip: 161.38.204.232, mailfrom: bounce+3b27b3.1f648a-meta-virtualization=lists.yoctoproject.org@roosesweb.de)
DKIM-Signature: a=rsa-sha256; v=1; c=relaxed/relaxed; d=roosesweb.de; q=dns/txt; s=email; t=1798131006; x=1798138206;
 h=Content-Type: Cc: To: To: Subject: Subject: Message-ID: Date: From: From: In-Reply-To: References: MIME-Version: Sender: Sender;
 bh=+GdDNqOjz3JIjiG81S1Ei9iWa73ESZ7SliEWuxLVnI8=;
 b=Odyz2Febs0pGELr7mfcz5GqnqsVQlcmO5DGMZ1uSDIUiJppCJ9TTvJEOa4PThhsuynsKW5i3vGy0UkvrAy29Sbpjlf1wbejsVlT45aU4ghHbeHDjAiz14IEa8iC65sBGZ0AMimkLxOTudN5G64cSKzSq8ak0l5XrW4sY6+/GQ9I=
X-Mailgun-Sid: WyI1NDY3YyIsIm1ldGEtdmlydHVhbGl6YXRpb25AbGlzdHMueW9jdG9wcm9qZWN0Lm9yZyIsIjFmNjQ4YSJd
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181]) by
 461802d5e190965813fe9bc5f3f7185633fb753b833c89a09ec3f32256905fdf with SMTP id
 6b2d4d3e3a8c1ccde17c7be9 (version=TLS1.3, cipher=TLS_AES_128_GCM_SHA256);
 Thu, 24 Dec 2026 16:50:06 GMT
X-Mailgun-Sending-Ip: 161.38.204.232
Sender: thomas@roosesweb.de
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c33b8374ceso16204571fa.3
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 08:50:06 -0800 (PST)
X-Gm-Message-State: AB4q+uFiA+GOOCTSDII1AMWHUFMuJp5m1y/BtU+ORBe6E/MUdJGQgHde
	OA3YhGMr1VOoE0JMGAQImQlbTDrSzVM+Mpec50VZkEKfky53z4kb6X1dFnsIiZJNMBLWRZzeRWY
	UW3aEexYp6wd1XwxhBAA6WHeIGqj4rwc=
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id
 a640c23a62f3a-c59ea7c064dmr655476266b.8.1798120080132; Thu, 24 Dec 2026
 05:48:00 -0800 (PST)
MIME-Version: 1.0
References: <20261224-libkrun-v1-0-ff5e7eb5fb6d@roosesweb.de> <6b2c9274.a9a8a742.c8620.8616@mx.google.com>
In-Reply-To: <6b2c9274.a9a8a742.c8620.8616@mx.google.com>
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 14:47:49 +0100
X-Gmail-Original-Message-ID: <CAAVZOXtZoZ4OOv=OyxW6NOs18em9V2CnEt-y=RXiBrDMgGxooA@mail.gmail.com>
X-Gm-Features: Aa3M54qyMxlPEz0silIIfu3ohCsxteRWxN2FuZho1f6NJeoU_XRgXpfHLEm7TVw
Message-ID: <CAAVZOXtZoZ4OOv=OyxW6NOs18em9V2CnEt-y=RXiBrDMgGxooA@mail.gmail.com>
Subject: Re: [meta-virtualization][PATCH 0/3] libkrun: run containers as small
 virtual machines
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: meta-virtualization@lists.yoctoproject.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 16:50:17 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10255

Hi Bruce,

thanks for the quick and detailed review, and for the offer to help.

> What's the elevator pitch for this ?

One option on a normal podman command, and that container has its own
kernel: rootless, no daemon, no Xen, and the images, volumes and
commands stay the same.

My use case is a desktop OS that runs AI agents. They execute code nobody
has reviewed and want to be root to install tools. A hole in the shared
kernel must not lead to the host. The host is plain Linux with KVM, so
vxn does not fit today: it needs Xen. vdkr/vpdmn run a container engine
inside a VM, here each container is a VM and the engine stays on the host.

So I see it as a KVM option next to vxn, not a replacement.

> The main problem for me is libkrunfw. It builds a second Linux kernel
> outside of linux-yocto

Agreed, and your idea works. The v2 I sent today builds no kernel outside
of linux-yocto any more:

- linux-yocto-krun is linux-yocto-tiny plus a small kernel metadata
  directory, built next to the machine kernel with KERNEL_PACKAGE_NAME.
  No patches.
- libkrunfw only wraps that kernel into the library. A variable selects
  another kernel, so linux-yocto and something custom are both possible.

I tested both ways on x86-64 with 7.2.15, rootless podman and passt:

- with libkrunfw as the wrapper
- without libkrunfw, using krun.custom_kernel and /.krun_vm.json

The second one has a catch: crun reads that file from the container
image, and the kernel path is inside the container as well. So every
image would have to carry the kernel. That is why I would keep the thin
wrapper as the default and make libkrunfw a recommendation of libkrun
only.

The series also passes on qemuarm64 (emulated) and qemux86-64 with plain
oe-core: ptests, network, volumes and exit codes, and starting a rootless
container. I have not tested it on real hardware.

One question about the kernel recipe: it is linux-yocto-krun_7.2.bb and
requires linux-yocto-tiny_7.2.bb from oe-core. Stable updates arrive by
themselves, but when oe-core removes 7.2, the recipe does not parse until
somebody moves it to the next version. No other recipe in the layer does
this. Is that fine for you, or do you prefer another way?

> the default TSI networking depends on libkrunfw's kernel patches

Right, with the stock kernel it needs krun.use_passt=1, so the crun
option now recommends passt. I do not need TSI. If somebody does, your
offer of a linux-yocto branch would be the way. The recipe can already
take such a kernel: with the patched 6.12 kernel of libkrun, set through
LIBKRUNFW_KERNEL, TSI works on both machines without passt.

> We'd be starting out on the old stable lines of both

True for the libraries: crun loads libkrun.so.1, also on its main branch.
libkrun 2.0.0 is from December 18, and the older lines still get releases
(libkrunfw 5.6.5 is from December 21). The guest kernel no longer depends
on that line, it follows linux-yocto. I would move to 2.x once crun
supports it.

> I actually see how I could use parts of libkrun to provide the KVM
> backend for vruntime

I like that. libkrun and linux-yocto-krun do not depend on crun, so they
could be the common base. If the recipes should be split differently for
that, I will change it in a v3.

> The crates .inc needs to be what update_crates generates.

Fixed in v2. CARGO_LOCK_SRC_DIR now points to the Cargo.lock of the
library, so the file is the plain output of update_crates, without the
examples.

For the costs, measured in a nested VM: "podman run ... true" takes 0.6 s
instead of 0.06 s, and an idle container uses about 40 MB on the host.


Thomas
