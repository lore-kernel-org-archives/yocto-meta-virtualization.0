Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18734.1798156143666519510
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 15:49:03 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.221.42, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1918593f8f.0
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 15:49:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156142; x=1798760942;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TR/B6hdUX89hkG3XOcKV4eofXQ2AQsIu0fjihKHP1Zs=;
        b=iliWH7qTIDmIAgSRtQVSD/JPu6BBl2MsoPJZCTI2Ur/XOt0J1uH5a0yAqoZE7qtDp2
         FbceDf+fJIfWYXNya/YHBHB7vDZ6MVp23w/5NWt+AGDiO9OFgqU4UafNRr7sxrdA2ndh
         uDIYjVmUbGrHHob11CRQlReCYWfdmZ+7YSdiYru/OezJNAbKUNTTUkixwMYSVQQCQGov
         1VApf0jhXxAcSn+eeZ2tnQUsA8V9jJ3TBkgyEwfadxx5DRWssnQwTqb3gp76nWWpM/aw
         vpECcBzsAYdiQbyAwBHk3UrzOE5AoECoxxh5VnBwPjqvpyKOeCU75u7tfgLMcBdV3flI
         JzBg==
X-Gm-Message-State: AB4q+uEyrcm9q+o69iKQASQ7itDRMz3S9cYk8mwWNuXZoPHYij973Tcr
	HKasGbSdyPOsKz0XBVM+/qkZRKqszvVYsmvIdr980R4ifPEh/KFg8t4K
X-Gm-Gg: AZFdTZcxHu91EKMccvrz6beUX83ZHII/VccAsaSTj1fe2eLRwFHbCqHkyFe4TBVkjju
	gIpfwWglAhgeHH3FpVsKvRLaYw5ODQs4KepW545rEIOeqVSD/IswYIpsnSrX/3bPddCX8imxRRl
	l9YhR5/YtGgJQnzB7tyAeVF2X1C9aFCEd3o3eQxSo9ucW+wzX8v+fZUS6mmbtKn5cpM1IAGak8+
	aCLzzUBTrtcvJj8OqCBOuKSoRqKhNz8WnUmTS8W3Dbtwp/InjoTkhMEYWKzglnU94OvBKXCrIwD
	gMuRRNX8FXT7Yaf5xGn5lTzpU/gF97ucb+mqNRfaAlI6KzGWkGRJTZAb+p7R5rRwTTd+yL9PNoS
	RvnrWjMQj1VIKyvtOqavULz3rDT3MhtZBBAVbM0ylz3qMa3ijkAGgJJVTO/L9zwQPbp9cc/7PSb
	b/gPmDmMdOo1JDmbOSf78M/WjYE+LCpYRhCzY8StC/qs+HQOSB5h2A+5PvVHOWaHcQO+C6ry9Nz
	XOmvKcZS+SBpqUCUCaGKZ2rKVIrmO97NEP3YYDg6GU/OJ/ryMfxd4DQ9qt1fBFEywnopRudc59e
	oOm2cE8dRI4KQBBUQMYQWFYqAnkxkHtFJKE5zoxFwit6qxat8jeUDyaVWSRZJI+TzHDpVXUUFmD
	p1ebBBBI3N1BGgWWPbfprio9PgFFEW+wphWAdLaJHODKoIGYfexUPJEZ7FtewxL+RzorwQUy9Bn
	Su3gS7fE4BJRzdegEvoIzzEdp8WyYohQnY98o=
X-Received: by 2002:a05:6000:2885:b0:4f1:5673:9c17 with SMTP id ffacd0b85a97d-4f156739e6dmr1889421f8f.19.1798156141942;
        Thu, 24 Dec 2026 15:49:01 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24766796f8f.34.2026.12.24.15.49.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:49:01 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Fri, 25 Dec 2026 00:49:01 +0100
Subject: [meta-virtualization][PATCH] crun: update to 1.32
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-crun-1-32-v1-1-8a65b20420c4@roosesweb.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQ6CMAwA0F9ZeqYJKxF1v0I4zK1ojQ7TbYRI+
 HejHt/lbZBZhTM4s4HyIlnmBM7YxkC4+XRllAjOALXUW6IDBq0JLXaEMdp47M+ntpsYGgMv5Un
 W3zWMf+d6uXMo32B4cvG4iJbqH/L2ReY0wr5/ALNnBs+CAAAA
X-Change-ID: 20261225-crun-1-32-dd1d769803fe
To: meta-virtualization@lists.yoctoproject.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798156141; l=5196;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=1bDpSrZ4XPmfbio/6j5rh99gx4EikFBr7LeOSG442vs=;
 b=g4M+u6BxO3iHWtXxDRXWMo/RiMC87Xqa0/HM2B96Ydh1uG9XUHmnNwTPd+JXUjupLhv47SBpf
 ZkepGG0AKMuDzgqd/6LxsmI/w4DnKuEXtHgrRGdulAsNOYVkUt9Fo6i
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 23:49:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10256

This fixes CVE-2026-133553: with a race in the handling of tmpcopyup, a
container that shares a writable volume with a container that is being
created can make crun write to files of the host. crun 0.9 to 1.31 is
affected.

The versions of libocispec and its submodules did not change.

Bumping crun to version 1.32, which comprises the following commits:

    c5854df6 NEWS: tag 1.32
    2d692c7d linux: do not reopen the notify socket target by name
    0b30c96f linux: apply recursive mount options through the mount fd
    c08854c7 linux: copy up tmpcopyup content through the new mount fd
    92f3e74f AGENTS.md: do not add agent signatures
    986e28b9 linux: do not follow a rootfs /dev symlink
    a8ba4f56 tests: add tests for config paths referring to inherited fds
    3a929216 run, create: keep inherited fds open until setup
    1aeeaa31 run: clear ONLCR before the container can write to the terminal
    674ca22e linux: keep the init dumpable without CAP_SYS_PTRACE
    c8ccf7db exec: do not fail if the container rlimits can not be set
    3e727bf5 criu: make criu_set_lsm_mount_context optional
    78807d94 ci: add old kernel jobs
    68505662 tests: fix systemctl_show for systemd < 246
    56d316bc tests: skip blkio weight tests if not available
    7409d320 tests/exec-cpu-affinity: fix for kernels before 6.2
    4920c87c io_priority: do not require linux/ioprio.h
    a216e25e tests: skip tests needing a newer kernel
    a3b78dfb tests: skip rro and idmapped mounts without mount_setattr
    66a8dc4a tests: skip mounts add tests without mount_setattr
    c4ae1762 linux: bind mount a symlink with dest-nofollow without mount_setattr
    fdadafd0 linux: clone bind mount sources without mount_setattr
    61638737 linux: fix devices in a user namespace without mount_setattr
    2cc1eb0f linux: make /sys submounts read-only without mount_setattr
    7e3c8dee linux: retry tmpfs mount with nr_inodes=2
    13614557 linux: do not create a PID namespace that was not requested
    785f842e tests: check a cgroup2 mount with a mount label
    f3d0dad9 linux: do not use a mount label for cgroup mounts
    9ece7434 utils: do not wait for the child if timeout is not positive
    de85aa41 container: reject negative hook timeout
    4395c296 ebpf: use a smaller device rule table before Linux 5.15
    d1c81ef3 utils: fix build without STATX_MNT_ID
    fb590e10 ci: run the tests on a cgroup v1 host
    f02f99a9 tests: skip systemd-cgroups-path-def-slice for rootless on cgroup v1
    7118f565 tests: skip tests using os.unshare with older Python
    6adea664 tests/test_delete: fix test_simple_delete for cgroup v1
    313d4935 tests/null-config-values: fix for cgroup v1
    83dfccc2 tests: skip cgroup-v1-subsystems when rootless
    31851380 tests: skip cgroup-cpu-realtime with no RT_GROUP_SCHED
    64f02f72 cgroup-systemd: fix NULL dereference on cgroup v1
    de53a7e5 cgroup-setup: fix rootless containers on cgroup v1
    b17d8334 linux: honor the ro option of a cgroup mount on cgroup v1
    80777ddb cgroup-systemd: fix rootless crash on cgroup v1
    f8d08426 Switch to multihost pipeline
    76d864c4 scheduler: add support for SCHED_EXT
    397cabac plans/tmt: pin the imported tmt plan
    e0f01d08 linux: allow get_bind_mount() fallback in process_single_mount()

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
crun 1.32 was released on 2026-12-18 and fixes CVE-2026-133553 (high):
https://github.com/containers/crun/security/advisories/GHSA-pr58-cg48-f76c

Tested on master with nodistro and systemd: crun builds for qemux86-64 and
qemuarm64. On x86-64 I also ran it in QEMU with podman, normal containers and
containers with the krun handler. That was my own image with my libkrun
series on top of this version. It was not started on arm64.

The recipe has no ptest, and this patch does not add one.
---
 recipes-containers/crun/crun_git.bb | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-containers/crun/crun_git.bb b/recipes-containers/crun/crun_git.bb
index dfb82e7a..58eb2ee3 100644
--- a/recipes-containers/crun/crun_git.bb
+++ b/recipes-containers/crun/crun_git.bb
@@ -3,7 +3,7 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 PRIORITY = "optional"
 
-SRCREV_crun = "a0e36a99e65bd8ddd71a648fee893a830589e12b"
+SRCREV_crun = "c5854df6fcc308c181a2381db570f953935132c3"
 SRCREV_libocispec = "48c119f47ba7a9b06da9aa78ecc226981b2e9db9"
 SRCREV_ispec = "4feed4a6674e59d301b9294f187ac46acb2de99f"
 SRCREV_rspec = "daf62c303ae60555e30974117c51e54a74cc54d7"
@@ -19,7 +19,7 @@ SRC_URI = "git://github.com/containers/crun.git;branch=main;name=crun;protocol=h
            file://0002-libocispec-fix-array-items-parsing.patch;patchdir=libocispec \
           "
 
-PV = "1.31+git"
+PV = "1.32+git"
 
 inherit autotools-brokensep pkgconfig features_check
 

---
base-commit: 7195b76ca5420c47bbeed5b99174c58c5951a0e2
change-id: 20261225-crun-1-32-dd1d769803fe

Best regards,
--  
Thomas Roos <thomas@roosesweb.de>

