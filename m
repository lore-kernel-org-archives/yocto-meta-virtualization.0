Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12257.1797475722049121074
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 18:48:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IXq+i8iW;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: deepakdas.linux@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso141610a91.2
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 16 Dec 2026 18:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475721; x=1798080521; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qd1aQmf22mgOgj/a6xmrR73yy68pTZfPdXFootH283c=;
        b=IXq+i8iWwnOL3XUXIUaliV0hOtOJ0QonpEhW+9c45UQWTiv0YYK3mc7eBazLefWwnV
         fEdRQyAr8YhvJcDGTfD1ChlYCQ+jd0cjTUDWxU0iUXYQpjRH0x4JmH+fkGor1wSYLlEm
         0itr0Nv8gy+d7mi7iFb5CFcv+CtlotCrb8Bkihxnjsnp1EZ7kilFpOg5nguVeXfxakte
         EEPmMKtEjiVGYzNGwQrgm/447repkvz7h8RHbTyEyqDJqVU6dLsf6BW6WqsU9BhPbQ/2
         7cKP6DI+p8i42lG8RH32vW/ji2CF/gmfZ4uy2gq4f9uPg5TWu9VaS0oKHyfdtah0pNAQ
         susA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475721; x=1798080521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qd1aQmf22mgOgj/a6xmrR73yy68pTZfPdXFootH283c=;
        b=B3GOjO3QwnnTVvIWBjmCqlnppduliu1dRTI/C2xXjGJVa3PgDFCKbu0k+rSqAnvr7m
         EnlY5ZC4N0mXY+MYzEqArLa44VHc2IR7D0dx/84ibgjqclkBkuhYyMOkDeeGCe+heL9E
         bNEdirMT0IAhY+NKDKbXiVMI41o72XGuAlPMhhzKa6AZL8sCfBtA2b1L5LpctBdg72qD
         fcjp1XyASDbnQrxbwA7uxTQAtXajj4DQ1uF25fvZGyXmaq1S5tU+5j6kXuCArLWENwL3
         72veigaIYLAT3nHIDg1toThgaAAzKqvivvv5LBIOW+uVhgjA7M/DJS5DDDRBRo+2jh1n
         YS9A==
X-Gm-Message-State: AB4q+uGsN/ZB2bBMbETiv9TIYKQi26/qQWjQCLSQTUc8PZrLFGL/++gs
	E/N9fUGqZ++/gvz1FedhZf+wwHQb11EQqG/a76JRZ92Xoben9Yg/bfbi7nxCbQ==
X-Gm-Gg: AZFdTZd/NBxdSsYv0dmPSBtUg6V4E+swLVs9q5eZgEOnuOudUIZHefusFPrLytaBp83
	4fJ5BOo+vo9qU6PNpwx+WcVQ0epNvQfM7tfK25kCg2LHXz4DHIpjfjh3bhLrndBKoyhaUlqhBet
	nZlvSn9PBRL4We+UmjSbYtJ3Hw7UUSnLavo5my3bQanEOFhLnvzm1kijFD2QwtC9tlXSIw+GkpL
	TV9T8z0ctlIIfapkK5mBaSDE25NltdznHeXuSnPgoAntyTFQJQnhY1CupBHQfSeY/dd3nBiujZU
	rldePtKqcut28nW8ciIgBAelmguJvfa1WBZGnQJ8RqlmjaikBMcXcs9Qw5yNGiu1AkZdjrccm9p
	KuzcfBhxJmUs13Nv5TCbJyF4IRBFgxRNoHZ66M/7H1uK5otZDpMNziJTeI+fIflmFRO+kq2+ZBp
	Mf6pKZdBG/LETJt9DiyEmrhFa9BdknS3CLIy3D/gidbJ3i/zmdrNyASWlEkGxi63dlJCxJihAVP
	Im6s5hnw0OnfwaaYkHO/YjlNgA2/JkgSYmqmEoNO1pHKI7pN+ioTTg8Ud1Ybj7QvNg2LK9FqYue
	uafvKHIkzr3y9hmWKXqGOhBJkjnJCDLHy3ucnhhLArsejdIwqXqK8DDrgF3QK1oPFH+ym/Yw46S
	g06/Crbvyzg5I/r45SdMD4uM=
X-Received: by 2002:a17:90b:384b:b0:3ab:1481:69e5 with SMTP id 98e67ed59e1d1-3b96fe5b61emr253732a91.11.1797475721364;
        Wed, 16 Dec 2026 18:48:41 -0800 (PST)
Return-Path: <deepakdas.linux@gmail.com>
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm4231393a91.1.2026.12.16.18.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:48:40 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	christopher.w.clark@gmail.com,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [meta-virtualization][PATCH 0/3] Xen Dom0 support for Rockchip RK3399
Date: Thu, 17 Dec 2026 02:48:21 +0000
Message-ID: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 17 Dec 2026 02:48:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10229
Content-Type: text/plain; charset="utf-8"

This series makes xen-image-minimal a bootable Xen Dom0 image on RK3399
boards when meta-rockchip is in the layer stack.

Patch 1 backports Xen commit 641e838d1e ("xen/arm: Preserve host GIC
#interrupt-cells for Dom0") to the xen 4.21 and 4.22 recipes. RK3399's
GIC uses four interrupt cells, and without the fix Dom0 misroutes every
device interrupt. The fix is in Xen staging but not in stable-4.21 or
stable-4.22, so the patch can be dropped once the recipes move to a Xen
release that contains it.

Patch 2 adds dynamic-recipes/meta-rockchip: a raw Image kernel, no extlinux
entry, no getty on the UART that Xen owns, and a U-Boot boot script
that starts Xen and Dom0. It applies only to SoCs listed in
XEN_ROCKCHIP_SOCS (default rk3399).

Patch 3 turns on boot-time cpupools in Xen and adds hmp-unsafe=true
when XEN_ROCKCHIP_CPUPOOLS is set, so the A53 and A72 clusters can be
split between Dom0 and guests.

Tested on a FriendlyElec NanoPC-T4 with meta-rockchip master plus the
pending nanopc-t4 machine patch (meta-rockchip v2, Reviewed-by Quentin
Schulz): Xen 4.21 boots with A53/A72 cpupools, Dom0 runs linux-yocto
7.2, and a DomU boots on the A72 pool.

The board test used the series before meta-virtualization moved to the
new layer format. The ported series parses and passes
"bitbake xen-image-minimal -n" for nanopc-t4 on master as of 2026-12-09
(bitbake, oe-core, meta-oe, meta-arm, meta-yocto) with meta-rockchip and
meta-virtualization master.

Deepak Das (3):
  xen: backport fix for GIC #interrupt-cells in the Dom0 device tree
  dynamic-recipes: add Xen support for Rockchip arm64 boards
  dynamic-recipes/meta-rockchip: set up Xen for XEN_ROCKCHIP_CPUPOOLS

 conf/distro/include/meta-virt-xen.inc         |   9 ++
 dynamic-recipes/meta-rockchip/README.md       |  47 ++++++++
 .../conf/distro/include/xen-rockchip.inc      |  24 ++++
 .../files/boot.cmd.xen.in                     |  30 +++++
 .../xen-rockchip-u-boot-scr.bb                | 108 ++++++++++++++++++
 .../xen/files/xen-rockchip-cpupools.cfg       |   2 +
 .../recipes-extended/xen/xen_%.bbappend       |   2 +
 ...ve-host-GIC-interrupt-cells-for-Dom0.patch |  91 +++++++++++++++
 recipes-extended/xen/xen_4.21.bb              |   1 +
 recipes-extended/xen/xen_4.22.bb              |   1 +
 10 files changed, 315 insertions(+)
 create mode 100644 dynamic-recipes/meta-rockchip/README.md
 create mode 100644 dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/files/boot.cmd.xen.in
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-extended/xen/files/xen-rockchip-cpupools.cfg
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-extended/xen/xen_%.bbappend
 create mode 100644 recipes-extended/xen/files/0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch

-- 
2.43.0

