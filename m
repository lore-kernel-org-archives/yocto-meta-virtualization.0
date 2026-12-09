Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3607.1796793178886640655
 for <meta-virtualization@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 21:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=M4bhMxFA;
 spf=pass (domain: cisco.com, ip: 173.38.203.53, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=29027; q=dns/txt;
  s=iport01; t=1796793179; x=1798002779;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=cfCwZLY9xFxeYTOCqoPcc80uopH7QceQJwBqpswHFnI=;
  b=M4bhMxFAyEhUp0Rm3t55/JoYHQpsn4K70QHjTLdHHRwuto9H8Fddxyls
   wtsnMrhNg3gAN44/YQfQeCcadx+YMkdxoDPXviH7pN/4Xolry/6OzLKDZ
   Hy3vzqIdEzOyHEAzyO1ZlzRmGtrDw6imnsOQmPp8mITGUCY8k5DFn+/+t
   asDpx34aVzdmaQkGjdlq4wzMmMmXmUqwnowvv4gPnONYq81ubkJtg2hh9
   5d9WlIpP3dZhkP/98a0KoSPz33lBo0Izgt33WipBNeCppkV6kzKp7DVFC
   2bHL54Nv/n2iAlL9UZm58uO9TNBb83tnLkjWZ9kSzFFL0yaqIvHDNrztk
   A==;
X-CSE-ConnectionGUID: KbrvZLVsQpON14f7lpgRTA==
X-CSE-MsgGUID: UJWymohZS7qTpXfiDMU5Bg==
X-IPAS-Result: =?us-ascii?q?A0BIAgBv4hhr/9BK/pBSCB4BAQsSDIIFC4JXdWBDSQOEV?=
 =?us-ascii?q?o9TgiGBFpA9gVSLBYF+DwEBAQ9EDQQBAZMrAiY0CQ4BAgQDAgMBAQEBAQEBA?=
 =?us-ascii?q?QEBAQEKAQEFAQEBAgEHBYEOE4ZPDZASASAJDwE0DTEDAQIDAiYCLSMhgwIBg?=
 =?us-ascii?q?nQDEbtfeoEygQGEftlLgWgBCxQBgQouhUKDIAGFBl0YAYR+JxuBSUSBFYJ0d?=
 =?us-ascii?q?oEFgVwCgScShAOCSCIEgg2BIYFUHm2CFYluAoFIigNIgQIcA1ksAVUTDQoLB?=
 =?us-ascii?q?wWBaAM1EioVbjIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmXiGBBoF2AoJQggACA?=
 =?us-ascii?q?UZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhCAINDHI5EDAcJ?=
 =?us-ascii?q?C8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxMYDUgRLDcVGQQ9AW4HlSyCL?=
 =?us-ascii?q?iVGBgEBFRtKCgkBKyINJT0HAzIXGQgDGAwPDSASkmARkBWCIYE1n1yELYwll?=
 =?us-ascii?q?TsaM4QEgVeSQ5EvgSYLmH2LOIJTlTgHJwYLXYRrgWg8gVkzGggbFYMiCUoZD?=
 =?us-ascii?q?4EcjQ8DCwuDYIUTgkTHBCcyCwMvAQEHAgcCDAMLgWiQAAImBAOBUQEB?=
IronPort-Data: A9a23:jI2ec6Af+WnzMhVW/33iw5YqxClBgxIJ4kV8jS/XYbTApDshhTwOx
 zMYCzqAPf7cZjOmKt0gbo6/oxwPuJXQmtNgOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9imYtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE4P90EnMSA5Yh4sFRWD1Aq
 vgAJwoxR0XW7w626OrTpuhEj8k5ac2uN4QFtzQ4knfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWoHgBfoO3WjPn8GFYg3kOqAjXjkeDoeo1WQzUYyyzaIlFMugeC1WDbTUuGoetRQmUaqn
 T3fw3zJDBA2EeHC4zXQpxpAgceKx0sXQrk6EbCk/7t0gUeP22UXCQ8fSVq8p9G9i1WiQJROL
 EcI/TI0qqo//1DtScPyNyBUu1aNswRZX59bFPc3rVnSjKHV+A2eQGMDS1atdeAbiSP/fhRyv
 nfhoj8jLWUHXGG9IZ5FyoqpkA==
IronPort-HdrOrdr: A9a23:sB0A1azKVjDC0qKaOMX/KrPwGr1zdoMgy1knxilNoHtuA6mlfq
 GV7ZYmPHDP5gr5NEtMpTniAtjifZqjz/9ICOAqVN/INjUO01HGEGgN1+ffKkXbexHWx6p6yb
 pqdbR4BZnbCFh3itu/3SyDeuxQpOVuNMuT9IHjJ7AHd3AMV51d
X-Talos-CUID: =?us-ascii?q?9a23=3AaaW0dWu1j3vRXu0/ibmhP4Xi6IsGeGfD/lPuOHa?=
 =?us-ascii?q?gLkAwFLPKTUefwp9Nxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AOts55w2xrtPE4k4hKrNraR/y0jUj3oaRGUUKkac?=
 =?us-ascii?q?95NC4LRx+Ohu4sWmdTdpy?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="63077900"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 05:12:55 +0000
Received: from sjc-ads-9369.cisco.com (sjc-ads-9369.cisco.com [10.30.212.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id 8BE4D18000219
	for <meta-virtualization@lists.yoctoproject.org>; Wed,  9 Dec 2026 05:12:54 +0000 (GMT)
Received: by sjc-ads-9369.cisco.com (Postfix, from userid 1889728)
	id 3D355CCA796; Tue,  8 Dec 2026 21:12:53 -0800 (PST)
From: Yogita Urade <yurade@cisco.com>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization][wrynose][PATCH 1/2]  docker-moby: Fix CVE-2026-135124
Date: Tue,  8 Dec 2026 21:12:51 -0800
Message-Id: <20261209051252.1009576-1-yurade@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-9369.cisco.com [10.30.212.133];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 10.30.212.133, sjc-ads-9369.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:13:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10217
Content-Type: text/plain; charset="utf-8"

Before the fix, the daemon temporarily bind-mounted container volumes
into the docker cp filesystem view and then applied read-only flags
through a path inside the container filesystem. A concurrent change
could leave the intended mount writable during archive extraction [4].

Backport the Docker Engine 29.10.1 release-branch changes as three
patches. Part 1 prepares mounts at a daemon-private staging path
before moving them to the pinned destination [1]. Part 2 carries
nested mount-target handling [2]. Part 3 preserves rootless remount
flags on the staged bind [3].

[1] https://github.com/moby/moby/commit/e17039638ff300b76310efda00c4bfff6bbdced5
[2] https://github.com/moby/moby/commit/7420e6240935b25644155447a3197a25af703d35
[3] https://github.com/moby/moby/commit/fbd19453fd0b175733b22983a983c018509c2611
[4] https://github.com/moby/moby/security/advisories/GHSA-vfmq-r373-x89f

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 recipes-containers/docker/docker-moby_git.bb  |   3 +
 .../docker/files/CVE-2026-135124_p1.patch     | 284 ++++++++++++++++++
 .../docker/files/CVE-2026-135124_p2.patch     | 234 +++++++++++++++
 .../docker/files/CVE-2026-135124_p3.patch     | 156 ++++++++++
 4 files changed, 677 insertions(+)
 create mode 100644 recipes-containers/docker/files/CVE-2026-135124_p1.patch
 create mode 100644 recipes-containers/docker/files/CVE-2026-135124_p2.patch
 create mode 100644 recipes-containers/docker/files/CVE-2026-135124_p3.patch

diff --git a/recipes-containers/docker/docker-moby_git.bb b/recipes-containers/docker/docker-moby_git.bb
index 276b3e79..6a79b5e1 100644
--- a/recipes-containers/docker/docker-moby_git.bb
+++ b/recipes-containers/docker/docker-moby_git.bb
@@ -67,6 +67,9 @@ SRC_URI = "\
         file://CVE-2026-17106_p2.patch;patchdir=src/import \
         file://CVE-2026-115538.patch;patchdir=src/import \
         file://CVE-2026-115539.patch;patchdir=src/import \
+        file://CVE-2026-135124_p1.patch;patchdir=src/import \
+        file://CVE-2026-135124_p2.patch;patchdir=src/import \
+        file://CVE-2026-135124_p3.patch;patchdir=src/import \
 	"
 
 DOCKER_COMMIT = "${SRCREV_moby}"
diff --git a/recipes-containers/docker/files/CVE-2026-135124_p1.patch b/recipes-containers/docker/files/CVE-2026-135124_p1.patch
new file mode 100644
index 00000000..88968985
--- /dev/null
+++ b/recipes-containers/docker/files/CVE-2026-135124_p1.patch
@@ -0,0 +1,284 @@
+From e17039638ff300b76310efda00c4bfff6bbdced5 Mon Sep 17 00:00:00 2001
+From: Paweł Gronowski <pawel.gronowski@docker.com>
+Date: Tue, 17 Nov 2026 20:33:28 +0100
+Subject: [PATCH] daemon: Prepare docker cp mounts in a private staging directory
+
+openContainerFS now binds each mount source onto a stub in a
+daemon-private staging directory, applies the mount flags there, and
+moves the result onto the target with MS_MOVE.
+
+This prevents a process in a running container from making a read-only
+bind mount writable for the duration of a docker cp into that container,
+letting the extracted archive modify host files behind the bind.
+
+CVE: CVE-2026-135124
+Upstream-Status: Backport [https://github.com/moby/moby/commit/e17039638ff300b76310efda00c4bfff6bbdced5]
+
+Backport Changes:
+- Adapt the Docker Engine 29.10.1 release-branch commit to Wrynose's inline
+  mount logic. Validate the existing options and apply read-only flags and
+  private propagation at the daemon-private staging path before moving the
+  mount to the pinned target with MS_MOVE.
+- Keep the upstream staging-fix integration test and its archive/tar import.
+  Add the io and golang.org/x/sys/unix imports missing on Wrynose.
+
+Signed-off-by: Paweł Gronowski <pawel.gronowski@docker.com>
+(cherry picked from commit da498ae1b6dd02a9d5ada0a673f44e024c0a3f99)
+Signed-off-by: Paweł Gronowski <pawel.gronowski@docker.com>
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ daemon/containerfs_linux.go              |  85 +++++++++++++-------------
+ integration/container/copy_linux_test.go | 100 +++++++++++++++++++++++++++++++
+ 2 files changed, 144 insertions(+), 41 deletions(-)
+
+diff --git a/daemon/containerfs_linux.go b/daemon/containerfs_linux.go
+index 62e77c80a6..25d1e08a36 100644
+--- a/daemon/containerfs_linux.go
++++ b/daemon/containerfs_linux.go
+@@ -81,6 +81,27 @@ func (daemon *Daemon) openContainerFS(ctr *container.Container) (_ *containerFSV
+ 		}
+ 	}()
+ 
++	// Create the staging mountpoints in the daemon's private temp directory.
++	// Only the worker namespace mounts on them, even if setup fails.
++	var stageDir, stageFile string
++	if len(mounts) > 0 {
++		stageDir, err = os.MkdirTemp("", "docker-containerfs-")
++		if err != nil {
++			return nil, err
++		}
++		defer os.Remove(stageDir)
++
++		f, err := os.CreateTemp("", "docker-containerfs-")
++		if err != nil {
++			return nil, err
++		}
++		stageFile = f.Name()
++		defer os.Remove(stageFile)
++		if err := f.Close(); err != nil {
++			return nil, err
++		}
++	}
++
+ 	// Setup in initial mount namespace complete. We're ready to unshare the
+ 	// mount namespace and bind the volume mounts into that private view of
+ 	// the container FS.
+@@ -122,7 +143,10 @@ func (daemon *Daemon) openContainerFS(ctr *container.Container) (_ *containerFSV
+ 				if err := createIfNotExists(root, relDest, stat.IsDir()); err != nil {
+ 					return err
+ 				}
+-
++				stub := stageFile
++				if stat.IsDir() {
++					stub = stageDir
++				}
+ 				bindMode := "rbind"
+ 				if m.NonRecursive {
+ 					bindMode = "bind"
+@@ -139,62 +163,41 @@ func (daemon *Daemon) openContainerFS(ctr *container.Container) (_ *containerFSV
+ 					return errors.New("options conflict: ReadOnlyNonRecursive && ReadOnlyForceRecursive")
+ 				}
+ 
+-				// Open the mount target through os.Root so we have a
+-				// file descriptor pinning the resolved inode. Using
+-				// /proc/self/fd/<fd> as the mount target prevents any
+-				// subsequent symlink swap from redirecting the mount.
+-				targetFile, err := root.Open(relDest)
+-				if err != nil {
+-					return fmt.Errorf("open mount target %q: %w", m.Destination, err)
+-				}
+-				targetPath := "/proc/self/fd/" + strconv.FormatUint(uint64(targetFile.Fd()), 10)
+-
+-				// The kernel rejects remount and propagation-change syscalls
+-				// when the target is a /proc/self/fd path. Only the initial
+-				// bind mount works on such paths, so we perform that via the
+-				// fd path for TOCTOU safety and then resolve the real path for
+-				// the read-only remount and propagation change.
+-				if err := mount.Mount(m.Source, targetPath, "", bindMode); err != nil {
+-					targetFile.Close()
++				// Mount and apply all flags on a daemon-private staging path.
++				// The container cannot replace this path while the mount is
++				// being prepared.
++				if err := mount.Mount(m.Source, stub, "", bindMode); err != nil {
+ 					return err
+ 				}
+-				realPath, err := os.Readlink(targetPath)
+-				if err != nil {
+-					targetFile.Close()
+-					return fmt.Errorf("readlink %s: %w", targetPath, err)
+-				}
+ 				if !m.Writable {
+-					if err := mount.Mount("", realPath, "", "ro,remount,bind"); err != nil {
+-						targetFile.Close()
++					if err := mount.Mount("", stub, "", "ro,remount,bind"); err != nil {
+ 						return err
+ 					}
+ 				}
+-
+-				// openContainerFS() is called for temporary mounts
+-				// outside the container. Soon these will be unmounted
+-				// with lazy unmount option and given we have mounted
+-				// them rbind, all the submounts will propagate if these
+-				// are shared. If daemon is running in host namespace
+-				// and has / as shared then these unmounts will
+-				// propagate and unmount original mount as well. So make
+-				// all these mounts rprivate.  Do not use propagation
+-				// property of volume as that should apply only when
+-				// mounting happens inside the container.
+-				if err := mount.MakeRPrivate(realPath); err != nil {
+-					targetFile.Close()
++				if err := mount.MakeRPrivate(stub); err != nil {
+ 					return err
+ 				}
+-
+ 				if !m.Writable && !m.ReadOnlyNonRecursive {
+-					if err := makeMountRRO(realPath); err != nil {
+-						targetFile.Close()
++					if err := makeMountRRO(stub); err != nil {
+ 						if m.ReadOnlyForceRecursive {
+ 							return err
+ 						}
+ 						log.G(context.TODO()).WithError(err).Debugf("Failed to make %q recursively read-only", m.Destination)
+ 					}
+ 				}
++
++				// Pin the already-resolved target through os.Root, then move the
++				// fully prepared mount onto that inode in one operation.
++				targetFile, err := root.Open(relDest)
++				if err != nil {
++					return fmt.Errorf("open mount target %q: %w", m.Destination, err)
++				}
++				targetPath := "/proc/self/fd/" + strconv.FormatUint(uint64(targetFile.Fd()), 10)
++				err = unix.Mount(stub, targetPath, "", unix.MS_MOVE, "")
+ 				targetFile.Close()
++				if err != nil {
++					return fmt.Errorf("move mount onto %q: %w", m.Destination, err)
++				}
+ 			}
+ 
+ 			return mounttree.SwitchRoot(ctr.BaseFS)
+diff --git a/integration/container/copy_linux_test.go b/integration/container/copy_linux_test.go
+index 10e02dd5ea..8896461c00 100644
+--- a/integration/container/copy_linux_test.go
++++ b/integration/container/copy_linux_test.go
+@@ -1,7 +1,9 @@
+ package container
+ 
+ import (
++	"archive/tar"
+ 	"bytes"
++	"io"
+ 	"os"
+ 	"path/filepath"
+ 	"testing"
+@@ -12,10 +14,108 @@ import (
+ 	"github.com/moby/moby/v2/integration/internal/container"
+ 	"github.com/moby/moby/v2/internal/testutil"
+ 	"github.com/moby/moby/v2/internal/testutil/fakecontext"
++	"golang.org/x/sys/unix"
+ 	"gotest.tools/v3/assert"
+ 	"gotest.tools/v3/skip"
+ )
+ 
++// TestCopyToContainerKeepsBindMountReadOnly checks that a read-only bind mount
++// is never writable while docker cp extracts into the container, even if a
++// process with write access to an ancestor of the mount point races the setup.
++//
++// The ancestors /vol/a and /vol/b live in a writable bind mount. The test
++// swaps them in a tight loop, so a path resolved after the mount was created
++// can lead to the decoy mount at /vol/a/ro instead of the read-only mount at
++// /vol/b/ro.
++func TestCopyToContainerKeepsBindMountReadOnly(t *testing.T) {
++	skip.If(t, testEnv.DaemonInfo.OSType != "linux")
++	skip.If(t, testEnv.IsRemoteDaemon(), "requires access to the bind-mount source")
++	ctx := setupTest(t)
++	apiClient := testEnv.APIClient()
++
++	volDir := testutil.TempDir(t)
++	dirA := filepath.Join(volDir, "a")
++	dirB := filepath.Join(volDir, "b")
++	decoyDir := testutil.TempDir(t)
++	roDir := testutil.TempDir(t)
++
++	// A rootless daemon needs write access to the control directory, the
++	// decoy, and either mountpoint if it is exposed by the swap.
++	for _, dir := range []string{volDir, decoyDir, filepath.Join(dirA, "ro"), filepath.Join(dirB, "ro")} {
++		assert.NilError(t, os.MkdirAll(dir, 0o755))
++		assert.NilError(t, os.Chmod(dir, 0o777))
++	}
++
++	// Mounts are applied in lexical order within a depth, so the decoy
++	// is mounted before the read-only bind.
++	cid := container.Create(ctx, t, apiClient,
++		container.WithBindRaw(volDir+":/vol"),
++		container.WithBindRaw(decoyDir+":/vol/a/ro"),
++		container.WithBindRaw(roDir+":/vol/b/ro:ro"),
++	)
++
++	const content = "from docker cp"
++	copyFile := func(dest, name string) error {
++		t.Helper()
++		var buf bytes.Buffer
++		tw := tar.NewWriter(&buf)
++		assert.NilError(t, tw.WriteHeader(&tar.Header{Name: name, Mode: 0o644, Size: int64(len(content))}))
++		_, err := io.WriteString(tw, content)
++		assert.NilError(t, err)
++		assert.NilError(t, tw.Close())
++
++		_, err = apiClient.CopyToContainer(ctx, cid, client.CopyToContainerOptions{
++			DestinationPath: dest,
++			Content:         &buf,
++		})
++		return err
++	}
++
++	// A working copy into the writable bind shows that failures below come
++	// from the read-only mount, not from a broken setup.
++	assert.NilError(t, copyFile("/vol/", "control"))
++	got, err := os.ReadFile(filepath.Join(volDir, "control"))
++	assert.NilError(t, err)
++	assert.Equal(t, string(got), content)
++
++	stop := make(chan struct{})
++	done := make(chan struct{})
++	go func() {
++		defer close(done)
++		for {
++			select {
++			case <-stop:
++				return
++			default:
++				_ = unix.Renameat2(unix.AT_FDCWD, dirA, unix.AT_FDCWD, dirB, unix.RENAME_EXCHANGE)
++			}
++		}
++	}()
++	defer func() {
++		close(stop)
++		<-done
++	}()
++
++	var readOnly, redirected int
++	for range 200 {
++		// Extract from the writable parent so it is the mount, not the API's
++		// destination-path check, that rejects the write. Depending on which
++		// directory is at /vol/b when the path is resolved, the file lands in
++		// the decoy or hits the read-only mount.
++		if err := copyFile("/vol/b/", "ro/file"); err != nil {
++			assert.ErrorContains(t, err, unix.EROFS.Error())
++			readOnly++
++		} else {
++			redirected++
++		}
++
++		_, err := os.Stat(filepath.Join(roDir, "file"))
++		assert.ErrorIs(t, err, os.ErrNotExist)
++	}
++	assert.Check(t, readOnly > 0, "no copy reached the read-only mount")
++	assert.Check(t, redirected > 0, "no copy reached the decoy mount; the swap had no effect")
++}
++
+ // TestCopyWithAbsoluteSymlinkedMountTarget was introduced as a regression test
+ // for https://github.com/moby/moby/issues/52653.
+ //
+-- 
+2.35.6
diff --git a/recipes-containers/docker/files/CVE-2026-135124_p2.patch b/recipes-containers/docker/files/CVE-2026-135124_p2.patch
new file mode 100644
index 00000000..a8d08973
--- /dev/null
+++ b/recipes-containers/docker/files/CVE-2026-135124_p2.patch
@@ -0,0 +1,234 @@
+From 7420e6240935b25644155447a3197a25af703d35 Mon Sep 17 00:00:00 2001
+From: Cory Snider <csnider@mirantis.com>
+Date: Thu, 17 Sep 2026 17:28:30 -0400
+Subject: [PATCH] daemon: fix docker cp with nested bind mounts
+
+A container with two overlapping bind mounts -- one covering a
+directory, and one whose destination is a path inside that directory --
+fails docker cp in both directions:
+
+    Error response from daemon: openat path/to/sock: no such device or
+    address
+
+openContainerFS replays the container's bind mounts parent-first, so by
+the time it sets up the inner mount, that mount's destination resolves
+to the contents of the outer mount rather than to the placeholder in the
+container's own filesystem. The destination can therefore be any kind of
+file, and both places where the mount setup opens it assume otherwise.
+
+createIfNotExists opens the destination with O_CREATE|O_WRONLY and no
+O_EXCL, so it opens a destination which already exists. Opening a socket
+that way fails with ENXIO, opening a FIFO blocks until a reader shows up
+-- wedging the unshared thread while the container lock is held -- and
+opening a directory fails with EISDIR. Add O_EXCL and treat EEXIST as
+success: the destination is either created fresh or left alone, and
+never opened. Doing this atomically matters because the destination is
+in the container's own filesystem, where a container process can
+substitute a FIFO for it; a check followed by an open could be raced
+into the blocking case.
+
+The descriptor which pins the destination against a symlink swap is
+opened with O_PATH, which works for any file type and never opens the
+file for I/O. Only that descriptor's /proc/self/fd path is used, as a
+mount target, so it does not need to be readable.
+
+CVE: CVE-2026-135124
+Upstream-Status: Backport [https://github.com/moby/moby/commit/7420e6240935b25644155447a3197a25af703d35]
+
+Backport Changes:
+- Adapt destination pinning and its comment to the staged mount loop
+  from part 1, and summarize exclusive creation at the call site.
+- Add net to the integration test imports. Part 1 already supplies io.
+
+Signed-off-by: Cory Snider <csnider@mirantis.com>
+Assisted-By: Claude Opus 5
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ daemon/containerfs_linux.go              | 12 ++++--
+ daemon/containerfs_linux_test.go         | 66 ++++++++++++++++++++++++++++++++
+ integration/container/copy_linux_test.go | 50 ++++++++++++++++++++++++
+ 3 files changed, 124 insertions(+), 4 deletions(-)
+
+diff --git a/daemon/containerfs_linux.go b/daemon/containerfs_linux.go
+index 25d1e08a36..895b3a26d6 100644
+--- a/daemon/containerfs_linux.go
++++ b/daemon/containerfs_linux.go
+@@ -186,9 +186,9 @@ func (daemon *Daemon) openContainerFS(ctr *container.Container) (_ *containerFSV
+ 					}
+ 				}
+ 
+-				// Pin the already-resolved target through os.Root, then move the
+-				// fully prepared mount onto that inode in one operation.
+-				targetFile, err := root.Open(relDest)
++				// Pin the target through os.Root without opening it for I/O.
++				// Nested mount targets may be sockets or FIFOs.
++				targetFile, err := root.OpenFile(relDest, unix.O_PATH, 0)
+ 				if err != nil {
+ 					return fmt.Errorf("open mount target %q: %w", m.Destination, err)
+ 				}
+@@ -317,7 +317,11 @@ func createIfNotExists(root *os.Root, unsafePath string, isDir bool) error {
+ 		}
+ 	}
+ 
+-	f, err := root.OpenFile(unsafePath, os.O_CREATE|os.O_WRONLY, 0o755)
++	// Create a missing target without opening an existing one for I/O.
++	f, err := root.OpenFile(unsafePath, os.O_CREATE|os.O_EXCL|os.O_WRONLY, 0o755)
++	if errors.Is(err, os.ErrExist) {
++		return nil
++	}
+ 	if err != nil {
+ 		return err
+ 	}
+diff --git a/daemon/containerfs_linux_test.go b/daemon/containerfs_linux_test.go
+index 715c9bce0e..12dc98f703 100644
+--- a/daemon/containerfs_linux_test.go
++++ b/daemon/containerfs_linux_test.go
+@@ -1,10 +1,13 @@
+ package daemon
+ 
+ import (
++	"net"
+ 	"os"
+ 	"path/filepath"
+ 	"testing"
++	"time"
+ 
++	"golang.org/x/sys/unix"
+ 	"gotest.tools/v3/assert"
+ )
+ 
+@@ -42,4 +45,67 @@ func TestCreateIfNotExists(t *testing.T) {
+ 		err = createIfNotExists(root, "file/to/create", false)
+ 		assert.NilError(t, err, "Should not fail if already exists")
+ 	})
++
++	// A mount destination which already exists is left alone whatever its
++	// type. Nested bind mounts make the destination of the inner mount
++	// resolve to the outer mount's contents, so it can be any kind of file.
++	t.Run("existing socket", func(t *testing.T) {
++		dir := t.TempDir()
++		l, err := net.Listen("unix", filepath.Join(dir, "sock"))
++		assert.NilError(t, err)
++		defer l.Close()
++
++		root, err := os.OpenRoot(dir)
++		assert.NilError(t, err)
++		defer root.Close()
++
++		err = createIfNotExists(root, "sock", false)
++		assert.NilError(t, err, "Should not fail if already exists as a socket")
++	})
++	t.Run("existing fifo", func(t *testing.T) {
++		dir := t.TempDir()
++		assert.NilError(t, unix.Mkfifo(filepath.Join(dir, "fifo"), 0o600))
++
++		root, err := os.OpenRoot(dir)
++		assert.NilError(t, err)
++		defer root.Close()
++
++		// Opening a FIFO blocks until the other end is opened, so guard
++		// against the test hanging for the whole -timeout if it regresses.
++		done := make(chan error, 1)
++		go func() { done <- createIfNotExists(root, "fifo", false) }()
++		select {
++		case err := <-done:
++			assert.NilError(t, err, "Should not fail if already exists as a FIFO")
++		case <-time.After(10 * time.Second):
++			t.Fatal("createIfNotExists blocked on an existing FIFO")
++		}
++	})
++	t.Run("existing socket when a directory is expected", func(t *testing.T) {
++		dir := t.TempDir()
++		l, err := net.Listen("unix", filepath.Join(dir, "sock"))
++		assert.NilError(t, err)
++		defer l.Close()
++
++		root, err := os.OpenRoot(dir)
++		assert.NilError(t, err)
++		defer root.Close()
++
++		// Nothing can be bind-mounted onto it -- the kernel rejects a
++		// directory source with ENOTDIR -- so it is reported rather than
++		// left for mount(2) to fail on.
++		err = createIfNotExists(root, "sock", true)
++		assert.ErrorIs(t, err, os.ErrExist)
++	})
++	t.Run("existing directory when a file is expected", func(t *testing.T) {
++		dir := t.TempDir()
++		assert.NilError(t, os.Mkdir(filepath.Join(dir, "dir"), 0o755))
++
++		root, err := os.OpenRoot(dir)
++		assert.NilError(t, err)
++		defer root.Close()
++
++		err = createIfNotExists(root, "dir", false)
++		assert.NilError(t, err, "Should not fail if already exists as a directory")
++	})
+ }
+diff --git a/integration/container/copy_linux_test.go b/integration/container/copy_linux_test.go
+index 8896461c00..798c876f07 100644
+--- a/integration/container/copy_linux_test.go
++++ b/integration/container/copy_linux_test.go
+@@ -4,6 +4,7 @@ import (
+ 	"archive/tar"
+ 	"bytes"
+ 	"io"
++	"net"
+ 	"os"
+ 	"path/filepath"
+ 	"testing"
+@@ -164,3 +165,52 @@ RUN touch /root/nil && ln -s /root /sockets
+ 	})
+ 	assert.NilError(t, err)
+ }
++
++// TestCopyWithNestedBindMountedSocket is a regression test for a container
++// with two overlapping bind mounts: one covering a directory, and one whose
++// destination is a path inside that directory.
++//
++// openContainerFS replays the container's bind mounts parent-first, so by the
++// time the inner mount is set up its destination resolves to the contents of
++// the outer mount, and may be any kind of file. The security fix in
++// GHSA-vp62-88p7-qqf5 started unconditionally opening that destination -- to
++// create it, and again to pin its inode -- which fails with ENXIO when it is a
++// socket, breaking docker cp in both directions for the whole container.
++func TestCopyWithNestedBindMountedSocket(t *testing.T) {
++	skip.If(t, testEnv.DaemonInfo.OSType != "linux")
++	ctx := setupTest(t)
++	apiClient := testEnv.APIClient()
++
++	// Use testutil.TempDir so the rootless daemon can access the bind-mount
++	// source: t.TempDir() creates a 0700 parent that the fake-root user
++	// cannot stat.
++	srcDir := testutil.TempDir(t)
++	l, err := net.Listen("unix", filepath.Join(srcDir, "sock"))
++	assert.NilError(t, err)
++	defer l.Close()
++
++	cid := container.Create(ctx, t, apiClient,
++		container.WithMount(mounttypes.Mount{
++			Type:   mounttypes.TypeBind,
++			Source: srcDir,
++			Target: "/mountpoint",
++		}),
++		container.WithMount(mounttypes.Mount{
++			Type:   mounttypes.TypeBind,
++			Source: filepath.Join(srcDir, "sock"),
++			Target: "/mountpoint/sock",
++		}),
++	)
++
++	res, err := apiClient.CopyFromContainer(ctx, cid, client.CopyFromContainerOptions{SourcePath: "/mountpoint"})
++	assert.NilError(t, err)
++	defer res.Content.Close()
++	_, err = io.Copy(io.Discard, res.Content)
++	assert.NilError(t, err)
++
++	_, err = apiClient.CopyToContainer(ctx, cid, client.CopyToContainerOptions{
++		DestinationPath: "/mountpoint/",
++		Content:         bytes.NewReader(nil),
++	})
++	assert.NilError(t, err)
++}
+-- 
+2.35.6
diff --git a/recipes-containers/docker/files/CVE-2026-135124_p3.patch b/recipes-containers/docker/files/CVE-2026-135124_p3.patch
new file mode 100644
index 00000000..aefcedf4
--- /dev/null
+++ b/recipes-containers/docker/files/CVE-2026-135124_p3.patch
@@ -0,0 +1,156 @@
+From fbd19453fd0b175733b22983a983c018509c2611 Mon Sep 17 00:00:00 2001
+From: Paweł Gronowski <pawel.gronowski@docker.com>
+Date: Fri, 16 Oct 2026 22:07:21 +0200
+Subject: [PATCH] daemon: Fix docker cp with read-only socket mounts in rootless mode
+
+openContainerFS remounted such a mount read-only with only
+ro,remount,bind, but the rootless daemon runs in a user namespace, where
+the kernel locks the nosuid, nodev, noexec and atime flags of mounts
+inherited from the parent namespace, and rejects a remount which drops
+them.
+
+Keep those flags on the remount when running in a user namespace, using
+mountopts.UnprivilegedMountFlags as the container spec already does for
+bind mounts.
+
+This is typical for X11 sockets on hosts where /tmp is a tmpfs, such as:
+/tmp/.X11-unix/X0.
+
+Before this patch, any `docker cp` call on a container with such path
+bind-mounted errored out with:
+
+```
+    Error response from daemon: remount-ro .../tmp/.X11-unix/X0,
+    flags: 0x1021: operation not permitted
+```
+
+CVE: CVE-2026-135124
+Upstream-Status: Backport [https://github.com/moby/moby/commit/fbd19453fd0b175733b22983a983c018509c2611]
+
+Backport Changes:
+- Carry the daemon change in the Wrynose CVE-2026-135124 series.
+  Read the inherited flags from the private staging mount before
+  remounting it read-only. The destination descriptor opens after
+  these operations, so the remount error paths own no descriptor.
+  Summarize the inherited-flag requirement at the remount.
+- Use os.Geteuid() for the non-root client check because Wrynose lacks
+  testEnv.IsNonRootClient. Add the daemon helper import because p1
+  already supplies golang.org/x/sys/unix.
+
+Signed-off-by: Paweł Gronowski <pawel.gronowski@docker.com>
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ daemon/containerfs_linux.go              | 14 ++++++++-
+ integration/container/copy_linux_test.go | 52 ++++++++++++++++++++++++++++++++
+ 2 files changed, 65 insertions(+), 1 deletion(-)
+
+diff --git a/daemon/containerfs_linux.go b/daemon/containerfs_linux.go
+index 895b3a26d6..c13730c16b 100644
+--- a/daemon/containerfs_linux.go
++++ b/daemon/containerfs_linux.go
+@@ -8,15 +8,18 @@ import (
+ 	"path/filepath"
+ 	"runtime"
+ 	"strconv"
++	"strings"
+ 
+ 	"github.com/containerd/log"
+ 	"github.com/moby/sys/mount"
+ 	"github.com/moby/sys/symlink"
++	"github.com/moby/sys/userns"
+ 	"golang.org/x/sys/unix"
+ 
+ 	containertypes "github.com/moby/moby/api/types/container"
+ 	"github.com/moby/moby/v2/daemon/container"
+ 	"github.com/moby/moby/v2/daemon/internal/mounttree"
++	"github.com/moby/moby/v2/daemon/internal/rootless/mountopts"
+ 	"github.com/moby/moby/v2/daemon/internal/unshare"
+ )
+ 
+@@ -170,7 +173,16 @@ func (daemon *Daemon) openContainerFS(ctr *container.Container) (_ *containerFSV
+ 					return err
+ 				}
+ 				if !m.Writable {
+-					if err := mount.Mount("", stub, "", "ro,remount,bind"); err != nil {
++					opts := []string{"ro", "remount", "bind"}
++					// Keep flags locked by the kernel in a user namespace.
++					if userns.RunningInUserNS() {
++						inheritedOpts, err := mountopts.UnprivilegedMountFlags(stub)
++						if err != nil {
++							return err
++						}
++						opts = append(opts, inheritedOpts...)
++					}
++					if err := mount.Mount("", stub, "", strings.Join(opts, ",")); err != nil {
+ 						return err
+ 					}
+ 				}
+diff --git a/integration/container/copy_linux_test.go b/integration/container/copy_linux_test.go
+index 798c876f07..e1547e23a2 100644
+--- a/integration/container/copy_linux_test.go
++++ b/integration/container/copy_linux_test.go
+@@ -14,6 +14,7 @@ import (
+ 	"github.com/moby/moby/v2/integration/internal/build"
+ 	"github.com/moby/moby/v2/integration/internal/container"
+ 	"github.com/moby/moby/v2/internal/testutil"
++	"github.com/moby/moby/v2/internal/testutil/daemon"
+ 	"github.com/moby/moby/v2/internal/testutil/fakecontext"
+ 	"golang.org/x/sys/unix"
+ 	"gotest.tools/v3/assert"
+@@ -214,3 +215,54 @@ func TestCopyWithNestedBindMountedSocket(t *testing.T) {
+ 	})
+ 	assert.NilError(t, err)
+ }
++
++// TestCopyWithReadOnlyBindMountedSocket is a regression test for docker cp
++// on a container with a read-only bind mount whose source is on a nosuid,nodev
++// filesystem, such as an X11 socket shared with
++// -v /tmp/.X11-unix/X0:/tmp/.X11-unix/X0:ro on a host where /tmp is a tmpfs.
++func TestCopyWithReadOnlyBindMountedSocket(t *testing.T) {
++	skip.If(t, testEnv.DaemonInfo.OSType != "linux")
++	skip.If(t, testEnv.IsRemoteDaemon(), "cannot start daemon on remote test run")
++	skip.If(t, os.Geteuid() != 0, "requires root and executing on the same host as the daemon")
++	ctx := setupTest(t)
++
++	// Use testutil.TempDir so the rootless daemon can access the bind-mount
++	// source: t.TempDir() creates a 0700 parent that the fake-root user
++	// cannot stat.
++	srcDir := testutil.TempDir(t)
++	assert.NilError(t, unix.Mount("tmpfs", srcDir, "tmpfs", unix.MS_NOSUID|unix.MS_NODEV, "mode=755"))
++	t.Cleanup(func() { _ = unix.Unmount(srcDir, unix.MNT_DETACH) })
++
++	l, err := net.Listen("unix", filepath.Join(srcDir, "X0"))
++	assert.NilError(t, err)
++	defer l.Close()
++
++	// The daemon is started after the tmpfs is mounted, so that a rootless
++	// daemon inherits it into its user namespace, with its flags locked.
++	d := daemon.New(t)
++	defer d.Cleanup(t)
++	d.StartWithBusybox(ctx, t, "--iptables=false", "--ip6tables=false")
++	defer d.Stop(t)
++	apiClient := d.NewClientT(t)
++
++	cid := container.Create(ctx, t, apiClient,
++		container.WithMount(mounttypes.Mount{
++			Type:     mounttypes.TypeBind,
++			Source:   filepath.Join(srcDir, "X0"),
++			Target:   "/tmp/.X11-unix/X0",
++			ReadOnly: true,
++		}),
++	)
++
++	res, err := apiClient.CopyFromContainer(ctx, cid, client.CopyFromContainerOptions{SourcePath: "/etc/hostname"})
++	assert.NilError(t, err)
++	defer res.Content.Close()
++	_, err = io.Copy(io.Discard, res.Content)
++	assert.NilError(t, err)
++
++	_, err = apiClient.CopyToContainer(ctx, cid, client.CopyToContainerOptions{
++		DestinationPath: "/tmp/",
++		Content:         bytes.NewReader(nil),
++	})
++	assert.NilError(t, err)
++}
+-- 
+2.35.6
-- 
2.53.0

