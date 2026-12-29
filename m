Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9493.1798561738490254899
 for <meta-virtualization@lists.yoctoproject.org>;
 Tue, 29 Dec 2026 08:28:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=VGPzY9mP;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: benjamin.robin@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 324CC1A1C9E
	for <meta-virtualization@lists.yoctoproject.org>; Tue, 29 Dec 2026 16:28:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EDED160772
	for <meta-virtualization@lists.yoctoproject.org>; Tue, 29 Dec 2026 16:28:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A14F1155006D;
	Tue, 29 Dec 2026 17:28:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798561731; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=PK4r3/QGZ0eeJwHR+fbShE4cKr5DcAmgPyov6gcpA6o=;
	b=VGPzY9mP9zOAdPW3bQMsviWXhj6Lms4Sf/EhjXyXaSd30Jyt60xiThIJOE1ygXBv/Dnv4d
	znX0wiR1S13N7hnmegaxLTkDh6/6y6QQkyE52B1wCf9rFMGyQGE1bA/Rg/Sns1N+F7a1Pe
	BRFcja2jaiOhSr2s7BUHLxpfnFK734P0znZ4ChFPh7/GrW654waj0ejX+D+zIKULpuMeL/
	1dlhZ6574FWXtRhVWp7drE8/gGS2R05ne00eeE7QKX3q0sHdr1Tt0JYzUibSXDB/gLRDJm
	dU2C6QdE5rT4R/NWiA++C10utcg9Yu41XITfOrDWfWZtQLK7nvn9r2xCa9ojmg==
From: "Benjamin Robin (Schneider Electric)" <benjamin.robin@bootlin.com>
Date: Tue, 29 Dec 2026 17:28:45 +0100
Subject: [scarthgap][PATCH] containerd: update to v2.0.15
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-containerd-update-2-0-15-v1-1-8d7722868cc5@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMMQ7CMAxA0atUnrHUmAQEV6k6hMRtzZBGcYqQq
 t6dAOMb/t9BuQgr3LsdCr9EZU0N5tRBWHyaGSU2A/V0MUQ3DGuqXhKXiFuOvjIS9mgcWmvdmWJ
 wVzdBy3PhSd6/9TD+rdvjyaF+f4MGX+oy+zzCcXwAfQ+LcocAAAA=
X-Change-ID: 20261229-containerd-update-2-0-15-444532dc575f
To: meta-virtualization@lists.yoctoproject.org
Cc: olivier.benjamin@bootlin.com, miguel.gazquez@bootlin.com, 
 thomas.petazzoni@bootlin.com, 
 "Benjamin Robin (Schneider Electric)" <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Tue, 29 Dec 2026 16:29:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10258

Bumping containerd to version v2.0.15, which comprises the following
commits since v2.0.10:

ac3d9297a4a3 Prepare release notes for v2.0.15
898fa535c0d2 bump github.com/containerd/callscreen@v0.1.0
0903ba05f2f8 remotes/docker/config: use strconv.FormatBool
bc646768d40d containerd-stress: screen image pulls
c863769180cd ctr: screen registry requests by default
85624fa4c7a4 cri: add enforce_local_pull_destination_policy
353661936811 transfer: add enforce_destination_policy config
bdeb29260954 remotes/docker: add destination policy support
7ef429a509b8 move host tlsconfig update to a separate function
fae1bf98ab89 wrong explicitTLS value when dialTimeout is set
3afd2bd3c9a4 cri: cache transports in registryHosts
c95b11b1ac36 cri: copy slice in registryEndpoints
2de8a4c82333 CI: update Fedora to 45
d0d0de42df09 integration: deflake TestFailFastWhenConnectShim
663f02ff2f29 client: restrict checkpoint runtime selection
ad68c0c8dc44 docs: describe the annotations passed to the sandbox controller
2633303d9074 cri: pass pod annotations to the sandbox controller
071064528326 set annotations parameter in CreateSandbox request
a922597f728f runtime: invoke shim.Delete when connection is closed
3e6d4fec7a15 contrib/apparmor: Deny AF_VSOCK sockets in default container profile
efc93108ce0a contrib/apparmor: Deny AF_ALG sockets in default container profile
5092f25399d8 docker: fetch only from hosts with pull capability
a0cc25d69004 vendor: github.com/go-jose/go-jose/v4 v4.1.7 (security)
904c83820e26 vendor: github.com/go-jose/go-jose/v4 v4.1.6 (security)
d976fa7e8d56 vendor: github.com/go-jose/go-jose/v4 v4.1.5
eb3943cc6bfe go.mod: github.com/moby/sys/user v0.5.1
431e45474108 update to go1.26.11
eb7ad9db4875 go.mod: github.com/gorilla/websocket v1.5.1
fb838e813045 go.mod: golang.org/x/net v0.60.0
676045164549 go.mod: github.com/moby/sys/user v0.4.1
2a78bb166489 pkg/oci: update TestOpenUserFileCapsReads to use newlined data
a7ceef63ed6a go.mod: github.com/klauspost/compress v1.20.2
6815e72d5884 go.mod: go.opentelemetry.io/otel v1.47.0
ed60e46a8391 core/runtime/v2: remove uses of otelgrpc.UnaryClientInterceptor
6d236b212f3b Update to go1.26.9
f46458e2b777 Bump Go to 1.26.0
c47406f06fe0 fix linter issues
2bae78366012 overlay: use userxattr on tmpfs when it supports user xattrs
91b917ee3f27 script/vm: install kernel-modules-extra from the image's point release
09604a85e654 apparmor: allow signals and ptrace for unconfined stacked peers
05f5b038c93e remotes/docker: close request body when authorization fails
5ea335bfd699 overlay: don't override a configured index mount option
a8862db5547a fixes for runtime_platforms migration
228f3ab28a2b core/unpack: bound layer fetch concurrency
ddd7d5bc4f50 core/unpack: bound queued layer references
70046e05ff64 core/images: move traversal limits to an internal package
22c79d183096 fixes nil config flakes for spec and runtimeoptions
d314e3253e25 workflows: pin runner to ubuntu-24.04
4cffe8296c0c ci: retry limactl start on VM boot failure
03cf8c0f2b4b script/vm: mask systemd-tmpfiles-clean.timer
ac1af6eb3cf2 workflows: update release actions to Node 24
30145a48d25f Prepare release notes for v2.0.14
21fd0a996b9c content, remotes: bound reads to expected size
eb878c296ff4 script/critest.sh: always skip OOMKilled on systemd cgroup
95be879a5c21 *: skip critest OOMKilled testcase for systemd cgroup
9101dc4e31cd integration/client: fix TestContainerExecLargeOutputWithTTY
16e119c179d3 ci:fix ci TestContainerExecLargeOutputWithTTY panic
85b6459b2488 cri: should not follow log file
1e0b4964e3f5 core/unpack: tighten comments around id-mapping label filtering
6e92298203f0 core/unpack: don't honor id-mapping labels from image annotations
1183551f12e8 seccomp: Use an allow-list for socket domains
29ab0dcca0ad [CI] Prevents triggering of an inactive issue/PR check for forked repository.
23c28d68ce44 Makefile: remove go mod download from integration
4b397616648d ci: skip linters steps in private repositories
db335dfa0d70 workflows: skip non-CI jobs in private forks
87c035016f8a Prepare release notes for v2.0.13
2dbcee240ed7 Bound Walk references
a2e7a37e0c34 Bound Dispatch concurrency and references
16ba4910feb5 pkg/oci: mask thermal interrupt info
6850f41724f9 core/unpack: fetch layers of every config-sharing manifest
d6a01e72ab3f Prepare release notes for v2.0.12
56058341cb9f Set SystemTemp env var to config temp on Windows
eebea8c4c912 cri: cancel ExecSync IO drain on context cancellation
6c060c9525bd archive: skip redundant opaque whiteout walks
88c95d56da27 core/remotes/docker: normalize descriptor URL origins
7711c3d21889 core/remotes/docker: strip sensitive headers on desc.urls fetch
84c6caa67d38 ctr: add --scrub-logs flag for Windows
5fcdfaab2222 cri/config: use ScrubLogs by default on Windows
b452f285600b ci: bound Go fuzzing by execution count
a15448870588 CI: migrate Vagrant to Lima
71a73c8a0f38 remotes: surface OCI error body on HEAD 403 via GET fallback
24a2ac9db444 Prepare release notes for v2.0.11
8f0774f1a0c7 Update go to 1.26.5/1.25.12
f89266ecb9d2 ci: pin fog-json to resolve gem conflict
179b642d662d fix:avoid content storage pollution by limiting the fallback on ref resolution

Signed-off-by: Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>
---
 recipes-containers/containerd/containerd-opencontainers_git.bb | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/recipes-containers/containerd/containerd-opencontainers_git.bb b/recipes-containers/containerd/containerd-opencontainers_git.bb
index bd2a9117b098..6c6f6a45aac3 100644
--- a/recipes-containers/containerd/containerd-opencontainers_git.bb
+++ b/recipes-containers/containerd/containerd-opencontainers_git.bb
@@ -5,7 +5,7 @@ DESCRIPTION = "containerd is a daemon to control runC, built for performance and
                support as well as checkpoint and restore for cloning and live migration of containers."
 
 
-SRCREV = "ffa3ba0cfc08e443758c01c73a69db403d31ad1b"
+SRCREV = "b21075224aa87239b0dbb2e1a84217256a47250c"
 SRC_URI = "git://github.com/containerd/containerd;branch=release/2.0;protocol=https;destsuffix=git/src/github.com/containerd/containerd/v2 \
            file://0001-Makefile-allow-GO_BUILD_FLAGS-to-be-externally-speci.patch \
            file://0001-build-don-t-use-gcflags-to-define-trimpath.patch \
@@ -15,8 +15,8 @@ SRC_URI = "git://github.com/containerd/containerd;branch=release/2.0;protocol=ht
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=1269f40c0d099c21a871163984590d89"
 
-CONTAINERD_VERSION = "v2.0.10"
-CVE_VERSION = "2.0.10"
+CONTAINERD_VERSION = "v2.0.15"
+CVE_VERSION = "2.0.15"
 
 # EXTRA_OEMAKE += "GODEBUG=1"
 

---
base-commit: d14f92df630ea4d7e77b1fc0504c837db9c72611
change-id: 20261229-containerd-update-2-0-15-444532dc575f

Best regards,
--  
Benjamin Robin (Schneider Electric) <benjamin.robin@bootlin.com>

