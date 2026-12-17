Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12258.1797475724340902084
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 18:48:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AznUYPzl;
 spf=pass (domain: gmail.com, ip: 209.85.216.53, mailfrom: deepakdas.linux@gmail.com)
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so158111a91.0
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 16 Dec 2026 18:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475724; x=1798080524; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fu4PvoimShAjfcD7yMFyL/8uxYIDS8PovnmCXcRVoys=;
        b=AznUYPzlmC8H/SU8Ebd8PsvUZ6hn12YAk2LtsFY+lquJUsJvEpOPKGp5Ri4FDSaW8n
         nlKN3YZznBLtjAg7UF+YZAOLS22wmDZAPxVXL6AfsFNniC0/OgmKE5/BJqsD5zm5RCDX
         b1Kp5VLjdqmYQMLLHKeLcf/GsGtwF+HsLIT/GFBeujampXpIk0h4cZbVonNfD5gp5TYv
         B1iSLaP8A6IIGYbDDUN0rHd0UPcXdgnr7HFbr+wEQM3VJYEyzsP4E5Xl76RO0YE7SYIs
         HPilgZqyx52jj5CxNRyhYnabUVISvwSoWtvwU5cvRVW9G2nidarzD+yySa1Z6kU1JBaq
         o/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475724; x=1798080524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fu4PvoimShAjfcD7yMFyL/8uxYIDS8PovnmCXcRVoys=;
        b=D6qMq2g0uGmToQSPPAPEGar13E2DNOFu2IMUzAAyTiKMvCZYFjatKPXU4SMAXIigIG
         Wef+fSKB6X9SgP3y0c9GfWoVGT/0vJko1sQuzxBmbWa1xIzWraoobpGBFDFaHWsoDv7e
         EToel+dDTJt5pKDmvuViNOzPPnsRhKwYyh1Kt4wGYfFlIagrjSe7MKCrYuMte23QuOOe
         pEacTZMyoKlMa50pQyQi73uT6yvhQJs0/BqTU6hs0VkNHn1IibSxPbjMzKVquVbDljMe
         3oAcNUs7KYX1ZxmIlluOLC411+/ktAKMTtn7pc1ayLM35CqmpaxNg19REd0n1tW6o1d2
         JcgQ==
X-Gm-Message-State: AB4q+uFdjYSD7Sp5Hu+V0pzx2S9kRJtlVvrxcX+tii1Iiz4Kirt/ci2t
	+EGsJyDyyoH6/Xrljb1erSYkTsgI1ouFHbPbpFcOIhIZI4b+nn5Uxsikj3rUQgBG
X-Gm-Gg: AZFdTZcg/rhA+ImevHqgxZ4C6TsuSv9dzuvn27mnAWvnLMXDih7zBlWfDXXy2PTXYg6
	XtZ5OQl4rp5LaR2yAla0gf7uY7Nc9kdNm3DA3sKHVk4RKx6KmQjhda5PUubjG9mcgHRDPEcXJP1
	0gwk+/lj1y4DbkgLmXKlmlOGekrfPLc87lBJsHMfE2kEgnuZlMng1Grn19FFUYb2BwJd+hcXH/I
	AZeZijqRX98gpob1z5hgPQw/c5fTSuNStbhtvXuPPw+A8FdMF1XXxhJbtHX1h7ujXCzOuecEOPN
	nuAqNy6c6KFd93e1IeJyI9skvZjzQtcvWtMXMhSDmFrAExzi4La/FLEXmagAQ/2XGylPjdIIyPc
	30CgFB64W9XEuCm1W9LM7MXpu8H79jYGQzEdGD2tv4K5iNiWOhwg8mcvQfL51F63nCwBqKqu6cN
	vAhyggtyflhrqMf6fZClRJFhwnfMBpiGWyjJ5GCmCTo1TDQhlN+Iv4VP5lwziDvWve9iNtE2qrP
	jC+lI+eawZy+tBpBXFAGhNMHrJmxUgaSPoPPiq0NBsWzKIyHDdNQUz6KBxF80w4OzSN5BDtq04O
	8mGFpDH2DSyrxhnS4ThaWv9V9Jp5CAQ+sY1wlBZv9gLa0+K+nJyPOGZJzWnQuutQ6tMd8Cf2rDN
	+wQ==
X-Received: by 2002:a17:90b:524a:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3b9701faf8amr265270a91.31.1797475723590;
        Wed, 16 Dec 2026 18:48:43 -0800 (PST)
Return-Path: <deepakdas.linux@gmail.com>
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm4231393a91.1.2026.12.16.18.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:48:43 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	christopher.w.clark@gmail.com,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [meta-virtualization][PATCH 1/3] xen: backport fix for GIC #interrupt-cells in the Dom0 device tree
Date: Thu, 17 Dec 2026 02:48:22 +0000
Message-ID: <20261217024824.3737283-2-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
References: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 17 Dec 2026 02:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10230
Content-Type: text/plain; charset="utf-8"

On SoCs whose GIC node has #interrupt-cells = <4>, such as the Rockchip
RK3399, Xen 4.21 and 4.22 give Dom0 a GIC node with 3 interrupt cells
while the device interrupt specifiers copied from the host keep 4
cells, so Dom0 misroutes every device interrupt.

Backport Xen commit 641e838d1e ("xen/arm: Preserve host GIC
#interrupt-cells for Dom0") to the xen 4.21 and 4.22 recipes. The fix
was committed to Xen staging on 2026-11-17 and is not in stable-4.21 or
stable-4.22. xen-git is not changed. Drop this patch once the recipes
move to a Xen release that contains the fix.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 ...ve-host-GIC-interrupt-cells-for-Dom0.patch | 91 +++++++++++++++++++
 recipes-extended/xen/xen_4.21.bb              |  1 +
 recipes-extended/xen/xen_4.22.bb              |  1 +
 3 files changed, 93 insertions(+)
 create mode 100644 recipes-extended/xen/files/0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch

diff --git a/recipes-extended/xen/files/0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch b/recipes-extended/xen/files/0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch
new file mode 100644
index 00000000..a262d651
--- /dev/null
+++ b/recipes-extended/xen/files/0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch
@@ -0,0 +1,91 @@
+From 641e838d1e36006a731a0875a50bf9a5f4729273 Mon Sep 17 00:00:00 2001
+From: Kuan-Wei Chiu <visitorckw@gmail.com>
+Date: Tue, 17 Nov 2026 07:39:04 +0000
+Subject: [PATCH] xen/arm: Preserve host GIC #interrupt-cells for Dom0
+
+Xen copies device interrupt properties from the host device tree to
+Dom0, but hardcodes #interrupt-cells to 3 in make_gic_node() and
+fdt_property_interrupts(). On GICv3 platforms where the host uses 4
+cells, Dom0 parses the copied specifiers as 3 cells each and fails to
+set up device interrupts.
+
+Propagate #interrupt-cells from the host GIC node in make_gic_node()
+and pad Dom0 interrupt specifiers with trailing zero cells in
+fdt_property_interrupts().
+
+Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
+Reviewed-by: Michal Orzel <michal.orzel@amd.com>
+Upstream-Status: Backport [https://xenbits.xen.org/gitweb/?p=xen.git;a=commit;h=641e838d1e36006a731a0875a50bf9a5f4729273]
+---
+ xen/arch/arm/domain_build.c | 40 ++++++++++++++++++++++++++++++++++---
+ 1 file changed, 37 insertions(+), 3 deletions(-)
+
+diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
+index 3c4b68fbe4..eb7d1c45c1 100644
+--- a/xen/arch/arm/domain_build.c
++++ b/xen/arch/arm/domain_build.c
+@@ -634,12 +634,39 @@ static int __init fdt_property_interrupts(const struct kernel_info *kinfo,
+                                           unsigned int num_irq)
+ {
+     int res;
++    uint32_t intrcells = ARRAY_SIZE(intr[0]);
++    void *val;
++    unsigned int i, stride;
+ 
+-    res = fdt_property(kinfo->fdt, "interrupts",
+-                       intr, sizeof(intr[0]) * num_irq);
++    /*
++     * Only the hardware domain preserves the host GIC's #interrupt-cells,
++     * since its device interrupt properties are copied from the host DT;
++     * domUs always use a 3-cell virtual GIC. Any extra cells beyond the
++     * 3-cell specifier, such as the GICv3 PPI affinity partition, are
++     * zero-padded.
++     */
++    if ( is_hardware_domain(kinfo->bd.d) )
++    {
++        const struct dt_device_node *gic = dt_interrupt_controller;
++
++        if ( !dt_property_read_u32(gic, "#interrupt-cells", &intrcells) )
++            return -FDT_ERR_XEN(ENOENT);
++
++        if ( intrcells < ARRAY_SIZE(intr[0]) )
++            return -FDT_ERR_XEN(ERANGE);
++    }
++
++    stride = intrcells * sizeof(intr[0][0]);
++    res = fdt_property_placeholder(kinfo->fdt, "interrupts",
++                                   stride * num_irq, &val);
+     if ( res )
+         return res;
+ 
++    memset(val, 0, stride * num_irq);
++
++    for ( i = 0; i < num_irq; i++ )
++        memcpy((uint8_t *)val + i * stride, intr[i], sizeof(intr[0]));
++
+     res = fdt_property_cell(kinfo->fdt, "interrupt-parent",
+                             kinfo->phandle_intc);
+ 
+@@ -1373,6 +1400,7 @@ static int __init make_gic_node(const struct domain *d, void *fdt,
+     int res = 0;
+     const void *addrcells, *sizecells;
+     u32 addrcells_len, sizecells_len;
++    uint32_t intrcells;
+     const char *name;
+ 
+     /*
+@@ -1423,7 +1451,13 @@ static int __init make_gic_node(const struct domain *d, void *fdt,
+             return res;
+     }
+ 
+-    res = fdt_property_cell(fdt, "#interrupt-cells", 3);
++    if ( !dt_property_read_u32(gic, "#interrupt-cells", &intrcells) )
++        return -FDT_ERR_XEN(ENOENT);
++
++    if ( intrcells < 3 )
++        return -FDT_ERR_XEN(ERANGE);
++
++    res = fdt_property_cell(fdt, "#interrupt-cells", intrcells);
+     if ( res )
+         return res;
+ 
diff --git a/recipes-extended/xen/xen_4.21.bb b/recipes-extended/xen/xen_4.21.bb
index 923b2d9e..41e3b84e 100644
--- a/recipes-extended/xen/xen_4.21.bb
+++ b/recipes-extended/xen/xen_4.21.bb
@@ -10,6 +10,7 @@ SRC_URI = " \
     file://0001-efi-boot-warn-instead-of-fatal-exit-for-unverified-kernel.patch \
     file://0001-x86-hyperv-disable-hypercall-assisted-TLB-flush.patch \
     file://0001-x86-io_apic-don-t-panic-on-missing-legacy-timer-under.patch \
+    file://0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch \
     file://hyperv-guest.cfg \
     "
 
diff --git a/recipes-extended/xen/xen_4.22.bb b/recipes-extended/xen/xen_4.22.bb
index e3f1cdf4..06869d7e 100644
--- a/recipes-extended/xen/xen_4.22.bb
+++ b/recipes-extended/xen/xen_4.22.bb
@@ -10,6 +10,7 @@ SRC_URI = " \
     file://0001-efi-boot-warn-instead-of-fatal-exit-for-unverified-kernel.patch \
     file://0001-x86-hyperv-disable-hypercall-assisted-TLB-flush.patch \
     file://0001-x86-io_apic-don-t-panic-on-missing-legacy-timer-under.patch \
+    file://0001-xen-arm-Preserve-host-GIC-interrupt-cells-for-Dom0.patch \
     file://hyperv-guest.cfg \
     "
 
-- 
2.43.0

