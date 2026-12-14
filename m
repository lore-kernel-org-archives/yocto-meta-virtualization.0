Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88646.1797289984609314564
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 15:13:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=I4UrK1xO;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4e8cea62795so59997f8f.0
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289983; x=1797894783; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=92udXalg5oT7oY6aIWoPhwIkdQdUWyoIFevxPiR8vew=;
        b=I4UrK1xOC3FUp8DFDmg3A02svgAWrCJsgvO5RQ/VFrrHh66+yfVfRcs5SN69K6vnPA
         TRb9Yu85a5qR/ra6Gelpj8jV0NwsdFpzU2eatrOTkIKZ1e4ik430EPgYPlPuHxzej+Kr
         rMraGspDglBQGyVucyYU7bcOg9XiPGowlNuRA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289983; x=1797894783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=92udXalg5oT7oY6aIWoPhwIkdQdUWyoIFevxPiR8vew=;
        b=VCtI8aK2CcF6MjZa97DNkhm36E0qdS+Ax/yBjJsl1GjBSKw+1wcBbrIlWqkQ8PQ8mo
         dcLfFOjZjA8W9OdYkob5CU1T3m0R1iiSYaZqs9bi3+6g6yLLWzRs2nrAyo93NwdDvMlO
         5PE7fqZAjjB9TtZ+AzfOIu65wtpWs669qpJYBfWvFh97Gj8XBXvHunO+2v4jlSoMqecV
         GhOvCBRQZKBiGecW6/JC8cGM47x+AQSsYCnurPeg96PbSMRbnwN4fbrFN12d3fcvCoiG
         qtERByPVyUP0a9mWPiR9NKnXwyHHxBeiW6/jAcOcyuZrsU5gG9Wzo3GYqsZjXiRaBVKf
         or4Q==
X-Gm-Message-State: AB4q+uE6joearsHvhKhSWwbnF0AThNYViQ4W3pKmcLFdYUMD0fteIZQM
	IoX6SolvpgNprsxz0hY0EmUIzEk0Fwn+afYglMgc60uuljKGG9ubrXiOGr35X6jWcDF/2cGvs2g
	b19qf0cg=
X-Gm-Gg: AZFdTZdVeM3Tiez0AaK57o880BG+tOZRimKYtKOKMGVsSM1g1XEdcdiHF2TFxUuO+m7
	6SlJQ0fcllgopSvah73Irjd6g8luzdkqa2+Y3OudwGg+CZdFPyo9vI4phvaJMhtq5i6YZ71Y4oM
	/miov0G02psqg7ankUU1SSb24kxUN1dmGJlSQldB5ZWXMNcRF92bj7Y7Z7ws61azC1KfsZdSEQF
	gqfmBLRw8CelCNaODpXhLcxVfJ5Id0CeNtFU2xkbr0AEHrsWAeUhy7BKmHvjT9d4DfbzbORp4WO
	jwh+TS5emtbFZy36/iMX19ESZ3GR8nSD9L5CeMfImjqtmb/ObPVRsNem3evCt4r8Bc5lLkzcR5+
	sSB6bChgGWhxwWxvRt9GIJxPmBBzaNqdxVmmYJk13v46wN1Pw9eurhjAp8OCxZblAczARIVwvx9
	AVQ8iHwrNVCKCT7gl65T+ce3FxEDgq/EFBM/gX3F6ECf6X86y9Dom6MeBS6Xpt+pLMCZM/w71ZK
	NprZwkKBOoaxhD47zC6PinywQE2yYb+PJqWpN5WTE+fS5ZREhokFIH0IdVoR3Rej9JUpenT5NUu
	aj1dlAySck5oNZPGGOKqXU6JlS+ywN9QJ/2/PTHQcImL/ZNWpH0f5ZGblw==
X-Received: by 2002:a05:6000:491d:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4e904b5ed1emr876520f8f.10.1797289982713;
        Mon, 14 Dec 2026 15:13:02 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186e8c5sm1050907f8f.8.2026.12.14.15.13.00
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:00 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization] [PATCH 1/4] recipes/classes: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:12:51 +0000
Message-ID: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 23:13:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10225
Content-Type: text/plain; charset="utf-8"

Bitbake now uses boolean values for task flags. Update those flags
to use boolean values.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 classes/container-bundle.bbclass              |  4 ++--
 classes/container-cross-install.bbclass       |  4 ++--
 classes/go-mod-discovery.bbclass              | 20 +++++++++----------
 classes/go-mod-vcs.bbclass                    |  2 +-
 classes/xen-guest-bundle.bbclass              |  6 +++---
 .../container-registry-ca.bb                  |  4 ++--
 .../container-registry-index.bb               |  4 ++--
 .../containerd/containerd_git.bb              |  2 +-
 .../docker-compose/docker-compose_git.bb      |  2 +-
 recipes-containers/docker/docker.inc          |  2 +-
 .../fuse-overlayfs-snapshotter_git.bb         |  2 +-
 recipes-containers/nerdctl/nerdctl_git.bb     |  2 +-
 .../oci-systemd-hook/oci-systemd-hook_git.bb  |  2 +-
 .../podman-tui/podman-tui_git.bb              |  2 +-
 recipes-containers/podman/podman_git.bb       |  2 +-
 recipes-containers/runc/runc.inc              |  2 +-
 .../vcontainer-initramfs-create.inc           | 18 ++++++++---------
 .../vcontainer/vdkr-rootfs-image.bb           |  2 +-
 .../vcontainer/vpdmn-rootfs-image.bb          |  2 +-
 recipes-core/vxn/vxn-initramfs-create.inc     | 18 ++++++++---------
 recipes-devtools/go/go-cli_git.bb             |  4 ++--
 recipes-devtools/go/go-mux_git.bb             |  4 ++--
 .../cockpit-machines/cockpit-machines_355.bb  |  4 ++--
 .../rootlesskit/rootlesskit_git.bb            |  2 +-
 .../linux/yocto-cfg-fragments-6.18.bb         |  4 ++--
 .../linux/yocto-cfg-fragments-7.2.bb          |  4 ++--
 26 files changed, 62 insertions(+), 62 deletions(-)

diff --git a/classes/container-bundle.bbclass b/classes/container-bundle.bbclass
index 30c490ce..d4ce1bec 100644
--- a/classes/container-bundle.bbclass
+++ b/classes/container-bundle.bbclass
@@ -370,8 +370,8 @@ B = "${WORKDIR}/build"
 
 # do_unpack must run so that file:// SRC_URI entries (custom service files
 # referenced by CONTAINER_SERVICE_FILE) are extracted into UNPACKDIR.
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
+do_patch[noexec] = True
+do_configure[noexec] = True
 
 python do_fetch_containers() {
     import subprocess
diff --git a/classes/container-cross-install.bbclass b/classes/container-cross-install.bbclass
index e030763b..05d5ba24 100644
--- a/classes/container-cross-install.bbclass
+++ b/classes/container-cross-install.bbclass
@@ -261,8 +261,8 @@ VRUNNER_PATH = "${STAGING_BINDIR_NATIVE}/vrunner.sh"
 VDKR_BLOB_DIR = "${TOPDIR}/tmp-${VRUNTIME_MULTICONFIG}/deploy/images/${VRUNTIME_MACHINE}/vdkr"
 VPDMN_BLOB_DIR = "${TOPDIR}/tmp-${VRUNTIME_MULTICONFIG}/deploy/images/${VRUNTIME_MACHINE}/vpdmn"
 
-bundle_containers[network] = "1"
-do_testsdkext[nostamp] = "1"
+bundle_containers[network] = True
+do_testsdkext[nostamp] = True
 
 # Map TARGET_ARCH to QEMU architecture names
 def get_qemu_arch(d):
diff --git a/classes/go-mod-discovery.bbclass b/classes/go-mod-discovery.bbclass
index be89482f..f5322429 100644
--- a/classes/go-mod-discovery.bbclass
+++ b/classes/go-mod-discovery.bbclass
@@ -317,8 +317,8 @@ Hint: Set GO_MOD_DISCOVERY_SRCDIR to the directory containing go.mod"
 # and are rarely needed for discovery (they typically fix runtime behavior, not dependencies)
 addtask discover_modules after do_unpack
 do_discover_modules[depends] = "${PN}:do_prepare_recipe_sysroot"
-do_discover_modules[network] = "1"
-do_discover_modules[nostamp] = "1"
+do_discover_modules[network] = True
+do_discover_modules[nostamp] = True
 do_discover_modules[vardeps] += "GO_MOD_DISCOVERY_DIR GO_MOD_DISCOVERY_SRCDIR \
     GO_MOD_DISCOVERY_BUILD_TARGET GO_MOD_DISCOVERY_BUILD_TAGS \
     GO_MOD_DISCOVERY_LDFLAGS GO_MOD_DISCOVERY_GOPATH GO_MOD_DISCOVERY_OUTPUT"
@@ -381,7 +381,7 @@ Run 'bitbake ${PN} -c discover_modules' first to populate the cache."
 }
 
 addtask extract_modules
-do_extract_modules[nostamp] = "1"
+do_extract_modules[nostamp] = True
 do_extract_modules[vardeps] += "GO_MOD_DISCOVERY_DIR GO_MOD_DISCOVERY_MODULES_JSON"
 
 # =============================================================================
@@ -496,12 +496,12 @@ Or run 'bitbake ${PN} -c show_upgrade_commands' to see manual options."
 }
 
 addtask generate_modules
-do_generate_modules[nostamp] = "1"
+do_generate_modules[nostamp] = True
 # The generator verifies every discovered commit by git-fetching from origin.
 # Without [network], bitbake's fetcher sandbox denies DNS and every verify
 # fails with "Could not resolve host" -- indistinguishable from a real
 # transport outage. Same rationale as do_discover_modules[network].
-do_generate_modules[network] = "1"
+do_generate_modules[network] = True
 do_generate_modules[vardeps] += "GO_MOD_DISCOVERY_MODULES_JSON GO_MOD_DISCOVERY_GIT_REPO \
     GO_MOD_DISCOVERY_GIT_REF GO_MOD_DISCOVERY_RECIPEDIR GO_MOD_DISCOVERY_SKIP_LICENSES"
 do_generate_modules[postfuncs] = "do_show_hybrid_recommendation"
@@ -598,8 +598,8 @@ python do_discover_and_generate_setdeps() {
 # Run after do_unpack but NOT after do_patch - patches often fail during uprevs
 addtask discover_and_generate after do_unpack
 do_discover_and_generate[depends] = "${PN}:do_prepare_recipe_sysroot"
-do_discover_and_generate[network] = "1"
-do_discover_and_generate[nostamp] = "1"
+do_discover_and_generate[network] = True
+do_discover_and_generate[nostamp] = True
 do_discover_and_generate[postfuncs] = "do_discover_modules do_extract_modules do_generate_modules do_show_hybrid_recommendation"
 
 # =============================================================================
@@ -616,7 +616,7 @@ do_clean_discovery() {
 }
 
 addtask clean_discovery
-do_clean_discovery[nostamp] = "1"
+do_clean_discovery[nostamp] = True
 do_clean_discovery[vardeps] += "GO_MOD_DISCOVERY_DIR"
 
 # =============================================================================
@@ -718,7 +718,7 @@ python do_show_upgrade_commands() {
 }
 
 addtask show_upgrade_commands
-do_show_upgrade_commands[nostamp] = "1"
+do_show_upgrade_commands[nostamp] = True
 do_show_upgrade_commands[vardeps] += "GO_MOD_DISCOVERY_GIT_REPO GO_MOD_DISCOVERY_GIT_REF \
     GO_MOD_DISCOVERY_RECIPEDIR GO_MOD_DISCOVERY_DIR GO_MOD_DISCOVERY_MODULES_JSON"
 
@@ -771,4 +771,4 @@ python do_update_license_hashes() {
 }
 
 addtask update_license_hashes
-do_update_license_hashes[nostamp] = "1"
+do_update_license_hashes[nostamp] = True
diff --git a/classes/go-mod-vcs.bbclass b/classes/go-mod-vcs.bbclass
index 625343ef..64606225 100644
--- a/classes/go-mod-vcs.bbclass
+++ b/classes/go-mod-vcs.bbclass
@@ -1264,7 +1264,7 @@ python do_go_mod_recommend() {
 }
 
 addtask go_mod_recommend after do_fetch
-do_go_mod_recommend[nostamp] = "1"
+do_go_mod_recommend[nostamp] = True
 
 # =============================================================================
 # Go Module Cache Permission Fix
diff --git a/classes/xen-guest-bundle.bbclass b/classes/xen-guest-bundle.bbclass
index 94d61e6f..3a8141d7 100644
--- a/classes/xen-guest-bundle.bbclass
+++ b/classes/xen-guest-bundle.bbclass
@@ -262,7 +262,7 @@ python __anonymous() {
 
     # rootfs_dir needs fakeroot for mkfs.ext4 -d ownership
     if 'rootfs_dir' in import_types_used:
-        d.setVarFlag('do_compile', 'fakeroot', '1')
+        d.setVarFlag('do_compile', 'fakeroot', True)
 
     # Auto-add virtual/kernel dependency if any guest uses shared kernel
     if needs_shared_kernel:
@@ -272,8 +272,8 @@ python __anonymous() {
 S = "${UNPACKDIR}/sources"
 B = "${WORKDIR}/build"
 
-do_patch[noexec] = "1"
-do_configure[noexec] = "1"
+do_patch[noexec] = True
+do_configure[noexec] = True
 
 python xen_guest_external_license_warn() {
     names = d.getVar('_XEN_GUEST_EXTERNAL_NAMES')
diff --git a/recipes-containers/container-registry/container-registry-ca.bb b/recipes-containers/container-registry/container-registry-ca.bb
index 85bb206f..76d2635d 100644
--- a/recipes-containers/container-registry/container-registry-ca.bb
+++ b/recipes-containers/container-registry/container-registry-ca.bb
@@ -41,8 +41,8 @@ python () {
 # No source files - we use the generated CA cert
 SRC_URI = ""
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 # Ensure PKI is generated before we try to install the CA cert
 do_install[depends] += "container-registry-index:do_generate_registry_script"
diff --git a/recipes-containers/container-registry/container-registry-index.bb b/recipes-containers/container-registry/container-registry-index.bb
index 0131d5ea..0a94818e 100644
--- a/recipes-containers/container-registry/container-registry-index.bb
+++ b/recipes-containers/container-registry/container-registry-index.bb
@@ -44,8 +44,8 @@ deltask do_install
 deltask do_populate_lic
 deltask do_populate_sysroot
 
-do_container_registry_index[nostamp] = "1"
-do_container_registry_index[network] = "1"
+do_container_registry_index[nostamp] = True
+do_container_registry_index[network] = True
 do_container_registry_index[depends] += "skopeo-native:do_populate_sysroot"
 
 python do_container_registry_index() {
diff --git a/recipes-containers/containerd/containerd_git.bb b/recipes-containers/containerd/containerd_git.bb
index 2b10fa4d..28f33d13 100644
--- a/recipes-containers/containerd/containerd_git.bb
+++ b/recipes-containers/containerd/containerd_git.bb
@@ -37,7 +37,7 @@ GO_IMPORT = "import"
 
 INSANE_SKIP:${PN} += "ldflags"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     export GOARCH="${TARGET_GOARCH}"
diff --git a/recipes-containers/docker-compose/docker-compose_git.bb b/recipes-containers/docker-compose/docker-compose_git.bb
index 0d91c0b9..adc7c5d7 100644
--- a/recipes-containers/docker-compose/docker-compose_git.bb
+++ b/recipes-containers/docker-compose/docker-compose_git.bb
@@ -50,7 +50,7 @@ inherit go-mod-discovery
 
 COMPATIBLE_HOST = "^(?!mips).*"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 PACKAGECONFIG ?= "docker-plugin"
 PACKAGECONFIG[docker-plugin] = ",,,docker"
diff --git a/recipes-containers/docker/docker.inc b/recipes-containers/docker/docker.inc
index fdf955f6..711a242e 100644
--- a/recipes-containers/docker/docker.inc
+++ b/recipes-containers/docker/docker.inc
@@ -54,7 +54,7 @@ inherit pkgconfig
 REQUIRED_DISTRO_FEATURES ?= "seccomp ipv6"
 inherit features_check
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 # Export for possible use in Makefiles, default value comes from go.bbclass
 export GO_LINKSHARED
diff --git a/recipes-containers/fuse-overlayfs-snapshotter/fuse-overlayfs-snapshotter_git.bb b/recipes-containers/fuse-overlayfs-snapshotter/fuse-overlayfs-snapshotter_git.bb
index 8aad0bb5..fd0696c9 100644
--- a/recipes-containers/fuse-overlayfs-snapshotter/fuse-overlayfs-snapshotter_git.bb
+++ b/recipes-containers/fuse-overlayfs-snapshotter/fuse-overlayfs-snapshotter_git.bb
@@ -48,7 +48,7 @@ inherit go goarch go-mod-discovery systemd
 
 COMPATIBLE_HOST = "^(?!mips).*"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
 	cd ${S}/src/import
diff --git a/recipes-containers/nerdctl/nerdctl_git.bb b/recipes-containers/nerdctl/nerdctl_git.bb
index 6670e315..e23e016f 100644
--- a/recipes-containers/nerdctl/nerdctl_git.bb
+++ b/recipes-containers/nerdctl/nerdctl_git.bb
@@ -58,7 +58,7 @@ inherit go-mod-discovery
 
 BB_GIT_SHALLOW = "1"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 EXTRA_OEMAKE = " \
      PREFIX=${prefix} BINDIR=${bindir} LIBEXECDIR=${libexecdir} \
diff --git a/recipes-containers/oci-systemd-hook/oci-systemd-hook_git.bb b/recipes-containers/oci-systemd-hook/oci-systemd-hook_git.bb
index 631b29e3..373989c0 100644
--- a/recipes-containers/oci-systemd-hook/oci-systemd-hook_git.bb
+++ b/recipes-containers/oci-systemd-hook/oci-systemd-hook_git.bb
@@ -23,7 +23,7 @@ PACKAGECONFIG[selinux] = ",,libselinux"
 EXTRA_OECONF += "--libexecdir=${libexecdir}/oci/hooks.d"
 
 # nothing to compile, we do it all in the install task
-do_compile[noexec] = "1"
+do_compile[noexec] = True
 
 do_install() {
     # Avoid building docs, and other artifacts by surgically calling the
diff --git a/recipes-containers/podman-tui/podman-tui_git.bb b/recipes-containers/podman-tui/podman-tui_git.bb
index f9826906..f4bf56ce 100644
--- a/recipes-containers/podman-tui/podman-tui_git.bb
+++ b/recipes-containers/podman-tui/podman-tui_git.bb
@@ -41,7 +41,7 @@ inherit pkgconfig
 
 COMPATIBLE_HOST = "^(?!mips).*"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 BUILD_TAGS ?= "exclude_graphdriver_btrfs exclude_graphdriver_devicemapper"
 
diff --git a/recipes-containers/podman/podman_git.bb b/recipes-containers/podman/podman_git.bb
index 55e1dda9..2c4fd270 100644
--- a/recipes-containers/podman/podman_git.bb
+++ b/recipes-containers/podman/podman_git.bb
@@ -65,7 +65,7 @@ inherit go goarch
 inherit container-host
 inherit systemd pkgconfig
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 EXTRA_OEMAKE = " \
      PREFIX=${prefix} BINDIR=${bindir} LIBEXECDIR=${libexecdir} \
diff --git a/recipes-containers/runc/runc.inc b/recipes-containers/runc/runc.inc
index b7e9d72e..af6e77d5 100644
--- a/recipes-containers/runc/runc.inc
+++ b/recipes-containers/runc/runc.inc
@@ -30,7 +30,7 @@ GO_IMPORT = "import"
 
 LIBCONTAINER_PACKAGE = "github.com/opencontainers/runc/libcontainer"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 
 DISTRO_BUILDTAGS ?= "${@bb.utils.contains('DISTRO_FEATURES', 'seccomp', 'seccomp', '', d)} \
diff --git a/recipes-containers/vcontainer/vcontainer-initramfs-create.inc b/recipes-containers/vcontainer/vcontainer-initramfs-create.inc
index 68011abc..ac14b153 100644
--- a/recipes-containers/vcontainer/vcontainer-initramfs-create.inc
+++ b/recipes-containers/vcontainer/vcontainer-initramfs-create.inc
@@ -41,8 +41,8 @@ VCONTAINER_FORCE_BUILD ?= ""
 python () {
     if d.getVar('VCONTAINER_FORCE_BUILD') == '1':
         d.setVar('SSTATE_SKIP_CREATION', '1')
-        d.setVarFlag('do_compile', 'nostamp', '1')
-        d.setVarFlag('do_deploy', 'nostamp', '1')
+        d.setVarFlag('do_compile', 'nostamp', True)
+        d.setVarFlag('do_deploy', 'nostamp', True)
 
 }
 
@@ -155,13 +155,13 @@ do_compile() {
     fi
 }
 
-do_install[noexec] = "1"
-do_package[noexec] = "1"
-do_packagedata[noexec] = "1"
-do_package_write_rpm[noexec] = "1"
-do_package_write_ipk[noexec] = "1"
-do_package_write_deb[noexec] = "1"
-do_populate_sysroot[noexec] = "1"
+do_install[noexec] = True
+do_package[noexec] = True
+do_packagedata[noexec] = True
+do_package_write_rpm[noexec] = True
+do_package_write_ipk[noexec] = True
+do_package_write_deb[noexec] = True
+do_populate_sysroot[noexec] = True
 
 do_deploy() {
     # Deploy to ${VCONTAINER_RUNTIME}/<arch> subdirectory
diff --git a/recipes-containers/vcontainer/vdkr-rootfs-image.bb b/recipes-containers/vcontainer/vdkr-rootfs-image.bb
index 074de930..cbb5c104 100644
--- a/recipes-containers/vcontainer/vdkr-rootfs-image.bb
+++ b/recipes-containers/vcontainer/vdkr-rootfs-image.bb
@@ -38,7 +38,7 @@ do_rootfs[file-checksums] += "${THISDIR}/files/vxn-init.sh:True"
 VCONTAINER_FORCE_BUILD ?= ""
 python () {
     if d.getVar('VCONTAINER_FORCE_BUILD') == '1':
-        d.setVarFlag('do_rootfs', 'nostamp', '1')
+        d.setVarFlag('do_rootfs', 'nostamp', True)
 }
 
 # Inherit from core-image-minimal for a minimal base
diff --git a/recipes-containers/vcontainer/vpdmn-rootfs-image.bb b/recipes-containers/vcontainer/vpdmn-rootfs-image.bb
index d0570935..3346efce 100644
--- a/recipes-containers/vcontainer/vpdmn-rootfs-image.bb
+++ b/recipes-containers/vcontainer/vpdmn-rootfs-image.bb
@@ -32,7 +32,7 @@ do_rootfs[file-checksums] += "${THISDIR}/files/vxn-init.sh:True"
 VCONTAINER_FORCE_BUILD ?= ""
 python () {
     if d.getVar('VCONTAINER_FORCE_BUILD') == '1':
-        d.setVarFlag('do_rootfs', 'nostamp', '1')
+        d.setVarFlag('do_rootfs', 'nostamp', True)
 }
 
 # Inherit from core-image-minimal for a minimal base
diff --git a/recipes-core/vxn/vxn-initramfs-create.inc b/recipes-core/vxn/vxn-initramfs-create.inc
index bde8bba9..bf2e2b9a 100644
--- a/recipes-core/vxn/vxn-initramfs-create.inc
+++ b/recipes-core/vxn/vxn-initramfs-create.inc
@@ -42,8 +42,8 @@ VXN_RUNTIME ?= "vdkr"
 # Always rebuild - init script injection must not be sstate-cached
 # because the rootfs.img content comes from the deploy dir (untracked)
 SSTATE_SKIP_CREATION = "1"
-do_compile[nostamp] = "1"
-do_deploy[nostamp] = "1"
+do_compile[nostamp] = True
+do_deploy[nostamp] = True
 
 python () {
 
@@ -170,13 +170,13 @@ do_compile() {
 # This is a deploy-only recipe - no packages produced.
 # PACKAGES="" prevents the rootfs task from looking for package manifests.
 PACKAGES = ""
-do_install[noexec] = "1"
-do_package[noexec] = "1"
-do_packagedata[noexec] = "1"
-do_package_write_rpm[noexec] = "1"
-do_package_write_ipk[noexec] = "1"
-do_package_write_deb[noexec] = "1"
-do_populate_sysroot[noexec] = "1"
+do_install[noexec] = True
+do_package[noexec] = True
+do_packagedata[noexec] = True
+do_package_write_rpm[noexec] = True
+do_package_write_ipk[noexec] = True
+do_package_write_deb[noexec] = True
+do_populate_sysroot[noexec] = True
 
 do_deploy() {
     install -d ${DEPLOYDIR}/vxn/${BLOB_ARCH}
diff --git a/recipes-devtools/go/go-cli_git.bb b/recipes-devtools/go/go-cli_git.bb
index 803cbe17..ca88f259 100644
--- a/recipes-devtools/go/go-cli_git.bb
+++ b/recipes-devtools/go/go-cli_git.bb
@@ -15,8 +15,8 @@ PV = "2.27.7+git"
 inherit meta-virt-depreciated-warning
 
 # Source-only package, no compilation needed
-do_compile[noexec] = "1"
-do_configure[noexec] = "1"
+do_compile[noexec] = True
+do_configure[noexec] = True
 
 do_install() {
 	install -d ${D}${prefix}/local/go/src/${PKG_NAME}
diff --git a/recipes-devtools/go/go-mux_git.bb b/recipes-devtools/go/go-mux_git.bb
index e1e0e7ef..2e69cc8d 100644
--- a/recipes-devtools/go/go-mux_git.bb
+++ b/recipes-devtools/go/go-mux_git.bb
@@ -14,8 +14,8 @@ PV = "1.8.1+git"
 
 inherit meta-virt-depreciated-warning
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
 	install -d ${D}${prefix}/local/go/src/${PKG_NAME}
diff --git a/recipes-extended/cockpit-machines/cockpit-machines_355.bb b/recipes-extended/cockpit-machines/cockpit-machines_355.bb
index d5e4a93e..706479aa 100644
--- a/recipes-extended/cockpit-machines/cockpit-machines_355.bb
+++ b/recipes-extended/cockpit-machines/cockpit-machines_355.bb
@@ -24,8 +24,8 @@ RDEPENDS:${PN} += "cockpit libvirt-dbus pciutils virt-manager-install"
 
 REQUIRED_DISTRO_FEATURES = "systemd pam"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install() {
     install -d ${D}${datadir}/cockpit/machines
diff --git a/recipes-extended/rootlesskit/rootlesskit_git.bb b/recipes-extended/rootlesskit/rootlesskit_git.bb
index 6d6d6b6c..1fbfaf25 100644
--- a/recipes-extended/rootlesskit/rootlesskit_git.bb
+++ b/recipes-extended/rootlesskit/rootlesskit_git.bb
@@ -52,7 +52,7 @@ inherit go-mod-discovery
 
 BB_GIT_SHALLOW = "1"
 
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 EXTRA_OEMAKE = " \
      PREFIX=${prefix} BINDIR=${bindir} LIBEXECDIR=${libexecdir} \
diff --git a/recipes-kernel/linux/yocto-cfg-fragments-6.18.bb b/recipes-kernel/linux/yocto-cfg-fragments-6.18.bb
index b84caf74..31eec3e9 100644
--- a/recipes-kernel/linux/yocto-cfg-fragments-6.18.bb
+++ b/recipes-kernel/linux/yocto-cfg-fragments-6.18.bb
@@ -8,8 +8,8 @@ SECTION = "devel"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 INHIBIT_DEFAULT_DEPS = "1"
 
 LINUX_VERSION ?= "6.18"
diff --git a/recipes-kernel/linux/yocto-cfg-fragments-7.2.bb b/recipes-kernel/linux/yocto-cfg-fragments-7.2.bb
index bf5276f1..8f9007ac 100644
--- a/recipes-kernel/linux/yocto-cfg-fragments-7.2.bb
+++ b/recipes-kernel/linux/yocto-cfg-fragments-7.2.bb
@@ -8,8 +8,8 @@ SECTION = "devel"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 INHIBIT_DEFAULT_DEPS = "1"
 
 LINUX_VERSION ?= "7.2"
