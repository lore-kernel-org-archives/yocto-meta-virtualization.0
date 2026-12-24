Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8544.1798118189869066156
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 05:16:30 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.47, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so19945475e9.1
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 05:16:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118188; x=1798722988;
        h=to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BdDzH2fQXUIs0Dky7bmM6crxU4ZoXUTLd0hLuW83Fw=;
        b=qXMW010zDY2TGaE5FONsEiTwtoODNcC8UwHyCdaCXtah9it5GyWLqHRqlVgWKo26F1
         NH2sCuH3Sara48OztL/0ulYSprLqD3ECk71qD05UPxj7NRtWsC3h+InJ8BY4k7AGgCI2
         YqAB1RHhwEeSgKKOy6dAOEaQ4gNCrEql8q+mo1HGBTbuoebjhq0QWtniTjKordTZ9CRw
         dUDlu4TW8sKZp+a87he7Yk96iaEkUOkaYe8UCMebG5u2FkX3KcfUdaWCELfSswn0PzQV
         woL19gaLy1SSFl7QdHuspOz/4ifKK062aXME1bG+OUWGMUMkGg1L0vwua4Do4mR7g5JL
         0g1w==
X-Gm-Message-State: AB4q+uFgLElP3MgLq2PUqK+/d4MtO8VnYy13RI7FciEbcEuz1BqEVj9U
	fo6uOkDqDMGXMHrhgzRZoS5GAIdKpWikPOg9WQ+f6HOXJyoSeBMdpL+ZOrJSe6PMZcQ=
X-Gm-Gg: AZFdTZeAMsbqpU+Kjfil+u9e1Ij5HiTpaq/60ltpvP9NIkpCcnv7pmI2BSHWIEmaku5
	aC7fAxuRkp4ZDwK0IgvngixZEA1haw56GvHAQlV2WRTrTerhFjLFCBQr94ltZfAxPhPT3NRBpSV
	jpN3dcW++8DBvChpMwYlMmLeeLaU3B/vflZnG4rVm4BNozH7ImKwwcSNtQENRwsg3lc4x5/IomB
	sc45Ij65mbJhVpJAnJRAN0lNLfY4uGEaKA4MXJwxtHwBdur0iBsG1nXVO+WmjAZjlW4DMNk9gpl
	Seq0mxHAHKcTcFrXXrxpkF31WulI/5vydn04cC40yz5055qos0YFbDaBwH8BqH/KtFiOuyXMjHo
	bZ7InvtYhcFEuSoFKyE5emU7gKz3mIRuulwbkNg6EStny2H6KkMgGUUQhOxMgjOWSY28nneF79c
	eMXharcjbzW0GjSfhyiqHp+R10ryXFMFuznk0D24RUJtJjXkpikZve3eKB/ZbOhqsmFZFnS0Tx7
	jNim3XqBJ4B6SOL9MItrWANjIIDaRtuPMJCtP43t0aDlYvcS5EL7z6KhhRCflN5QPwoChMMarVs
	/pWgwSLLFAS20AWsYg6rDsMZu0mpvn+y/uIp/WjSSYnKfRJ/zsgPklcXpqq75TlY4p3yiGF2CCh
	Y8kYIuHo+GlLQKyArQaJqB9nHnGZk4clwYIwbMJvr6O3ndvxykTqAmp2UzG9oENKJmBzz6A==
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr154220805e9.3.1798118188032;
        Thu, 24 Dec 2026 05:16:28 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm383697465e9.1.2026.12.24.05.16.27
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:27 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 14:16:27 +0100
Subject: [meta-virtualization][PATCH RESEND v2 1/4] linux-yocto-krun: add
 recipe
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-libkrun-v2-1-864d6bd2cab1@roosesweb.de>
References: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
In-Reply-To: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
To: meta-virtualization@lists.yoctoproject.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118187; l=7170;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=Up/f1/KAJ066q1IJLCl8FAhUJeGkbI9+9W86ufwwbYU=;
 b=9Wcp2cHd2fgyrMheAIFBbX2ehbr/lkXQq0TJahsY2Shq6miVNuLIa18VIHSWPg9A6jWNm+Tzs
 KjytHfS0o81CGPbOt+5fb0PHaBK0tibOQB7/guS07axiGq4CdwNclEQ
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 13:16:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10251

Add a guest kernel for the virtual machines of libkrun. It is linux-yocto-tiny
with its own kernel metadata, so it follows the updates of linux-yocto, takes
fragments and is a kernel for the CVE check.

It is built next to the kernel of the machine, with KERNEL_PACKAGE_NAME. The
hardware is always the one of libkrun, so the configuration does not include
the drivers of the machine. It has no modules, as the kernel is one file.

The recipe requires linux-yocto-tiny_7.2.bb, so the stable updates of oe-core
arrive without a change here. When oe-core removes 7.2, it has to move to the
next version.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 .../krun-kmeta/bsp/krun/krun-arm64-tiny.scc        |   8 ++
 .../krun-kmeta/bsp/krun/krun-x86-tiny.scc          |   9 ++
 .../krun-kmeta/bsp/krun/krun-x86.cfg               |  12 +++
 .../linux-yocto-krun/krun-kmeta/bsp/krun/krun.cfg  | 120 +++++++++++++++++++++
 recipes-kernel/linux/linux-yocto-krun_7.2.bb       |  29 +++++
 5 files changed, 178 insertions(+)

diff --git a/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-arm64-tiny.scc b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-arm64-tiny.scc
new file mode 100644
index 00000000..94fe7381
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-arm64-tiny.scc
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: MIT
+define KMACHINE krun-arm64
+define KTYPE tiny
+define KARCH arm64
+
+include ktypes/tiny/tiny.scc
+
+kconf non-hardware krun.cfg
diff --git a/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86-tiny.scc b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86-tiny.scc
new file mode 100644
index 00000000..84edc23b
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86-tiny.scc
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: MIT
+define KMACHINE krun-x86
+define KTYPE tiny
+define KARCH x86_64
+
+include ktypes/tiny/tiny.scc
+
+kconf non-hardware krun.cfg
+kconf hardware krun-x86.cfg
diff --git a/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86.cfg b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86.cfg
new file mode 100644
index 00000000..f0aa9753
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun-x86.cfg
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: MIT
+CONFIG_HYPERVISOR_GUEST=y
+CONFIG_PARAVIRT=y
+CONFIG_KVM_GUEST=y
+CONFIG_PVH=y
+# libkrun describes the processors in an MP table
+CONFIG_X86_MPPARSE=y
+CONFIG_CPU_MITIGATIONS=y
+CONFIG_MITIGATION_RETPOLINE=y
+CONFIG_IA32_EMULATION=y
+CONFIG_SERIAL_8250=y
+CONFIG_SERIAL_8250_CONSOLE=y
diff --git a/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun.cfg b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun.cfg
new file mode 100644
index 00000000..df21dd5f
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-krun/krun-kmeta/bsp/krun/krun.cfg
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: MIT
+# The kernel is a single file, there are no modules in the guest
+# CONFIG_MODULES is not set
+CONFIG_64BIT=y
+CONFIG_SMP=y
+CONFIG_PRINTK=y
+CONFIG_TTY=y
+CONFIG_UNIX98_PTYS=y
+CONFIG_HIGH_RES_TIMERS=y
+CONFIG_NO_HZ_IDLE=y
+CONFIG_PREEMPT_LAZY=y
+CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=y
+
+# libkrun lists its devices on the command line. It has no PCI.
+# CONFIG_PCI is not set
+CONFIG_VIRTIO_MENU=y
+CONFIG_VIRTIO_MMIO=y
+CONFIG_VIRTIO_MMIO_CMDLINE_DEVICES=y
+CONFIG_VIRTIO_BALLOON=y
+CONFIG_VIRTIO_CONSOLE=y
+CONFIG_HVC_DRIVER=y
+CONFIG_NETDEVICES=y
+CONFIG_NET_CORE=y
+CONFIG_VIRTIO_NET=y
+CONFIG_BLK_DEV=y
+CONFIG_VIRTIO_BLK=y
+CONFIG_HW_RANDOM=y
+CONFIG_HW_RANDOM_VIRTIO=y
+CONFIG_VSOCKETS=y
+CONFIG_VIRTIO_VSOCKETS=y
+
+# The root file system comes from the host
+CONFIG_FUSE_FS=y
+CONFIG_VIRTIO_FS=y
+CONFIG_DEVTMPFS=y
+CONFIG_DEVTMPFS_MOUNT=y
+CONFIG_TMPFS=y
+CONFIG_TMPFS_POSIX_ACL=y
+CONFIG_TMPFS_XATTR=y
+CONFIG_PROC_FS=y
+CONFIG_SYSFS=y
+CONFIG_EXT4_FS=y
+CONFIG_OVERLAY_FS=y
+CONFIG_INOTIFY_USER=y
+CONFIG_FANOTIFY=y
+
+# System calls that programs in containers expect
+CONFIG_BINFMT_ELF=y
+CONFIG_BINFMT_SCRIPT=y
+CONFIG_BINFMT_MISC=y
+CONFIG_MULTIUSER=y
+CONFIG_SHMEM=y
+CONFIG_AIO=y
+CONFIG_IO_URING=y
+CONFIG_ADVISE_SYSCALLS=y
+CONFIG_MEMBARRIER=y
+CONFIG_RSEQ=y
+CONFIG_EPOLL=y
+CONFIG_SIGNALFD=y
+CONFIG_TIMERFD=y
+CONFIG_EVENTFD=y
+CONFIG_FUTEX=y
+CONFIG_POSIX_TIMERS=y
+CONFIG_SYSVIPC=y
+CONFIG_POSIX_MQUEUE=y
+CONFIG_FILE_LOCKING=y
+CONFIG_FHANDLE=y
+CONFIG_MEMFD_CREATE=y
+CONFIG_USERFAULTFD=y
+CONFIG_TRANSPARENT_HUGEPAGE=y
+CONFIG_KCMP=y
+CONFIG_SECCOMP=y
+CONFIG_SECCOMP_FILTER=y
+CONFIG_SECURITY=y
+CONFIG_SECURITY_LANDLOCK=y
+CONFIG_BPF_SYSCALL=y
+CONFIG_LSM="landlock"
+
+# Containers in the guest
+CONFIG_NAMESPACES=y
+CONFIG_UTS_NS=y
+CONFIG_IPC_NS=y
+CONFIG_USER_NS=y
+CONFIG_PID_NS=y
+CONFIG_NET_NS=y
+CONFIG_CGROUPS=y
+CONFIG_MEMCG=y
+CONFIG_BLK_CGROUP=y
+CONFIG_CGROUP_SCHED=y
+CONFIG_FAIR_GROUP_SCHED=y
+CONFIG_CFS_BANDWIDTH=y
+CONFIG_CGROUP_PIDS=y
+CONFIG_CGROUP_FREEZER=y
+CONFIG_CPUSETS=y
+CONFIG_CGROUP_CPUACCT=y
+CONFIG_CGROUP_BPF=y
+
+# Network
+CONFIG_NET=y
+CONFIG_PACKET=y
+CONFIG_UNIX=y
+CONFIG_INET=y
+CONFIG_IPV6=y
+CONFIG_TUN=y
+CONFIG_VETH=y
+CONFIG_BRIDGE=y
+CONFIG_NETFILTER=y
+CONFIG_NETFILTER_ADVANCED=y
+CONFIG_NF_CONNTRACK=y
+CONFIG_NF_TABLES=y
+CONFIG_NF_TABLES_INET=y
+CONFIG_NF_TABLES_IPV4=y
+CONFIG_NF_TABLES_IPV6=y
+CONFIG_NFT_CT=y
+CONFIG_NFT_MASQ=y
+CONFIG_NFT_NAT=y
+CONFIG_NFT_REJECT=y
+CONFIG_NFT_FIB_INET=y
+CONFIG_NFT_FIB_IPV4=y
+CONFIG_NFT_FIB_IPV6=y
diff --git a/recipes-kernel/linux/linux-yocto-krun_7.2.bb b/recipes-kernel/linux/linux-yocto-krun_7.2.bb
new file mode 100644
index 00000000..b1c2d4dd
--- /dev/null
+++ b/recipes-kernel/linux/linux-yocto-krun_7.2.bb
@@ -0,0 +1,29 @@
+SUMMARY = "Linux kernel for the virtual machines of libkrun"
+DESCRIPTION = "Small kernel without modules. libkrun starts it in the virtual machine of a container."
+HOMEPAGE = "https://www.yoctoproject.org/"
+LICENSE = "GPL-2.0-only"
+
+require recipes-kernel/linux/linux-yocto-tiny_7.2.bb
+
+# Next to the kernel of the machine, not instead of it
+PROVIDES:remove = "virtual/kernel"
+KERNEL_PACKAGE_NAME = "kernel-krun"
+
+SRC_URI += "file://krun-kmeta;type=kmeta;name=krun-kmeta;destsuffix=krun-kmeta"
+
+# The hardware is always the one of libkrun, whatever machine it runs on
+KMACHINE:x86-64 = "krun-x86"
+KMACHINE:aarch64 = "krun-arm64"
+COMPATIBLE_MACHINE = "(.*)"
+COMPATIBLE_HOST = "(x86_64|aarch64).*-linux"
+KERNEL_FEATURES = ""
+KERNEL_FEATURES:remove = "cfg/virtio.scc cfg/efi.scc cfg/fs/vfat.scc"
+
+# libkrun starts the uncompressed kernel
+KERNEL_IMAGETYPE = "Image"
+KERNEL_IMAGETYPE:x86-64 = "vmlinux"
+
+# The guest runs one container, krun.cfg has all it needs. The features for a container
+# host are mostly modules.
+SKIP_META_VIRT_KERNEL_INCLUDE = "1"
+META_VIRT_KERNEL_CHECK_WARNING_INHIBIT = "1"

-- 
2.56.1

