Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8545.1798118190108969008
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 05:16:30 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.50, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so22562025e9.1
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 05:16:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118189; x=1798722989;
        h=to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFdP2//fytR55nP4MonK85R/nQJx7ZAhpC4kLcoUDeE=;
        b=wINnMQsE15IO++dADvDFIF+JvE7EiYimXDKDIteVMwRJBhbGlvT2NETvO7dm5OKePz
         ypJ4OwXYWODpvaLn6KNzXE6lXMtD66eE5k3Oy+XA4MJH18K6kgJ+ETIpH2/rkAEJOcdr
         dB6kzcqsT0nM4PXlZT0zLJ9N0gZefnk+elWA1sDo7C1aJ4NQvwUuuxTDKB4hybHrX8sY
         5AOBgDzb/+XvSBw8R3ocwT8XHzfzd/w0RKHVuiIDUhg1nC0UwYbUtODCUk25AIatXETb
         yu3zGYJlbe8yyD2fMtWOUypZiFWlT/8H53PKvAsvmetrcsJY9ji4g6khFIpWVBmdoFrh
         851Q==
X-Gm-Message-State: AB4q+uH74nrxuuViKAmKt5ypxO7wl7g4ZTh+wLK6CcI53Mha7zcLnYDK
	C1AuE+Rnjvq30AGO9e2ERFQp/aOmu+bT/zvOuqW1kC820FJHoJtsLcGAHN3KAg48JcE=
X-Gm-Gg: AZFdTZfU192mscbpWhq+3jFmCMMOzHZodY91TAtBymvg4Qlj/QtQ7UiikMK624JzarN
	R9f9Vqsv5sGd4S/BqWiAPDsfw2SPv5jknAwd5UZTx3CfkvCZDngllsdAjzvwoytMdw+Fx7Y1YFL
	S2KbX+/yS48kREk57F7QJf5541Aj+w6O/kTO2W2casfrNnth/Wpp749n9YDnSpIjXTY0Ni+PMGT
	MFPOVqdtMN6iCob9e3QDkh+su1kguSrOX8hAo90AH/wixmNWSZFWoWG/pjY9AWnYJVVq54acIyn
	oAKP+pGu02KTM12hazz7zTm/T3g+vqGP2URrbxaSBO6edE5EaTEOCfSq2iqy5xW2WmNwz7CK/0r
	9ikf8lBy9NbAt2BhAee0Kjw+1WykcmcR8LcZzypg49a6n3j2ZoMHfkgOfUq52CGc7CzTBR9DmhY
	sxVLG4/ZbMiG04HUIhSad+Gp9fiAPJaNlTvppgkxymlwE+J06nxQxBwWWdrisBAKb+daZA5J1NL
	C1JdjROOcFN+hWgP4nTJqB9gzpWD69dA6rMM4Dk+vWNAiZQDZFe5RZMaq4tYXEUHii2biLb+K/b
	XUQ15sW1AJok5PdcQim5QHPnErszGaP2t6jcWmYRdX/nSwWfF12ranWmnumHYimmrWCyajSrDL0
	eK6vpkOdG/0j459D00vPdW4niPOsflgfMT/47fXdZxyELB+tVdOdeo1EbSQkQ7jw/XLkqeQ==
X-Received: by 2002:a05:600c:3b01:b0:4bd:b82a:3f3f with SMTP id 5b1f17b1804b1-4bdcf85be4bmr154370465e9.3.1798118188512;
        Thu, 24 Dec 2026 05:16:28 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm383697465e9.1.2026.12.24.05.16.28
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:28 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 14:16:28 +0100
Subject: [meta-virtualization][PATCH RESEND v2 2/4] libkrunfw: add recipe
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-libkrun-v2-2-864d6bd2cab1@roosesweb.de>
References: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
In-Reply-To: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
To: meta-virtualization@lists.yoctoproject.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118187; l=5774;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=lla2cx9rZcASV5UqGJMJ1v6sCLk6YUt5/0WwZWq6hE4=;
 b=DZG6ofLq4tk1RnEwu5uM9GDa8ld+A7MQawXmkhhwUFTa0cNyHDLD7RmlDf2DzuDG66Br60d9O
 Sd4r9T2jNP1DtyEejRDf+CfLRbYfwZQ681ya9DfUmg8Ru08zCo/s330
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 13:16:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10252

Add libkrunfw 5.6.5, a Linux kernel as a shared library. libkrun loads it if
it does not get a kernel file. The recipe builds no kernel, it only puts the one
of linux-yocto-krun into the library.

LIBKRUNFW_KERNEL and LIBKRUNFW_KERNEL_DIR select another kernel. The default
network of crun (TSI) needs one with the patches of libkrun. With the annotation
krun.use_passt=1 the kernel needs no patches.

crun can also start a kernel file without libkrunfw. But it reads
/.krun_vm.json and the kernel from inside the container, so every container
image would have to contain the kernel. With the library, any image works.

Use version 5.x, as libkrun 1.x loads libkrunfw.so.5. This line still gets
releases, the last one in December 2026.

Upstream has no tests. The ptest loads the library like libkrun does and
checks the ABI version and the kernel in it.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 recipes-containers/libkrunfw/files/run-ptest       |  3 ++
 .../libkrunfw/files/test-libkrunfw.c               | 45 ++++++++++++++++
 recipes-containers/libkrunfw/libkrunfw_5.6.5.bb    | 61 ++++++++++++++++++++++
 3 files changed, 109 insertions(+)

diff --git a/recipes-containers/libkrunfw/files/run-ptest b/recipes-containers/libkrunfw/files/run-ptest
new file mode 100755
index 00000000..cb01ff63
--- /dev/null
+++ b/recipes-containers/libkrunfw/files/run-ptest
@@ -0,0 +1,3 @@
+#!/bin/sh
+# Upstream has no tests
+exec ./test-libkrunfw
diff --git a/recipes-containers/libkrunfw/files/test-libkrunfw.c b/recipes-containers/libkrunfw/files/test-libkrunfw.c
new file mode 100644
index 00000000..d7c5269d
--- /dev/null
+++ b/recipes-containers/libkrunfw/files/test-libkrunfw.c
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: LGPL-2.1-only */
+/* Load the library like libkrun does and look at the kernel in it. */
+#define _GNU_SOURCE
+#include <dlfcn.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+
+static int failed;
+
+static void result(int ok, const char *name)
+{
+	printf("%s: %s\n", ok ? "PASS" : "FAIL", name);
+	failed |= !ok;
+}
+
+int main(void)
+{
+	static const char version[] = "Linux version ";
+	size_t load = 0, entry = 0, size = 0;
+	size_t page = sysconf(_SC_PAGESIZE);
+	char *(*get_kernel)(size_t *, size_t *, size_t *);
+	int (*get_version)(void);
+	char *kernel;
+	void *lib = dlopen("libkrunfw.so.5", RTLD_NOW);
+
+	result(lib != NULL, "load");
+	if (!lib) {
+		puts(dlerror());
+		return 1;
+	}
+	get_version = (int (*)(void))dlsym(lib, "krunfw_get_version");
+	get_kernel = (char *(*)(size_t *, size_t *, size_t *))dlsym(lib, "krunfw_get_kernel");
+	result(get_version && get_kernel, "symbols");
+	if (!get_version || !get_kernel)
+		return 1;
+
+	result(get_version() == 5, "abi-version");
+	kernel = get_kernel(&load, &entry, &size);
+	result(kernel && size > 1024 * 1024, "kernel-size");
+	result((uintptr_t)kernel % page == 0 && size % page == 0, "kernel-page-aligned");
+	result(kernel && memmem(kernel, size, version, strlen(version)), "kernel-version");
+	return failed;
+}
diff --git a/recipes-containers/libkrunfw/libkrunfw_5.6.5.bb b/recipes-containers/libkrunfw/libkrunfw_5.6.5.bb
new file mode 100644
index 00000000..069f4810
--- /dev/null
+++ b/recipes-containers/libkrunfw/libkrunfw_5.6.5.bb
@@ -0,0 +1,61 @@
+SUMMARY = "Linux kernel for the virtual machines of libkrun"
+DESCRIPTION = "A Linux kernel as a shared library. libkrun loads it and starts it in the virtual machine."
+HOMEPAGE = "https://github.com/libkrun/libkrunfw"
+BUGTRACKER = "https://github.com/libkrun/libkrunfw/issues"
+SECTION = "libs"
+# The kernel, and the code that puts it into the library
+LICENSE = "GPL-2.0-only AND LGPL-2.1-only"
+LIC_FILES_CHKSUM = "\
+    file://LICENSE-GPL-2.0-only;md5=e6a75371ba4d16749254a51215d13f97 \
+    file://LICENSE-LGPL-2.1-only;md5=4fbd65380cdd255951079008b364516c \
+"
+
+DEPENDS = "python3-pyelftools-native"
+
+# libkrun 1.x loads libkrunfw.so.5, so stay with version 5.x.
+SRC_URI = "\
+    git://github.com/libkrun/libkrunfw.git;protocol=https;branch=stable-5.6.x;tag=v${PV} \
+    file://run-ptest \
+    file://test-libkrunfw.c \
+"
+SRCREV = "b244d6177037fabd75518f1a95cc2d7fcedd258a"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>5(\.\d+)+)"
+
+inherit ptest python3native
+
+# The recipe that builds the kernel, and where it deploys it. The default network of
+# crun (TSI) needs a kernel with the patches of libkrun, passt and TAP do not.
+LIBKRUNFW_KERNEL ?= "linux-yocto-krun"
+LIBKRUNFW_KERNEL_DIR ?= "${DEPLOY_DIR_IMAGE}/kernel-krun"
+KERNEL_BUNDLE = "Image"
+KERNEL_BUNDLE:x86-64 = "vmlinux"
+
+# The kernel is built for the machine
+PACKAGE_ARCH = "${MACHINE_ARCH}"
+
+B = "${WORKDIR}/build"
+
+do_compile[depends] += "${LIBKRUNFW_KERNEL}:do_deploy"
+do_compile() {
+    ${PYTHON} ${S}/bin2cbundle.py --os Linux -t ${KERNEL_BUNDLE} ${LIBKRUNFW_KERNEL_DIR}/${KERNEL_BUNDLE} kernel.c
+    ${CC} ${LDFLAGS} -fPIC -DABI_VERSION=5 -shared -Wl,-soname,libkrunfw.so.5 -o libkrunfw.so.${PV} kernel.c
+}
+
+do_compile_ptest() {
+    ${CC} ${CFLAGS} ${LDFLAGS} -o test-libkrunfw ${UNPACKDIR}/test-libkrunfw.c
+}
+
+do_install() {
+    install -D -m 0755 ${B}/libkrunfw.so.${PV} ${D}${libdir}/libkrunfw.so.${PV}
+    ln -s libkrunfw.so.${PV} ${D}${libdir}/libkrunfw.so.5
+    ln -s libkrunfw.so.5 ${D}${libdir}/libkrunfw.so
+}
+
+do_install_ptest() {
+    install -m 0755 ${B}/test-libkrunfw ${D}${PTEST_PATH}/
+}
+
+# The library contains a whole kernel as data
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
+
+COMPATIBLE_HOST = "(x86_64|aarch64).*-linux"

-- 
2.56.1

