Received: from aer-iport-4.cisco.com (aer-iport-4.cisco.com [173.38.203.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3663.1796793178984470309
 for <meta-virtualization@lists.yoctoproject.org>;
 Tue, 08 Dec 2026 21:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=erx3rtDE;
 spf=pass (domain: cisco.com, ip: 173.38.203.54, mailfrom: yurade@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=18962; q=dns/txt;
  s=iport01; t=1796793179; x=1798002779;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=L08KtzmUqkMa4PiCvuh0dKBulXa/3mCakr4r+FwSy1Q=;
  b=erx3rtDEcV0Kigk4F3FXBuoDLTd2lFcWzViP5syxdxRkU2jybbDU0ggP
   bUtfrz3cFWv+7KBKeqPxVsiB0IcEDJruUH00tMk4a1nBO5XBslO0DSdmx
   s5/apaq9hij6e/5V3/hiwF2UmbFhSTDuqtkbU4h9FFTCbg5esxOxDGK2q
   B7kAdiW99LVKR68aUUGVII4MXHB5hRI2upTI6c4lJVy1THqPzDOkOlPf2
   5BoFYvlYaeSRT49Cof8x3MUiDxsHgdj245r8FlJktQO+up/XRPZOzGGQG
   mDLMJaCWmxvq61fP9hPMWFx8FkWvPVeVGx8rcpJhtAUQas6/EVLs/vqbW
   w==;
X-CSE-ConnectionGUID: 9J5zWAknStKjcr2g5+RYZA==
X-CSE-MsgGUID: lm1U9Gc9RziGyFT1KVlqaA==
X-IPAS-Result: =?us-ascii?q?A0BMAgBv4hhr/85K/pBRCYJZgld1YENJA4RWj1OCIQOBE?=
 =?us-ascii?q?4pThz6LBYF+DwEBAQ9EDQQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBA?=
 =?us-ascii?q?QEKAQEFAQEBAgEHBYEOE4ZPDZASAQIBAyMPAVYcAwECAwImAgIgCyMIGYMCA?=
 =?us-ascii?q?YI6AzcDEQa7WXqBMoEBg2kCQ1DYTA1ygWgBCxQBgQouhUKDACABhQZdGAGEf?=
 =?us-ascii?q?icbgUlEgRWCdHaBBYEaQgICGIEaBIQEgkgiBIMugVQeZIwMAoFIigNIgQIcA?=
 =?us-ascii?q?1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7Fy9YGwYFgRyBHoESgQNbgSsmXiGBB?=
 =?us-ascii?q?oF2AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLGgVhC?=
 =?us-ascii?q?AINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxMYDUgRLDcVG?=
 =?us-ascii?q?QQ9AW4HlSyCLQFgCwYBARUXNBoTAQckCYEICgUxGxcpHAEBkwcaCjSPV4Iho?=
 =?us-ascii?q?CBxhC2MJY8/hXwaM4QEgVeSQ5JVC5h9iziCU4QLhHGMcAtdhGuBaDxGgRMzG?=
 =?us-ascii?q?ggbFTuCZwlKGQ+OKwMLCxyDRIRQQ8lIJzICCQMvAQEHAgcCDAMLgWiQAQEmB?=
 =?us-ascii?q?4FRAQE?=
IronPort-Data: A9a23:YG9yoaxdHnzMwZYVr0h6t+djxyrEfRIJ4+MujC+fZmUNrF6WrkUFm
 mpKCmGPM6yIMGr0eIxzOt++oU9Uvp/TnNNnTApu+FhgHilAwSbn6Xt1DatR0we6dJCroJdPt
 p1GAjX4BJlqCCKa/lH9aOWJQUBUjcmgXqD7BPPPJhd/TAplTDZJoR94kobVuKYw6TSCK13L4
 4KaT/H3Ygf/hWcuajNMsspvlTs21BjMkGJA1rABTagjUG/2zxE9EJ8ZLKetGHr0KqE8NvK6X
 evK0Iai9Wrf+Ro3Yvv9+losWhRXKlJ6FVHmZkt+A8BOsDAbzsAB+vpT2M4nVKtio27hc+adZ
 zl6ncfYpQ8BZsUgkQmGOvVSO3kW0aZuoNcrLZUj2CCe5xWuTpfi/xlhJBAUYJ8n0+VxOn1t9
 /cCcj9QLSqytcvjldpXSsE07igiBMDmJsYb/3pn1zycVatgSpHYSKKM7thdtNsyrpkSQbCEO
 pZfNmYpNkyeC/FMEg9/5JYWjfqyj3XyWzZZs1mS46Ew5gA/ySQvjeOxbYGFIbRmQ+1Rmx+l9
 03Nrl7rAz4LGuDG6gSB63uF07qncSTTHdh6+KeD3vtnnFTW2G0JFAAfUVqpqOW4jUiWX9NEN
 1dS6y0lsa8q7kupQ9LhGRqirxa5UgU0UtdKVul/4waXx++MvkCSB3MPSXhKb9lOWNIKeAHGH
 2Shx7vBbQGDepXMIZ5B3t94dQ+PBBU=
IronPort-HdrOrdr: A9a23:g2LGya7hLkEpuyPa4gPXwOrXdLJyesId70hD6qkXc20zTiX4rb
 HLoB1173HJYVoqNU3I3OrwW5VoIkmskKKdn7NxAV7KZmCP0wGVxcNZnOnfKlbbdBEWmNQw6U
 4ZSchDIey1K0RmhsDn5wT9OdMhzN6btJ2Mv47lvhFQpcUAUdAZ0++/YTzra3FLeA==
X-Talos-CUID: 9a23:JJkZ+mEcC9eld6BOqmI21hMGJekmdEbB73XbORW3VCVTeY+8HAo=
X-Talos-MUID: 9a23:+LYlJwbrcaUsQuBTszq1uWBNP5ZS8aWBGW4xyLY4v9CNHHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="65345383"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 05:12:55 +0000
Received: from sjc-ads-9369.cisco.com (sjc-ads-9369.cisco.com [10.30.212.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 9083618000230
	for <meta-virtualization@lists.yoctoproject.org>; Wed,  9 Dec 2026 05:12:54 +0000 (GMT)
Received: by sjc-ads-9369.cisco.com (Postfix, from userid 1889728)
	id 4059ACCA797; Tue,  8 Dec 2026 21:12:53 -0800 (PST)
From: Yogita Urade <yurade@cisco.com>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization][wrynose][PATCH 2/2]  docker-moby: Fix CVE-2026-135844 CVE-2026-61801
Date: Tue,  8 Dec 2026 21:12:52 -0800
Message-Id: <20261209051252.1009576-2-yurade@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261209051252.1009576-1-yurade@cisco.com>
References: <20261209051252.1009576-1-yurade@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-9369.cisco.com [10.30.212.133];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 10.30.212.133, sjc-ads-9369.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:13:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10216
Content-Type: text/plain; charset="utf-8"

Wrynose vendors github.com/moby/sys/user v0.4.0, which is affected by
both CVEs. Apply the moby/sys change [1] to limit group entry lengths
in ParseGroupFilter for CVE-2026-61801 [3].

Adapt the Docker Engine 29.10.1 file-read limits [2] to complete the
CVE-2026-61801 mitigation and cover the additional parsing and lookup
paths affected by CVE-2026-135844 [4]. Keep v0.4.0 in the vendored
dependency metadata.

[1] https://github.com/moby/sys/commit/2c56c3d5d089bfa66d01b6c0bb69428e9d5d18c5
[2] https://github.com/moby/moby/commit/fc12da96c63f116b2592e5a1589283d796c390f6
[3] https://github.com/moby/sys/security/advisories/GHSA-mjcv-p78q-w5fw
[4] https://github.com/moby/sys/security/advisories/GHSA-ffh6-8jcg-cjmw

Signed-off-by: Yogita Urade <yurade@cisco.com>
---
 recipes-containers/docker/docker-moby_git.bb  |   2 +
 .../CVE-2026-135844_CVE-2026-61801.patch      | 360 ++++++++++++++++++
 .../docker/files/CVE-2026-61801.patch         | 120 ++++++
 3 files changed, 482 insertions(+)
 create mode 100644 recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch
 create mode 100644 recipes-containers/docker/files/CVE-2026-61801.patch

diff --git a/recipes-containers/docker/docker-moby_git.bb b/recipes-containers/docker/docker-moby_git.bb
index 6a79b5e1..a65282a6 100644
--- a/recipes-containers/docker/docker-moby_git.bb
+++ b/recipes-containers/docker/docker-moby_git.bb
@@ -70,6 +70,8 @@ SRC_URI = "\
         file://CVE-2026-135124_p1.patch;patchdir=src/import \
         file://CVE-2026-135124_p2.patch;patchdir=src/import \
         file://CVE-2026-135124_p3.patch;patchdir=src/import \
+        file://CVE-2026-61801.patch;patchdir=src/import \
+        file://CVE-2026-135844_CVE-2026-61801.patch;patchdir=src/import \
 	"
 
 DOCKER_COMMIT = "${SRCREV_moby}"
diff --git a/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch b/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch
new file mode 100644
index 00000000..f8b08c2a
--- /dev/null
+++ b/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch
@@ -0,0 +1,360 @@
+From fc12da96c63f116b2592e5a1589283d796c390f6 Mon Sep 17 00:00:00 2001
+From: Sebastiaan van Stijn <github@gone.nl>
+Date: Mon, 23 Nov 2026 15:47:51 +0100
+Subject: [PATCH] vendor: github.com/moby/sys/user v0.5.1
+
+Security
+
+This release includes fixes for unbounded reads when parsing user, group,
+and ID mapping files, which could lead to excessive resource consumption
+and denial of service.
+
+For details, see [CVE-2026-135844] / [GHSA-ffh6-8jcg-cjmw].
+
+What's changed
+
+- user: stricter parsing
+- user: limit reads when parsing passwd and group files
+- user: limit reads when parsing ID mapping files
+- user: mkdirAs: refactor and touch-up comments for clarity
+
+full diff: https://github.com/moby/sys/compare/user/v0.5.0...user/v0.5.1
+
+[CVE-2026-135844]: https://www.cve.org/CVERecord?id=CVE-2026-135844
+[GHSA-ffh6-8jcg-cjmw]: https://github.com/moby/sys/security/advisories/GHSA-ffh6-8jcg-cjmw
+
+CVE: CVE-2026-61801 CVE-2026-135844
+Upstream-Status: Backport [https://github.com/moby/moby/commit/fc12da96c63f116b2592e5a1589283d796c390f6]
+
+Backport Changes:
+- Backport bounded reads from Docker Engine 29.10.1 commit
+  fc12da96c63f116b2592e5a1589283d796c390f6. These limits complete the
+  CVE-2026-61801 mitigation and cover the additional paths affected by
+  CVE-2026-135844. Keep vendored github.com/moby/sys/user v0.4.0 in
+  go.mod, go.sum, and vendor/modules.txt, and add the missing user_utils.go.
+- Cap file-backed parsing and lookups at 10 MiB, with one extra byte to
+  detect overflow. This covers LookupUser/Uid, LookupGroup/Gid,
+  GetExecUserPath, and GetAdditionalGroupsPath. Require regular passwd,
+  group, and sub-ID files. Use os.Open and newLimitedFile in
+  ParseIDMapFileFilter to bound procfs uid_map/gid_map reads.
+- Inline the non-regular-file error in openUserFile's os.PathError,
+  keeping the operation, path, and text. Only unvendored module tests
+  check the upstream errNotRegularFile sentinel.
+- Shorten maxUserFileBytes, openUserFile, and newLimitedFile comments
+  and omit added SubID and ID-map API docs. Defer Close directly in
+  GetAdditionalGroupsPath and ParseIDMapFileFilter, closing the same
+  file and ignoring close errors.
+- Preserve v0.4.0 parsing and identity matching. Omit upstream
+  malformed-record handling, UID/GID and sub-ID range checks, group
+  name validation, and the idtools_unix.go mkdirAs refactor.
+- Change 3 source files (+94/-61), versus 7 upstream (+210/-117).
+
+Signed-off-by: Sebastiaan van Stijn <github@gone.nl>
+(cherry picked from commit 8ddc17c0885753bd51c3a81482047dc6939030ed)
+Signed-off-by: Sebastiaan van Stijn <github@gone.nl>
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ vendor/github.com/moby/sys/user/lookup_unix.go | 44 +++++++++-----------
+ vendor/github.com/moby/sys/user/user.go        | 55 +++++++++----------------
+ vendor/github.com/moby/sys/user/user_utils.go  | 56 ++++++++++++++++++++++++++
+ 3 files changed, 94 insertions(+), 61 deletions(-)
+ create mode 100644 vendor/github.com/moby/sys/user/user_utils.go
+
+diff --git a/vendor/github.com/moby/sys/user/lookup_unix.go b/vendor/github.com/moby/sys/user/lookup_unix.go
+index f95c140..70ce4f7 100644
+--- a/vendor/github.com/moby/sys/user/lookup_unix.go
++++ b/vendor/github.com/moby/sys/user/lookup_unix.go
+@@ -21,7 +21,7 @@ const (
+ // cannot be found (or there is no /etc/passwd file on the filesystem), then
+ // LookupUser returns an error.
+ func LookupUser(username string) (User, error) {
+-	return lookupUserFunc(func(u User) bool {
++	return lookupUserFileFilter(unixPasswdPath, func(u User) bool {
+ 		return u.Name == username
+ 	})
+ }
+@@ -30,21 +30,13 @@ func LookupUser(username string) (User, error) {
+ // be found (or there is no /etc/passwd file on the filesystem), then LookupId
+ // returns an error.
+ func LookupUid(uid int) (User, error) {
+-	return lookupUserFunc(func(u User) bool {
++	return lookupUserFileFilter(unixPasswdPath, func(u User) bool {
+ 		return u.Uid == uid
+ 	})
+ }
+ 
+-func lookupUserFunc(filter func(u User) bool) (User, error) {
+-	// Get operating system-specific passwd reader-closer.
+-	passwd, err := GetPasswd()
+-	if err != nil {
+-		return User{}, err
+-	}
+-	defer passwd.Close()
+-
+-	// Get the users.
+-	users, err := ParsePasswdFilter(passwd, filter)
++func lookupUserFileFilter(path string, filter func(u User) bool) (User, error) {
++	users, err := ParsePasswdFileFilter(path, filter)
+ 	if err != nil {
+ 		return User{}, err
+ 	}
+@@ -62,7 +54,7 @@ func lookupUserFunc(filter func(u User) bool) (User, error) {
+ // be found (or there is no /etc/group file on the filesystem), then LookupGroup
+ // returns an error.
+ func LookupGroup(groupname string) (Group, error) {
+-	return lookupGroupFunc(func(g Group) bool {
++	return lookupGroupFileFilter(unixGroupPath, func(g Group) bool {
+ 		return g.Name == groupname
+ 	})
+ }
+@@ -71,21 +63,13 @@ func LookupGroup(groupname string) (Group, error) {
+ // be found (or there is no /etc/group file on the filesystem), then LookupGid
+ // returns an error.
+ func LookupGid(gid int) (Group, error) {
+-	return lookupGroupFunc(func(g Group) bool {
++	return lookupGroupFileFilter(unixGroupPath, func(g Group) bool {
+ 		return g.Gid == gid
+ 	})
+ }
+ 
+-func lookupGroupFunc(filter func(g Group) bool) (Group, error) {
+-	// Get operating system-specific group reader-closer.
+-	group, err := GetGroup()
+-	if err != nil {
+-		return Group{}, err
+-	}
+-	defer group.Close()
+-
+-	// Get the users.
+-	groups, err := ParseGroupFilter(group, filter)
++func lookupGroupFileFilter(path string, filter func(g Group) bool) (Group, error) {
++	groups, err := ParseGroupFileFilter(path, filter)
+ 	if err != nil {
+ 		return Group{}, err
+ 	}
+@@ -99,18 +83,30 @@ func lookupGroupFunc(filter func(g Group) bool) (Group, error) {
+ 	return groups[0], nil
+ }
+ 
++// GetPasswdPath returns the path to the system passwd file.
+ func GetPasswdPath() (string, error) {
+ 	return unixPasswdPath, nil
+ }
+ 
++// GetPasswd opens the system passwd file for reading.
++//
++// Unlike the file-based parsing functions, it does not restrict the file type
++// or limit the amount of data that can be read. The caller is responsible for
++// closing the returned reader.
+ func GetPasswd() (io.ReadCloser, error) {
+ 	return os.Open(unixPasswdPath)
+ }
+ 
++// GetGroupPath returns the path to the system group file.
+ func GetGroupPath() (string, error) {
+ 	return unixGroupPath, nil
+ }
+ 
++// GetGroup opens the system group file for reading.
++//
++// Unlike the file-based parsing functions, it does not restrict the file type
++// or limit the amount of data that can be read. The caller is responsible for
++// closing the returned reader.
+ func GetGroup() (io.ReadCloser, error) {
+ 	return os.Open(unixGroupPath)
+ }
+diff --git a/vendor/github.com/moby/sys/user/user.go b/vendor/github.com/moby/sys/user/user.go
+index d914c68..2ea96a3 100644
+--- a/vendor/github.com/moby/sys/user/user.go
++++ b/vendor/github.com/moby/sys/user/user.go
+@@ -97,12 +97,7 @@ func parseParts(parts [][]byte, v ...interface{}) {
+ }
+ 
+ func ParsePasswdFile(path string) ([]User, error) {
+-	passwd, err := os.Open(path)
+-	if err != nil {
+-		return nil, err
+-	}
+-	defer passwd.Close()
+-	return ParsePasswd(passwd)
++	return ParsePasswdFileFilter(path, nil)
+ }
+ 
+ func ParsePasswd(passwd io.Reader) ([]User, error) {
+@@ -110,7 +105,7 @@ func ParsePasswd(passwd io.Reader) ([]User, error) {
+ }
+ 
+ func ParsePasswdFileFilter(path string, filter func(User) bool) ([]User, error) {
+-	passwd, err := os.Open(path)
++	passwd, err := openUserFile(path)
+ 	if err != nil {
+ 		return nil, err
+ 	}
+@@ -154,13 +149,7 @@ func ParsePasswdFilter(r io.Reader, filter func(User) bool) ([]User, error) {
+ }
+ 
+ func ParseGroupFile(path string) ([]Group, error) {
+-	group, err := os.Open(path)
+-	if err != nil {
+-		return nil, err
+-	}
+-
+-	defer group.Close()
+-	return ParseGroup(group)
++	return ParseGroupFileFilter(path, nil)
+ }
+ 
+ func ParseGroup(group io.Reader) ([]Group, error) {
+@@ -168,7 +157,7 @@ func ParseGroup(group io.Reader) ([]Group, error) {
+ }
+ 
+ func ParseGroupFileFilter(path string, filter func(Group) bool) ([]Group, error) {
+-	group, err := os.Open(path)
++	group, err := openUserFile(path)
+ 	if err != nil {
+ 		return nil, err
+ 	}
+@@ -232,12 +221,12 @@ type ExecUser struct {
+ func GetExecUserPath(userSpec string, defaults *ExecUser, passwdPath, groupPath string) (*ExecUser, error) {
+ 	var passwd, group io.Reader
+ 
+-	if passwdFile, err := os.Open(passwdPath); err == nil {
++	if passwdFile, err := openUserFile(passwdPath); err == nil {
+ 		passwd = passwdFile
+ 		defer passwdFile.Close()
+ 	}
+ 
+-	if groupFile, err := os.Open(groupPath); err == nil {
++	if groupFile, err := openUserFile(groupPath); err == nil {
+ 		group = groupFile
+ 		defer groupFile.Close()
+ 	}
+@@ -463,22 +452,19 @@ func GetAdditionalGroups(additionalGroups []string, group io.Reader) ([]int, err
+ // that opens the groupPath given and gives it as an argument to
+ // GetAdditionalGroups.
+ func GetAdditionalGroupsPath(additionalGroups []string, groupPath string) ([]int, error) {
+-	var group io.Reader
+-
+-	if groupFile, err := os.Open(groupPath); err == nil {
+-		group = groupFile
+-		defer groupFile.Close()
++	groupFile, err := openUserFile(groupPath)
++	if err != nil {
++		if !errors.Is(err, os.ErrNotExist) {
++			return nil, err
++		}
++		return GetAdditionalGroups(additionalGroups, nil)
+ 	}
+-	return GetAdditionalGroups(additionalGroups, group)
++	defer groupFile.Close()
++	return GetAdditionalGroups(additionalGroups, groupFile)
+ }
+ 
+ func ParseSubIDFile(path string) ([]SubID, error) {
+-	subid, err := os.Open(path)
+-	if err != nil {
+-		return nil, err
+-	}
+-	defer subid.Close()
+-	return ParseSubID(subid)
++	return ParseSubIDFileFilter(path, nil)
+ }
+ 
+ func ParseSubID(subid io.Reader) ([]SubID, error) {
+@@ -486,7 +472,7 @@ func ParseSubID(subid io.Reader) ([]SubID, error) {
+ }
+ 
+ func ParseSubIDFileFilter(path string, filter func(SubID) bool) ([]SubID, error) {
+-	subid, err := os.Open(path)
++	subid, err := openUserFile(path)
+ 	if err != nil {
+ 		return nil, err
+ 	}
+@@ -526,12 +512,7 @@ func ParseSubIDFilter(r io.Reader, filter func(SubID) bool) ([]SubID, error) {
+ }
+ 
+ func ParseIDMapFile(path string) ([]IDMap, error) {
+-	r, err := os.Open(path)
+-	if err != nil {
+-		return nil, err
+-	}
+-	defer r.Close()
+-	return ParseIDMap(r)
++	return ParseIDMapFileFilter(path, nil)
+ }
+ 
+ func ParseIDMap(r io.Reader) ([]IDMap, error) {
+@@ -544,7 +525,7 @@ func ParseIDMapFileFilter(path string, filter func(IDMap) bool) ([]IDMap, error)
+ 		return nil, err
+ 	}
+ 	defer r.Close()
+-	return ParseIDMapFilter(r, filter)
++	return ParseIDMapFilter(newLimitedFile(r), filter)
+ }
+ 
+ func ParseIDMapFilter(r io.Reader, filter func(IDMap) bool) ([]IDMap, error) {
+diff --git a/vendor/github.com/moby/sys/user/user_utils.go b/vendor/github.com/moby/sys/user/user_utils.go
+new file mode 100644
+index 0000000..c8eb651
+--- /dev/null
++++ b/vendor/github.com/moby/sys/user/user_utils.go
+@@ -0,0 +1,56 @@
++package user
++
++import (
++	"errors"
++	"fmt"
++	"io"
++	"os"
++)
++
++// maxUserFileBytes caps how much data is read from any user-database file.
++const maxUserFileBytes = 10 << 20
++
++// openUserFile opens a regular user-database file with a bounded reader.
++func openUserFile(path string) (*limitedFile, error) {
++	f, err := os.Open(path)
++	if err != nil {
++		return nil, err
++	}
++	info, err := f.Stat()
++	if err != nil {
++		_ = f.Close()
++		return nil, err
++	}
++	if !info.Mode().IsRegular() {
++		_ = f.Close()
++		return nil, &os.PathError{Op: "open", Path: path, Err: errors.New("not a regular file")}
++	}
++	return newLimitedFile(f), nil
++}
++
++// newLimitedFile bounds reads while allowing one extra byte to detect overflow.
++func newLimitedFile(f *os.File) *limitedFile {
++	return &limitedFile{
++		File:          f,
++		LimitedReader: &io.LimitedReader{R: f, N: maxUserFileBytes + 1},
++		name:          f.Name(),
++	}
++}
++
++type limitedFile struct {
++	*os.File
++	*io.LimitedReader
++	name string
++}
++
++func (l *limitedFile) Read(p []byte) (int, error) {
++	n, err := l.LimitedReader.Read(p)
++	if l.LimitedReader.N == 0 {
++		return n, &os.PathError{
++			Op:   "read",
++			Path: l.name,
++			Err:  fmt.Errorf("file exceeds %d bytes", maxUserFileBytes),
++		}
++	}
++	return n, err
++}
+-- 
+2.35.6
+
diff --git a/recipes-containers/docker/files/CVE-2026-61801.patch b/recipes-containers/docker/files/CVE-2026-61801.patch
new file mode 100644
index 00000000..4dd953fe
--- /dev/null
+++ b/recipes-containers/docker/files/CVE-2026-61801.patch
@@ -0,0 +1,120 @@
+From 2c56c3d5d089bfa66d01b6c0bb69428e9d5d18c5 Mon Sep 17 00:00:00 2001
+From: Kir Kolyshkin <kolyshkin@gmail.com>
+Date: Wed, 24 Jun 2026 12:22:59 -0700
+Subject: [PATCH] user: limit line length in ParseGroupFilter
+
+Since commit 330eb4c ParseGroupFilter uses bufio.Reader.ReadLine with no
+limits to line length. As a result, reading from e.g. /dev/zero results
+in the program using ParseGroupFilter to keep allocating memory until
+it's OOM-killed.
+
+The fix is to revert 330eb4c (to switch back to bufio.Scanner) and
+increase the scanner buffer. The buffer size of 1M should be sufficient.
+
+Add a test (which timeouts or OOMm before the fix).
+
+CVE: CVE-2026-61801
+Upstream-Status: Backport [https://github.com/moby/sys/commit/2c56c3d5d089bfa66d01b6c0bb69428e9d5d18c5]
+
+Backport Changes:
+- Cap ParseGroupFilter line length for CVE-2026-61801 in vendored
+  v0.4.0. p2 adds the file-read limits that complete this
+  mitigation and address CVE-2026-135844.
+- Adapt the source path for Moby's vendor tree. Moby does not vendor the
+  upstream user_test.go regression test.
+
+Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
+Signed-off-by: Paweł Gronowski <git@grono.dev>
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ vendor/github.com/moby/sys/user/user.go | 57 +++++++++------------------------
+ 1 file changed, 16 insertions(+), 41 deletions(-)
+
+diff --git a/vendor/github.com/moby/sys/user/user.go b/vendor/github.com/moby/sys/user/user.go
+index 198c493..d914c68 100644
+--- a/vendor/github.com/moby/sys/user/user.go
++++ b/vendor/github.com/moby/sys/user/user.go
+@@ -180,52 +180,22 @@ func ParseGroupFilter(r io.Reader, filter func(Group) bool) ([]Group, error) {
+ 	if r == nil {
+ 		return nil, errors.New("nil source for group-formatted data")
+ 	}
+-	rd := bufio.NewReader(r)
+-	out := []Group{}
+-
+-	// Read the file line-by-line.
+-	for {
+-		var (
+-			isPrefix  bool
+-			wholeLine []byte
+-			err       error
+-		)
+-
+-		// Read the next line. We do so in chunks (as much as reader's
+-		// buffer is able to keep), check if we read enough columns
+-		// already on each step and store final result in wholeLine.
+-		for {
+-			var line []byte
+-			line, isPrefix, err = rd.ReadLine()
+-			if err != nil {
+-				// We should return no error if EOF is reached
+-				// without a match.
+-				if err == io.EOF {
+-					err = nil
+-				}
+-				return out, err
+-			}
+ 
+-			// Simple common case: line is short enough to fit in a
+-			// single reader's buffer.
+-			if !isPrefix && len(wholeLine) == 0 {
+-				wholeLine = line
+-				break
+-			}
++	var (
++		s   = bufio.NewScanner(r)
++		out = []Group{}
++	)
+ 
+-			wholeLine = append(wholeLine, line...)
+-
+-			// Check if we read the whole line already.
+-			if !isPrefix {
+-				break
+-			}
+-		}
++	// A group's user_list may be arbitrarily long, so allow lines that are
++	// much larger than bufio.Scanner's default maximum token size (64 KiB).
++	s.Buffer(nil, 1024*1024)
+ 
++	for s.Scan() {
+ 		// There's no spec for /etc/passwd or /etc/group, but we try to follow
+ 		// the same rules as the glibc parser, which allows comments and blank
+ 		// space at the beginning of a line.
+-		wholeLine = bytes.TrimSpace(wholeLine)
+-		if len(wholeLine) == 0 || wholeLine[0] == '#' {
++		line := bytes.TrimSpace(s.Bytes())
++		if len(line) == 0 || line[0] == '#' {
+ 			continue
+ 		}
+ 
+@@ -235,12 +205,17 @@ func ParseGroupFilter(r io.Reader, filter func(Group) bool) ([]Group, error) {
+ 		//  root:x:0:root
+ 		//  adm:x:4:root,adm,daemon
+ 		p := Group{}
+-		parseLine(wholeLine, &p.Name, &p.Pass, &p.Gid, &p.List)
++		parseLine(line, &p.Name, &p.Pass, &p.Gid, &p.List)
+ 
+ 		if filter == nil || filter(p) {
+ 			out = append(out, p)
+ 		}
+ 	}
++	if err := s.Err(); err != nil {
++		return nil, err
++	}
++
++	return out, nil
+ }
+ 
+ type ExecUser struct {
+-- 
+2.35.6
-- 
2.53.0

