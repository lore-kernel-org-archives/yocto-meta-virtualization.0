Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12261.1797475729502277603
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 18:48:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K8tRI6eE;
 spf=pass (domain: gmail.com, ip: 209.85.216.41, mailfrom: deepakdas.linux@gmail.com)
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso114945a91.0
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 16 Dec 2026 18:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475729; x=1798080529; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ybZ+uelZ5n4WO6H3QLUm9Wg32TYaEfPz3/LtCzfgFfs=;
        b=K8tRI6eESk+HJamwVs9UpzXTAHfQnP7DKdIij8G4tfBVtpZP4UAGUFILYUr5sHsKN2
         J/ZCeV6+2ZL1drxb9AFV9Z2+XYd8LtEogx/zOBMVxdon/iNkexp27FY8YwvCSixKITW+
         FESjjQ3X7Vba01WFFvhZisCHkEp2BOHuPTsaH+GYeUOG+jHNZkvVci2chKPsmsCEzTcV
         uwfPjwJctbbR2LB7d3ngdToHlXuPU0PsVnLgTJh5g6eKfa6ZhPO1GYHKmODRFFeAcbUz
         0Fi5VO/2i+88oa46ib+0+qpBbnCEiQYMfVejqBRuulxIenRYVo1Edg2QOjV7Xwkkaxxf
         wZ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475729; x=1798080529;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ybZ+uelZ5n4WO6H3QLUm9Wg32TYaEfPz3/LtCzfgFfs=;
        b=q0Ioit/JlExG++LXp9NCd3Bdu0/NngRLcnWKTWmc97E5fJfq9KyfSRX/gcEYgQanbr
         +0AVaWG3X7F64VWfEXj8w81VB4SmvuSOvJjIT9jv4bdw3LiJb5nVKndJiK8mEsvTS4c/
         VNGculAnnGHXDD/kMKVL0wBU92pVaTCk4b52EeQFla3m7iNozbCtUzGOqOij5CF5TAAc
         lzwSnrLPf+zxOSTgZLhPmE4w+ju+WF8lV4nuiiAcS03eisJ9OSlnKPchO4FINpGr4Phw
         G1IvRZoE0iWiA7XDrGkC5h6Gy4JY+XS9PUEoe+6VLG9AvdDcnJ6BL8Mggv6xy0Y/equa
         e9LQ==
X-Gm-Message-State: AB4q+uE2OSS1xgy3ybhFIofr0XRu2DnqaHg+PmRxJN2oTAnuvtFY0WA6
	lD2PKSlnVZL2tXiIQHUyTC3ljeKIz8+nzU3O1H5TS9EnCxCt8EESPfdB2lvPdcTn
X-Gm-Gg: AZFdTZcQR430SnWszIUShv4b26vPz/1leXBE4np96kbBl2V+fCEv4McH/VNzKVyFOK6
	nZYLmsihGopscBrqCvuPnVNtJ22hTs2Fw4gcphLmAQd939YvGvjfavxB6DIF58zt1VwxwLMp7nQ
	wOZnPVDSrTXR6XtX/SScEMXK4uahVmL9sXLhxJr/UebLlPcw7hC1QYiuJIiwe1cfJBxpuEK6xBj
	szzxbOqk41v4YNurebhyqKdYYegQRttorSVm8boAYM6B/rhiUV4i/33lo+lZMB8MAavHhbvaj19
	lI3GsYxAfmQG6g/zgS8+XqnaQHDtx21dGAYsfsYmhpafZjR/0/W7NXEePJpziJDOxxhuM499y1t
	5Nau6nR/HUBCdjSB1D2uMFu9738r7vbr3Nie/gSNUec1OVOaf4L4YnyTFcDYmR+gAbI96AyZp8E
	wO/2fdhGdZgvJ7icv+oU4wcmFXYRI/UEeEFAoyA64mXbAFBiHZTabr2sYrBxDqkitEQHnYcaYdP
	Q0Wq34uLDneDBlX7RUMIyGVGjdeQjHn+sg+0LHKqJte4El7hE1MxCubBsOyXWbzrbHVnNXhS51t
	1lS/5Z3xxWGCxBQiWeEwU+vo/DH8M9e8JGzhW8uU35G9PJTAiS06JwwiLTolW+bVrjsCPmdqzo0
	g3w==
X-Received: by 2002:a17:90b:4a4a:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b96fe84820mr260990a91.5.1797475728860;
        Wed, 16 Dec 2026 18:48:48 -0800 (PST)
Return-Path: <deepakdas.linux@gmail.com>
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm4231393a91.1.2026.12.16.18.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:48:48 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	christopher.w.clark@gmail.com,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [meta-virtualization][PATCH 3/3] dynamic-recipes/meta-rockchip: set up Xen for XEN_ROCKCHIP_CPUPOOLS
Date: Thu, 17 Dec 2026 02:48:24 +0000
Message-ID: <20261217024824.3737283-4-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
References: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 17 Dec 2026 02:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10232
Content-Type: text/plain; charset="utf-8"

Boot-time cpupools need CONFIG_BOOT_TIME_CPUPOOLS in Xen, and on
big.LITTLE SoCs such as RK3399 they need hmp-unsafe=true so that Xen
brings up both core types. When XEN_ROCKCHIP_CPUPOOLS is set, add a
config fragment to the xen recipe that enables boot-time cpupools and
the credit2 scheduler, and add hmp-unsafe=true to the Xen command line.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 dynamic-recipes/meta-rockchip/README.md                       | 4 ++--
 .../xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb        | 4 ++--
 .../recipes-extended/xen/files/xen-rockchip-cpupools.cfg      | 2 ++
 .../meta-rockchip/recipes-extended/xen/xen_%.bbappend         | 2 ++
 4 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-extended/xen/files/xen-rockchip-cpupools.cfg
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-extended/xen/xen_%.bbappend

diff --git a/dynamic-recipes/meta-rockchip/README.md b/dynamic-recipes/meta-rockchip/README.md
index 48d1e65e..28d3ab29 100644
--- a/dynamic-recipes/meta-rockchip/README.md
+++ b/dynamic-recipes/meta-rockchip/README.md
@@ -30,10 +30,10 @@ To leave it out, also set `RK_KERNEL_FITIMAGE = "False"` in local.conf.
 |---|---|---|
 | `XEN_ROCKCHIP_DOM0_MEM` | `1024M` | Xen `dom0_mem=` |
 | `XEN_ROCKCHIP_DTUART` | `serial2` | Xen console UART alias |
-| `XEN_ROCKCHIP_XEN_EXTRA_ARGS` | empty | more Xen options, such as `hmp-unsafe=true dom0_max_vcpus=4 dom0_vcpus_pin` |
+| `XEN_ROCKCHIP_XEN_EXTRA_ARGS` | empty | more Xen options, such as `dom0_max_vcpus=4 dom0_vcpus_pin` |
 | `XEN_ROCKCHIP_DOM0_ROOT` | `${UBOOT_EXTLINUX_ROOT}` | Dom0 `root=` |
 | `XEN_ROCKCHIP_DOM0_EXTRA_ARGS` | empty | more Dom0 kernel options |
-| `XEN_ROCKCHIP_CPUPOOLS` | empty | boot-time cpupools, see the recipe |
+| `XEN_ROCKCHIP_CPUPOOLS` | empty | boot-time cpupools, see the recipe; also adds `hmp-unsafe=true` and builds Xen with `CONFIG_BOOT_TIME_CPUPOOLS` and credit2 |
 
 ## Notes
 
diff --git a/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
index b4b8a5aa..c130d989 100644
--- a/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
+++ b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
@@ -30,7 +30,7 @@ XEN_ROCKCHIP_DOM0_ADDR ??= "0x0a000000"
 XEN_ROCKCHIP_DTUART ??= "serial2"
 XEN_ROCKCHIP_DOM0_MEM ??= "1024M"
 XEN_ROCKCHIP_XEN_EXTRA_ARGS ??= ""
-XEN_ROCKCHIP_XEN_BOOTARGS ??= "console=dtuart dtuart=${XEN_ROCKCHIP_DTUART} dom0_mem=${XEN_ROCKCHIP_DOM0_MEM} ${XEN_ROCKCHIP_XEN_EXTRA_ARGS}"
+XEN_ROCKCHIP_XEN_BOOTARGS ??= "console=dtuart dtuart=${XEN_ROCKCHIP_DTUART} dom0_mem=${XEN_ROCKCHIP_DOM0_MEM} ${@'hmp-unsafe=true' if d.getVar('XEN_ROCKCHIP_CPUPOOLS') else ''} ${XEN_ROCKCHIP_XEN_EXTRA_ARGS}"
 
 # Dom0 Linux command line. clk_ignore_unused stops Dom0 from gating the
 # console UART clocks: Xen owns that UART and hides its node from Dom0.
@@ -38,7 +38,7 @@ XEN_ROCKCHIP_DOM0_ROOT ??= "${@d.getVar('UBOOT_EXTLINUX_ROOT') or 'root=PARTLABE
 XEN_ROCKCHIP_DOM0_EXTRA_ARGS ??= ""
 XEN_ROCKCHIP_DOM0_BOOTARGS ??= "console=hvc0 earlycon=xenboot clk_ignore_unused ${XEN_ROCKCHIP_DOM0_ROOT} rootwait rw ${XEN_ROCKCHIP_DOM0_EXTRA_ARGS}"
 
-# Optional boot-time cpupools (Xen needs CONFIG_BOOT_TIME_CPUPOOLS=y), as a
+# Optional boot-time cpupools, as a
 # space-separated list of <name>:<scheduler>:<cpu node path>[,<cpu node path>...]
 # The pool holding the boot CPU becomes Pool-0, where Dom0 runs. Example for a
 # RK3399 with the A53s for Dom0 and the A72s for guests:
diff --git a/dynamic-recipes/meta-rockchip/recipes-extended/xen/files/xen-rockchip-cpupools.cfg b/dynamic-recipes/meta-rockchip/recipes-extended/xen/files/xen-rockchip-cpupools.cfg
new file mode 100644
index 00000000..aa44b891
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/recipes-extended/xen/files/xen-rockchip-cpupools.cfg
@@ -0,0 +1,2 @@
+CONFIG_BOOT_TIME_CPUPOOLS=y
+CONFIG_SCHED_CREDIT2=y
diff --git a/dynamic-recipes/meta-rockchip/recipes-extended/xen/xen_%.bbappend b/dynamic-recipes/meta-rockchip/recipes-extended/xen/xen_%.bbappend
new file mode 100644
index 00000000..d41d3bf9
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/recipes-extended/xen/xen_%.bbappend
@@ -0,0 +1,2 @@
+FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
+SRC_URI += "${@'file://xen-rockchip-cpupools.cfg' if d.getVar('XEN_ROCKCHIP_CPUPOOLS') else ''}"
-- 
2.43.0

