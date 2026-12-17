Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12407.1797475726634481324
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 18:48:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ej3x0o8B;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: deepakdas.linux@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so93673a12.3
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 16 Dec 2026 18:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475726; x=1798080526; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pPYTDE3ht2IPWhxnmaRH1Ii2fCfEcNTGleP7LX9EK0Y=;
        b=ej3x0o8BvKTkBVNUqv27SKBKexjWWSyItv7yPn5xefzMira7Yy+zVdYwCtPToCezRq
         e3IJ0DSdUvdAwqH0WAJB990tyzTbguC3SwRimcK3y8MBD+4XwM+Y+bz53nmAA/fLfxPR
         EvjiTDT/0S0+jAchmPuaHxO0R9gAbkiLETW9X/Ucc++4FFnksCAr5b5aNEpyzCjhnDOZ
         i9DfmPuoV7+wQcHCmygkU5zcMGpH218ED21DpJGxHyES1HUOianFwtRYNjxgV6r2tgIS
         X+i3+nLNTP23nCjgqkQlCZy6wswt6xMjxAVtHV+LvwhwIj/VlUWFNrkrKAIaARSie6WY
         KixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475726; x=1798080526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pPYTDE3ht2IPWhxnmaRH1Ii2fCfEcNTGleP7LX9EK0Y=;
        b=rNmhDno5gGALSvmooZ7KJ4j5MaimA5EilMgeVqMKhHDw1Nsb4Z5rBMoso3igLh0X3y
         YHFWtHvpNE5ZKoTS4SwPG4xihYIZaOr0UEFG637d2+2Lt4UJXxphq4zRELayPVfNY4FU
         6QXy93NTzAVYmaANJfcDkeI9x+65kXhZoLwFiNlVfkgXJbv6hUbcyFq5h41+Z1kqCoHJ
         XIy143cm7H+TPveslICxs8BwpxQzWnXB8zwy+Ii0JOhsHWBJieRqkfclYc9DexNtTCrk
         VaUQFnqRpNv1BB8tcPoDs4IebaXw4UXLGpFHsFvSDDQ1m5FXWON4uSOUm4Y50K3JcClf
         noRg==
X-Gm-Message-State: AB4q+uEkhZbF37C/SsFjoeM5NjB0E7P1Q2UW8oiFKKLZ39DK4J6MluDa
	eYlNPMYHZGqALZtjXpXlrlcCZk6ytukRb5G4Q2xw7eEmDW6cy1+IJg75VFH5qRCs
X-Gm-Gg: AZFdTZff9y3BVXw23zFbfssenPZ8V8/TDY+AiCRGCrhulxsiQsKkcIg5mQGzBhWLULh
	YsqWWeFl70ZzpZOCQ1UsWceb5rt8Lo4IeGSBrMO51+XYe4Ruva7MivzKZpACChGUxRCaVJOEB83
	4w+7VzsH7GV9VRKVvL26uDpVKf5+9N89MlcnqpbVTacDGDaLW28FbBOCz7eJAKmaIlM1cpOA/Nz
	Mp3H4CrAyqWb5KIiT4hC7rISHe6GLG9b8+iWKBNxVSV09Cxctc+yG/J2vCEak9bmiFA0iivq4VQ
	DdqKk8jiaM/x22pOdVmDmNsWnzgdxBKszuaYQWrc6Q3NcWtlumRBj8uSinmlE99j74XVzoxm19n
	jr2Tk/seF2m8QV6AViYeVFCuYGtJaKooWc+1S94IkjtafBfFI/fqy4blriXkPM3XILGWU84fKas
	fkFDMiwkEi2TAKQk2FYPgD2AGiErBCGd6vVbhFRz9yFSA11qYMCLA+cw4qp68Rvi1e8iDDOxTEx
	b2q9SSwHmmsAUtqiL0I7g3nixZhXjeOcJl3/zYrUlpAvwQNKmcIQ2x1EcU7T93eHOFowyD2329J
	mgs2P8ErIybZ8e6ixqOxnjBXNhyuE5+bKoAkmLZHWWDb2AfMeCxxRX29ayAyGPw08UJCaQ/RwnN
	R9A==
X-Received: by 2002:a17:90b:258c:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3b970142e5bmr207980a91.63.1797475725877;
        Wed, 16 Dec 2026 18:48:45 -0800 (PST)
Return-Path: <deepakdas.linux@gmail.com>
Received: from DESKTOP-BPHFR38.localdomain ([49.36.144.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e318c3sm4231393a91.1.2026.12.16.18.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:48:45 -0800 (PST)
From: Deepak Das <deepakdas.linux@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	christopher.w.clark@gmail.com,
	Deepak Das <deepakdas.linux@gmail.com>
Subject: [meta-virtualization][PATCH 2/3] dynamic-recipes: add Xen support for Rockchip arm64 boards
Date: Thu, 17 Dec 2026 02:48:23 +0000
Message-ID: <20261217024824.3737283-3-deepakdas.linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
References: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 17 Dec 2026 02:48:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10231
Content-Type: text/plain; charset="utf-8"

When meta-rockchip is present, "xen" is in DISTRO_FEATURES and the
machine's SoC is listed in XEN_ROCKCHIP_SOCS (rk3399 by default), make
xen-image-minimal a bootable Dom0 image, like the existing Raspberry Pi
support:

 - build the kernel as a raw Image, which Xen boots;
 - disable the extlinux.conf entry, which U-Boot standard boot would
   pick before a boot script;
 - stop gettys on the serial console, which Xen owns (logins are on
   hvc0), without changing SERIAL_CONSOLES for TF-A and U-Boot;
 - add xen-rockchip-u-boot-scr, a /boot/boot.scr that loads the host
   device tree, Xen and the Dom0 kernel, fills in /chosen and starts
   Xen. Its command lines are set through XEN_ROCKCHIP_* variables, and
   XEN_ROCKCHIP_CPUPOOLS optionally creates boot-time cpupools by cpu
   node path, using U-Boot's "fdt get value" to resolve phandles.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Deepak Das <deepakdas.linux@gmail.com>
---
 conf/distro/include/meta-virt-xen.inc         |   9 ++
 dynamic-recipes/meta-rockchip/README.md       |  47 ++++++++
 .../conf/distro/include/xen-rockchip.inc      |  24 ++++
 .../files/boot.cmd.xen.in                     |  30 +++++
 .../xen-rockchip-u-boot-scr.bb                | 108 ++++++++++++++++++
 5 files changed, 218 insertions(+)
 create mode 100644 dynamic-recipes/meta-rockchip/README.md
 create mode 100644 dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/files/boot.cmd.xen.in
 create mode 100644 dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb

diff --git a/conf/distro/include/meta-virt-xen.inc b/conf/distro/include/meta-virt-xen.inc
index bd54dfb8..bafe6a55 100644
--- a/conf/distro/include/meta-virt-xen.inc
+++ b/conf/distro/include/meta-virt-xen.inc
@@ -11,5 +11,14 @@ XEN_RPI4_64_CONFIG_PATH ??= \
 include ${@bb.utils.contains('MACHINE', 'raspberrypi4-64', \
     '${XEN_RPI4_64_CONFIG_PATH}', '', d)}
 
+# Xen on Rockchip arm64 support (needs meta-rockchip)
+XEN_ROCKCHIP_SOCS ??= "rk3399"
+XEN_ROCKCHIP_CONFIG_PATH ??= \
+    'dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc'
+include ${@'${XEN_ROCKCHIP_CONFIG_PATH}' \
+    if bb.utils.have_layer('meta-rockchip', d) \
+    and set((d.getVar('XEN_ROCKCHIP_SOCS') or '').split()) & \
+        set((d.getVar('MACHINEOVERRIDES') or '').split(':')) else ''}
+
 # Set serial for working qemuboot console
 SERIAL_CONSOLES:qemuarm64 ?= "115200;ttyAMA0"
diff --git a/dynamic-recipes/meta-rockchip/README.md b/dynamic-recipes/meta-rockchip/README.md
new file mode 100644
index 00000000..48d1e65e
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/README.md
@@ -0,0 +1,47 @@
+# Xen on Rockchip arm64 boards
+
+These recipes are used when meta-rockchip is in the layer stack. With
+the `xen` distro feature and a machine whose SoC is listed in
+`XEN_ROCKCHIP_SOCS` (default: `rk3399`), `xen-image-minimal` becomes a
+bootable Xen Dom0 image:
+
+- the kernel is built as a raw `Image` (Xen does not boot FIT images),
+- the extlinux.conf entry is dropped so U-Boot standard boot runs
+  `/boot/boot.scr` from `xen-rockchip-u-boot-scr`,
+- no getty runs on the console UART, which Xen owns (logins are on hvc0),
+- `xen`, the boot script and the host device tree are installed in /boot.
+
+## Build
+
+    MACHINE = "rock-pi-4b"
+    INIT_MANAGER = "systemd"
+    OE_FRAGMENTS += "meta-virtualization/xen-host"
+
+    bitbake xen-image-minimal
+
+Flash `xen-image-minimal-<machine>.rootfs.wic` to an SD card or eMMC.
+
+Xen does not use the kernel FIT image that meta-rockchip builds by default.
+To leave it out, also set `RK_KERNEL_FITIMAGE = "False"` in local.conf.
+
+## Settings (xen-rockchip-u-boot-scr)
+
+| Variable | Default | Meaning |
+|---|---|---|
+| `XEN_ROCKCHIP_DOM0_MEM` | `1024M` | Xen `dom0_mem=` |
+| `XEN_ROCKCHIP_DTUART` | `serial2` | Xen console UART alias |
+| `XEN_ROCKCHIP_XEN_EXTRA_ARGS` | empty | more Xen options, such as `hmp-unsafe=true dom0_max_vcpus=4 dom0_vcpus_pin` |
+| `XEN_ROCKCHIP_DOM0_ROOT` | `${UBOOT_EXTLINUX_ROOT}` | Dom0 `root=` |
+| `XEN_ROCKCHIP_DOM0_EXTRA_ARGS` | empty | more Dom0 kernel options |
+| `XEN_ROCKCHIP_CPUPOOLS` | empty | boot-time cpupools, see the recipe |
+
+## Notes
+
+- RK3399 is big.LITTLE (Cortex-A53 and Cortex-A72). Xen only starts the CPUs
+  that match the boot CPU unless `hmp-unsafe=true` is given; with it, keep
+  each domain's vCPUs on one core type, for example with cpupools.
+- RK3399's GIC uses `#interrupt-cells = <4>`, which needs Xen commit
+  641e838d1e ("xen/arm: Preserve host GIC #interrupt-cells for Dom0").
+  The xen 4.21 and 4.22 recipes carry it as a backport.
+- RK3399 has no Arm SMMU (only per-device Rockchip IOMMUs), so Dom0 is
+  direct-mapped and device passthrough to DomUs is not available.
diff --git a/dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc b/dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc
new file mode 100644
index 00000000..d6cd41b3
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/conf/distro/include/xen-rockchip.inc
@@ -0,0 +1,24 @@
+# Xen on Rockchip (arm64) settings
+#
+# Included from meta-virt-xen.inc when the "xen" distro feature is enabled,
+# meta-rockchip is in the layer stack and the machine's SoC is listed in
+# XEN_ROCKCHIP_SOCS.
+
+# Xen on Arm boots Dom0 and DomU from a raw arm64 Image.
+KERNEL_IMAGETYPE = "Image"
+
+# U-Boot's standard boot (bootstd) tries extlinux.conf before boot scripts,
+# so the extlinux entry has to go for the Xen boot.scr to be used.
+UBOOT_EXTLINUX = "0"
+MACHINE_ESSENTIAL_EXTRA_RDEPENDS:remove = "u-boot-extlinux"
+
+# Xen takes the console UART (console=dtuart) and hides it from Dom0, so no
+# getty may run on it. Dom0 and DomU get their login on hvc0 from xen-tools.
+# Only the getty recipes are changed: SERIAL_CONSOLES still feeds
+# RK_CONSOLE_BAUD/RK_CONSOLE_DEVICE for TF-A and U-Boot.
+SERIAL_CONSOLES:pn-sysvinit-inittab = ""
+SERIAL_CONSOLES:pn-systemd-serialgetty = ""
+
+# The Dom0 root filesystem image carries the hypervisor, the boot script and
+# the host device tree; U-Boot bootstd finds /boot/boot.scr on that partition.
+IMAGE_INSTALL:append:pn-xen-image-minimal = " xen xen-rockchip-u-boot-scr kernel-devicetree"
diff --git a/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/files/boot.cmd.xen.in b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/files/boot.cmd.xen.in
new file mode 100644
index 00000000..8202d456
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/files/boot.cmd.xen.in
@@ -0,0 +1,30 @@
+# U-Boot script: start Xen and Dom0 on a Rockchip arm64 board.
+# U-Boot standard boot finds it as /boot/boot.scr on the root partition and
+# sets devtype, devnum and distro_bootpart for that partition.
+
+setenv xen_addr  @@XEN_ADDR@@
+setenv dom0_addr @@DOM0_ADDR@@
+
+echo "== Xen boot: loading from ${devtype} ${devnum}:${distro_bootpart} =="
+
+load ${devtype} ${devnum}:${distro_bootpart} ${fdt_addr_r} /boot/@@XEN_DTB@@
+fdt addr ${fdt_addr_r}
+fdt resize 0x2000
+
+load ${devtype} ${devnum}:${distro_bootpart} ${xen_addr} /boot/xen
+load ${devtype} ${devnum}:${distro_bootpart} ${dom0_addr} /boot/Image
+setenv dom0_size 0x${filesize}
+
+fdt set /chosen '#address-cells' <1>
+fdt set /chosen '#size-cells' <1>
+fdt set /chosen xen,xen-bootargs "@@XEN_BOOTARGS@@"
+fdt set /chosen xen,dom0-bootargs "@@DOM0_BOOTARGS@@"
+fdt mknode /chosen dom0
+fdt set /chosen/dom0 compatible "xen,linux-zimage" "xen,multiboot-module" "multiboot,module"
+fdt set /chosen/dom0 reg <${dom0_addr} ${dom0_size}>
+
+# Boot-time cpupools (empty unless XEN_ROCKCHIP_CPUPOOLS is set)
+@@CPUPOOLS@@
+
+echo "== Booting Xen =="
+booti ${xen_addr} - ${fdt_addr_r}
diff --git a/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
new file mode 100644
index 00000000..b4b8a5aa
--- /dev/null
+++ b/dynamic-recipes/meta-rockchip/recipes-bsp/xen-rockchip-u-boot-scr/xen-rockchip-u-boot-scr.bb
@@ -0,0 +1,108 @@
+SUMMARY = "U-Boot boot script that starts Xen and Dom0 on Rockchip arm64 boards"
+DESCRIPTION = "Builds /boot/boot.scr for U-Boot standard boot. The script loads \
+the host device tree, the Xen hypervisor and the Dom0 kernel from the root \
+partition, adds the Xen /chosen properties (and optional boot-time cpupools) \
+and starts Xen."
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+# SoCs on which this has been booted. Add more in XEN_ROCKCHIP_SOCS.
+COMPATIBLE_MACHINE = "^(${@'|'.join((d.getVar('XEN_ROCKCHIP_SOCS') or 'rk3399').split())})$"
+
+DEPENDS = "u-boot-mkimage-native"
+INHIBIT_DEFAULT_DEPS = "True"
+
+SRC_URI = "file://boot.cmd.xen.in"
+S = "${UNPACKDIR}"
+
+inherit deploy
+
+# Host device tree, as installed in /boot by kernel-devicetree
+XEN_ROCKCHIP_DTB ??= "${@os.path.basename(d.getVar('KERNEL_DEVICETREE').split()[0])}"
+
+# Load addresses. Rockchip DRAM starts at 0; U-Boot's ${fdt_addr_r} is used
+# for the device tree.
+XEN_ROCKCHIP_XEN_ADDR ??= "0x00800000"
+XEN_ROCKCHIP_DOM0_ADDR ??= "0x0a000000"
+
+# Xen command line. Rockchip boards use UART2 (alias serial2) as console;
+# Xen keeps the baud rate U-Boot set up.
+XEN_ROCKCHIP_DTUART ??= "serial2"
+XEN_ROCKCHIP_DOM0_MEM ??= "1024M"
+XEN_ROCKCHIP_XEN_EXTRA_ARGS ??= ""
+XEN_ROCKCHIP_XEN_BOOTARGS ??= "console=dtuart dtuart=${XEN_ROCKCHIP_DTUART} dom0_mem=${XEN_ROCKCHIP_DOM0_MEM} ${XEN_ROCKCHIP_XEN_EXTRA_ARGS}"
+
+# Dom0 Linux command line. clk_ignore_unused stops Dom0 from gating the
+# console UART clocks: Xen owns that UART and hides its node from Dom0.
+XEN_ROCKCHIP_DOM0_ROOT ??= "${@d.getVar('UBOOT_EXTLINUX_ROOT') or 'root=PARTLABEL=rootfsA'}"
+XEN_ROCKCHIP_DOM0_EXTRA_ARGS ??= ""
+XEN_ROCKCHIP_DOM0_BOOTARGS ??= "console=hvc0 earlycon=xenboot clk_ignore_unused ${XEN_ROCKCHIP_DOM0_ROOT} rootwait rw ${XEN_ROCKCHIP_DOM0_EXTRA_ARGS}"
+
+# Optional boot-time cpupools (Xen needs CONFIG_BOOT_TIME_CPUPOOLS=y), as a
+# space-separated list of <name>:<scheduler>:<cpu node path>[,<cpu node path>...]
+# The pool holding the boot CPU becomes Pool-0, where Dom0 runs. Example for a
+# RK3399 with the A53s for Dom0 and the A72s for guests:
+#   XEN_ROCKCHIP_CPUPOOLS = "a53:credit2:/cpus/cpu@0,/cpus/cpu@1,/cpus/cpu@2,/cpus/cpu@3 \
+#                            a72:credit2:/cpus/cpu@100,/cpus/cpu@101"
+XEN_ROCKCHIP_CPUPOOLS ??= ""
+
+def xen_rockchip_cpupool_cmds(d):
+    """U-Boot commands that add one /chosen xen,cpupool node per pool."""
+    lines = []
+    n = 0
+    for pool in (d.getVar('XEN_ROCKCHIP_CPUPOOLS') or '').split():
+        parts = pool.split(':')
+        if len(parts) != 3 or not parts[0] or not parts[2]:
+            bb.fatal("XEN_ROCKCHIP_CPUPOOLS: bad entry '%s', want <name>:<sched>:<cpu path>[,...]" % pool)
+        name, sched, cpus = parts
+        node = "/chosen/cpupool-%s" % name
+        refs = []
+        for cpu in cpus.split(','):
+            var = "xen_cpu%d" % n
+            n += 1
+            lines.append("fdt get value %s %s phandle" % (var, cpu))
+            refs.append("${%s}" % var)
+        lines.append("fdt mknode /chosen cpupool-%s" % name)
+        lines.append('fdt set %s compatible "xen,cpupool"' % node)
+        lines.append("fdt set %s cpupool-cpus <%s>" % (node, " ".join(refs)))
+        if sched:
+            lines.append('fdt set %s cpupool-sched "%s"' % (node, sched))
+    return "\n".join(lines)
+
+python do_configure() {
+    src = os.path.join(d.getVar('S'), 'boot.cmd.xen.in')
+    with open(src) as f:
+        cmd = f.read()
+    subst = {
+        '@@XEN_DTB@@': d.getVar('XEN_ROCKCHIP_DTB'),
+        '@@XEN_ADDR@@': d.getVar('XEN_ROCKCHIP_XEN_ADDR'),
+        '@@DOM0_ADDR@@': d.getVar('XEN_ROCKCHIP_DOM0_ADDR'),
+        '@@XEN_BOOTARGS@@': ' '.join(d.getVar('XEN_ROCKCHIP_XEN_BOOTARGS').split()),
+        '@@DOM0_BOOTARGS@@': ' '.join(d.getVar('XEN_ROCKCHIP_DOM0_BOOTARGS').split()),
+        '@@CPUPOOLS@@': xen_rockchip_cpupool_cmds(d),
+    }
+    for k, v in subst.items():
+        cmd = cmd.replace(k, v)
+    with open(os.path.join(d.getVar('B'), 'boot.cmd'), 'w') as f:
+        f.write(cmd)
+}
+do_configure[vardeps] += "XEN_ROCKCHIP_DTB XEN_ROCKCHIP_XEN_ADDR XEN_ROCKCHIP_DOM0_ADDR \
+    XEN_ROCKCHIP_XEN_BOOTARGS XEN_ROCKCHIP_DOM0_BOOTARGS XEN_ROCKCHIP_CPUPOOLS"
+
+do_compile() {
+    mkimage -A ${@oe.kernel.map_uboot_arch(d)} -T script -C none -n "Xen boot script" \
+        -d ${B}/boot.cmd ${B}/boot.scr
+}
+
+do_install() {
+    install -d ${D}/boot
+    install -m 0644 ${B}/boot.scr ${D}/boot/boot.scr
+}
+
+do_deploy() {
+    install -m 0644 ${B}/boot.scr ${DEPLOYDIR}/boot.scr-xen
+}
+addtask deploy after do_compile before do_build
+
+FILES:${PN} = "/boot/boot.scr"
+PACKAGE_ARCH = "${MACHINE_ARCH}"
-- 
2.43.0

