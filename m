Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8543.1798118189331574658
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 05:16:29 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.43, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so18072325e9.2
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 05:16:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118188; x=1798722988;
        h=to:content-transfer-encoding:content-type:mime-version:message-id
         :date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fv32RSZI9ckJDgPYz91I/ZkzbpT/VHRuzmDJmwNxgug=;
        b=O1FCfI5ryIa9WsKHmoh3OJ4Cgr6E3w9jA/uBQFlpXraNQoG//szYaWsA5dmwnVu8z1
         SK1twt5s/CsaSSqDJn1SKZeC2iq/h1Z2XPZQcZRWSWWxHhk3WMpdvaAJNsPWBFvgrBNl
         IgtF5lezj7JQFungMbpsIdhLn0g3ICY2nxmEFoo+iELaOFGIIP+BEaBY1lytVVlREIMg
         /umz+9hBMwS6zXBTlmO2cOsXekPOWwmW6sXbUFvMQdLL37NWmWcPplMba+7atC9fb3g5
         XadUjEsOUciIJGU5YBDeTTtjqImfGGtDXQkCrhXyisq3tCZuDKWWGKe8ITNnvG8nLhHy
         K+CQ==
X-Gm-Message-State: AB4q+uGLOoKt541ILFILubOtnSuojwkg+Fe4mXp00l7OsMGvEVAHPJxl
	/f0BmQ+9Xetb9okPU4C0pdlLxUMkt6SZr902KJNoybah+CtgSQKBbzYmohaHwTOTfsc=
X-Gm-Gg: AZFdTZdF6w0WoJobWz1zi7LpJFtAotljF+vI97r2i2+jnLf/sZVncLu28rrnSYDIgli
	ZKWu1LWVmaDZndU/gBWGfFLEvdOvvXTDD+yyfrtmEMlcYd06OQnZNoWkL5t0bPfd8N+KkbPeTNC
	j/i5+GLqYAsrmD/fgE01tbeYUW0ZHiJ5P8j12AjNdBAJf6yVLZ2FYllRv2lbZrc2qpdqeVwNENe
	Cm+O3qRzBRYLJ5rusUlRwfzlYBze6ABX6ZHR1q8YG/uYnzY2nR+q8I9+9tqQ5ZNNqENBKIR0Fy9
	nT2mH45LlZ2byvdbG7Af4CmaTm+7XEnAFaxxr80Z+MLopHnNujyce5lJmwNrqHeXDn44S7ObsXt
	H2AzFYaYXJdB8F0bdBej9eu4Qj+AVDS732TnawAyzvwBFAgegHt6oMaqNbprp3AyukUzFoCLCIc
	D8/9smtep6SUCRvN9wzfqMJnof3trQ4CJtP3VfkkadaIAUTSG/3EzAdXjFyQcSSVt1D3HFpxOYE
	ugB/gYyNeJ4Jkrvi1jZlFBrsY5FmqsZ+fWzIFbeAwYb6Iqq90BLxTHj26TZ9zoKQkHIMImgthuz
	hX8bUYVfpqansD6g7lV9PglACy7xDWRf+dIFIdZsolg8bbcLwrxCKeA4lkQ/KHNMTFzeHvijuO7
	OKZkt4GUDAakf4wTQJhtY0+U9MzEw39FPGkVylh1GaVwuOdmRHVTbgFVpUQ8O+TyBh6fmKg==
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr148582985e9.32.1798118187578;
        Thu, 24 Dec 2026 05:16:27 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm383697465e9.1.2026.12.24.05.16.27
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:27 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Subject: [meta-virtualization PATCH RESEND v2 0/4] libkrun: run containers
 as small virtual machines
Date: Thu, 24 Dec 2026 14:16:26 +0100
Message-Id: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
To: meta-virtualization@lists.yoctoproject.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118187; l=3273;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=CGL0U/FaEI6YEe4Lbb2XQl4H5FNZP2+aAMst4+Qavfc=;
 b=lwJVD/AYlZS0Q0djmD7IP75oxMiMY9UxGV6rYvkixHLyO++Wyx2YttaS5ev/5xuNHPL7mbwae
 THvFZ3mjrZYAc8nGxC66hkBF0+LpD/yN+Tfsno6DOVW29ioTmGmBVrF
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 13:16:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10250

The use case is to run code that nobody has reviewed, for example from AI
agents: a hole in the kernel of the host must not be enough to get out of the
container.

This series lets crun run each container in a small virtual machine with its
own kernel (krun). It is one option on a normal podman command: rootless, with
no daemon and no Xen, and images, volumes and commands stay the same. It is
for hosts that run plain Linux with KVM, as an option next to vxn.

- linux-yocto-krun: the guest kernel, linux-yocto-tiny with its own metadata
- libkrunfw: puts this kernel, or another one, into a shared library
- libkrun: the virtual machine monitor, also a library
- crun: a PACKAGECONFIG to use them, off by default

To try it, enable the option, install podman and crun, and run:

  podman run --rm -it --runtime krun --annotation krun.use_passt=1 alpine uname -r

The user needs access to /dev/kvm. Without krun.use_passt=1, crun uses TSI for
the network, which needs a guest kernel with the patches of libkrun.

crun loads libkrun.so.1, and libkrun 1.x loads libkrunfw.so.5. crun does not
support libkrun 2 yet, which was released on December 18. The update has to wait
for crun.

Tested in QEMU on qemux86-64 (nested KVM) and qemuarm64 (emulated), with plain
oe-core: the ptests of libkrun and libkrunfw, containers with network, volumes
and exit codes as root, and the start of a container as a normal user. The same
tests pass on both machines with the patched 6.12 kernel of libkrun, selected
with LIBKRUNFW_KERNEL, and TSI instead of passt. On x86-64 a kernel file instead of
libkrunfw works too. Real hardware is not tested.

Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
Changes in v2:
- Build the guest kernel from linux-yocto, with the new recipe linux-yocto-krun
- libkrunfw no longer builds a kernel, the kernel recipe can be selected
- libkrun only recommends libkrunfw, a kernel file works without it
- crun recommends passt
- libkrun-crates.inc is the unchanged output of update_crates
- Drop riscv64, it is not tested
- Link to v1: https://patch.msgid.link/20261224-libkrun-v1-0-ff5e7eb5fb6d@roosesweb.de

---
Thomas Roos (4):
      linux-yocto-krun: add recipe
      libkrunfw: add recipe
      libkrun: add recipe
      crun: add PACKAGECONFIG for krun

 recipes-containers/crun/crun_git.bb                |   3 +
 recipes-containers/libkrun/libkrun-crates.inc      | 394 +++++++++++++++++++++
 recipes-containers/libkrun/libkrun_1.19.8.bb       |  57 +++
 recipes-containers/libkrunfw/files/run-ptest       |   3 +
 .../libkrunfw/files/test-libkrunfw.c               |  45 +++
 recipes-containers/libkrunfw/libkrunfw_5.6.5.bb    |  61 ++++
 .../krun-kmeta/bsp/krun/krun-arm64-tiny.scc        |   8 +
 .../krun-kmeta/bsp/krun/krun-x86-tiny.scc          |   9 +
 .../krun-kmeta/bsp/krun/krun-x86.cfg               |  12 +
 .../linux-yocto-krun/krun-kmeta/bsp/krun/krun.cfg  | 120 +++++++
 recipes-kernel/linux/linux-yocto-krun_7.2.bb       |  29 ++
 11 files changed, 741 insertions(+)
---
base-commit: 7195b76ca5420c47bbeed5b99174c58c5951a0e2
change-id: 20261224-libkrun-a69799bfd030

Best regards,
--
Thomas Roos <thomas@roosesweb.de>
-- 
Thomas Roos <thomas@roosesweb.de>

