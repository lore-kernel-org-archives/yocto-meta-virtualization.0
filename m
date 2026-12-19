Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7027.1797638446949228176
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:00:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X15oEATI;
 spf=pass (domain: gmail.com, ip: 209.85.160.171, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55f5dd35dd8so26060411cf.2
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638446; x=1798243246; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T9NKQ9IuUT1nL3bAJh2IOUvxka/feKTzkDfqCsbUqTw=;
        b=X15oEATIGdFoQk/8sWsn1ldOVZlLaLS+b3GsOs7AT4kZtHWENvG9d/2bSlGokUc8CW
         VYBeuepXnY3DLG/4oYPStcmOy+Aoov9TooLKtV0HIG6FcrMge0BrSlVMU/1ArIQvinku
         7g4BHlLPJxIEbt0IGqsGOLaGwlkFKac9r0YyFxT2uZMuSYtoAPDbwDm9RMZJEGdBVD1O
         4NiSNIhO8yX7JzRcE+eMhRFCi/gJWRTheBc38FVB7TSqt0Sv5k1rckmYMBLnaZ9FFwn1
         5DwsBKms9diH1kEW7Ezenvh2Wv3gA3HLHrmejq6Iae4BdHEVDPCFFS9xKLvm37IYP/Ik
         DAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638446; x=1798243246;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9NKQ9IuUT1nL3bAJh2IOUvxka/feKTzkDfqCsbUqTw=;
        b=RXnlidZaq6E06noXgX8DiayKveDGqu3VK6FeTuzIgRNjhyDxU+yhgrxBLbR7KC04Wu
         UjDA9nM6ogj6doxmpTBg1Tc0CXao6YykQDoCe6YGZWdzXt0NyJ5ZLQgRsvJbH8zRHG/9
         twz13p+NWglTv7SreQhM5I0QLIu0V7XC5ycuCyB6MbNInuT1Rc1WaomyFp/Cd7UuoONP
         iZ5XisXSp/xQPHc4gqVAoIfzboKTHPkBv/bEeGaGpTRlbAxupoJ561MccZOPMYNNLrI+
         KEz6Vq5/MPGQUdj+NCUY758JhaxabUrjKYFvk3V0zJA0M6ZE955rEHaUHRBcl3zXXsnX
         qwww==
X-Gm-Message-State: AB4q+uExFZmX133ggCBh/wuhB1vGswSu9cC+yR2MzKi9zl6RjFevjyKH
	letT5zql+MgUxtM+Iybt3UDCATtrdBXxnIa4FBSwkoF4gJQlRNtiF31jQfDBzEnv
X-Gm-Gg: AZFdTZd/QwZE+VaZ2+hRfP80k8ZRF5GMDWUpV5O+lf8Fjc+4Vm4YE6FYvmpWtlVNuH4
	Hg43O9Zw0JVVzPLxFcmsygnsuRzg3uAmNFIVmDrMbD7ySRTxqt6YIEcNKV356ELdy9tX61ua0JD
	jVEConqzovUHfG4b6rKJAQwGC+00ASlpMKNXkFdgffNK/yWerVHDqCXdsP2TvHpHK4UXsAJcEG3
	ClJ6LJ/i9BgZjweu0Z7DJh0Rxe4yWylypvhpQzYoAAVekUe41st2g88Q1v5FVI1jq8MuRwAsMBx
	q+OSXefUf2s2hsO7TAvUnzcLZoRzN6K13q3riJXT53uSF8RCURJuIAJpJpvfTeJfV82RovKivae
	W3qroCxYNblJeixxhggowxMmNJJjAP+J5q49slo3P9Cr17YdUUG7sG0TI1dWgT1/bTgEbto3uWN
	TOqZXGK9e9acyOXLQ3NOzmgv9ooKkr3gAx0K+M72QFCYk4kL83diDQ7KeW7cnTB6xH7pPOiz402
	F73rrMiTcqYC6Olpe7CaQPBffQySFMk3StGmv4t7cmFcj9CfvtXu2agU4Q+AugKvP/jtr+qafiJ
	dG9DLyT3DhSLuAUNVZmrOvQuOmgUzZAP6rlCeokb0RjDv1TqPr8TP8APG052xqMsV6XsFZuMpEO
	iBs82ch54duYSqxxl6xwyDWe/ZQywj9k3Z0U71W4p2r/hnanapt7Gp8Ts70Q02aY821Cxfo8=
X-Received: by 2002:a05:622a:1788:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5606a621020mr3447771cf.47.1797638445147;
        Fri, 18 Dec 2026 16:00:45 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm569166d6.16.2026.12.18.16.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:00:44 -0800 (PST)
Message-ID: <6b25c92c.0c5ad3e8.23f827.c623@mx.google.com>
Date: Fri, 18 Dec 2026 16:00:44 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: yurade@cisco.com
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH 2/2] docker-moby: Fix
 CVE-2026-135844 CVE-2026-61801
In-Reply-To: <20261209051252.1009576-2-yurade@cisco.com>
References: <20261209051252.1009576-1-yurade@cisco.com>
 <20261209051252.1009576-2-yurade@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:00:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10237

merged

Bruce

On Tue, 08 Dec 2026 21:12:52 -0800, Yogita Urade -X (yurade - E INFOCHIPS PRI=
VATE LIMITED at Cisco) wrote:
> Wrynose vendors github.com/moby/sys/user v0.4.0, which is affected by
> both CVEs. Apply the moby/sys change [1] to limit group entry lengths
> in ParseGroupFilter for CVE-2026-61801 [3].
>
> Adapt the Docker Engine 29.10.1 file-read limits [2] to complete the
> CVE-2026-61801 mitigation and cover the additional parsing and lookup
> paths affected by CVE-2026-135844 [4]. Keep v0.4.0 in the vendored
> dependency metadata.
>
> [1] https://github.com/moby/sys/commit/2c56c3d5d089bfa66d01b6c0bb69428e9d5d=
18c5
> [2] https://github.com/moby/moby/commit/fc12da96c63f116b2592e5a1589283d796c=
390f6
> [3] https://github.com/moby/sys/security/advisories/GHSA-mjcv-p78q-w5fw
> [4] https://github.com/moby/sys/security/advisories/GHSA-ffh6-8jcg-cjmw
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
>  recipes-containers/docker/docker-moby_git.bb  |   2 +
>  .../CVE-2026-135844_CVE-2026-61801.patch      | 360 ++++++++++++++++++
>  .../docker/files/CVE-2026-61801.patch         | 120 ++++++
>  3 files changed, 482 insertions(+)
>  create mode 100644 recipes-containers/docker/files/CVE-2026-135844_CVE-202=
6-61801.patch
>  create mode 100644 recipes-containers/docker/files/CVE-2026-61801.patch
>
> diff --git a/recipes-containers/docker/docker-moby_git.bb b/recipes-contain=
ers/docker/docker-moby_git.bb
> index 6a79b5e1..a65282a6 100644
> --- a/recipes-containers/docker/docker-moby_git.bb
> +++ b/recipes-containers/docker/docker-moby_git.bb
> @@ -70,6 +70,8 @@ SRC_URI =3D "\
>          file://CVE-2026-135124_p1.patch;patchdir=3Dsrc/import \
>          file://CVE-2026-135124_p2.patch;patchdir=3Dsrc/import \
>          file://CVE-2026-135124_p3.patch;patchdir=3Dsrc/import \
> +        file://CVE-2026-61801.patch;patchdir=3Dsrc/import \
> +        file://CVE-2026-135844_CVE-2026-61801.patch;patchdir=3Dsrc/import \
>  	"
> =20
>  DOCKER_COMMIT =3D "${SRCREV_moby}"
> diff --git a/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801=
.patch b/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch
> new file mode 100644
> index 00000000..f8b08c2a
> --- /dev/null
> +++ b/recipes-containers/docker/files/CVE-2026-135844_CVE-2026-61801.patch
> @@ -0,0 +1,360 @@
> +From fc12da96c63f116b2592e5a1589283d796c390f6 Mon Sep 17 00:00:00 2001
> +From: Sebastiaan van Stijn <github@gone.nl>
> +Date: Mon, 23 Nov 2026 15:47:51 +0100
> +Subject: [PATCH] vendor: github.com/moby/sys/user v0.5.1
> +
> +Security
> +
> +This release includes fixes for unbounded reads when parsing user, group,
> +and ID mapping files, which could lead to excessive resource consumption
> +and denial of service.
> +
> +For details, see [CVE-2026-135844] / [GHSA-ffh6-8jcg-cjmw].
> +
> +What's changed
> +
> +- user: stricter parsing
> +- user: limit reads when parsing passwd and group files
> +- user: limit reads when parsing ID mapping files
> +- user: mkdirAs: refactor and touch-up comments for clarity
> +
> +full diff: https://github.com/moby/sys/compare/user/v0.5.0...user/v0.5.1
> +
> +[CVE-2026-135844]: https://www.cve.org/CVERecord?id=3DCVE-2026-135844
> +[GHSA-ffh6-8jcg-cjmw]: https://github.com/moby/sys/security/advisories/GHS=
A-ffh6-8jcg-cjmw
> +
> +CVE: CVE-2026-61801 CVE-2026-135844
> +Upstream-Status: Backport [https://github.com/moby/moby/commit/fc12da96c63=
f116b2592e5a1589283d796c390f6]
> +
> +Backport Changes:
> +- Backport bounded reads from Docker Engine 29.10.1 commit
> +  fc12da96c63f116b2592e5a1589283d796c390f6. These limits complete the
> +  CVE-2026-61801 mitigation and cover the additional paths affected by
> +  CVE-2026-135844. Keep vendored github.com/moby/sys/user v0.4.0 in
> +  go.mod, go.sum, and vendor/modules.txt, and add the missing user_utils.g=
o.
> +- Cap file-backed parsing and lookups at 10 MiB, with one extra byte to
> +  detect overflow. This covers LookupUser/Uid, LookupGroup/Gid,
> +  GetExecUserPath, and GetAdditionalGroupsPath. Require regular passwd,
> +  group, and sub-ID files. Use os.Open and newLimitedFile in
> +  ParseIDMapFileFilter to bound procfs uid_map/gid_map reads.
> +- Inline the non-regular-file error in openUserFile's os.PathError,
> +  keeping the operation, path, and text. Only unvendored module tests
> +  check the upstream errNotRegularFile sentinel.
> +- Shorten maxUserFileBytes, openUserFile, and newLimitedFile comments
> +  and omit added SubID and ID-map API docs. Defer Close directly in
> +  GetAdditionalGroupsPath and ParseIDMapFileFilter, closing the same
> +  file and ignoring close errors.
> +- Preserve v0.4.0 parsing and identity matching. Omit upstream
> +  malformed-record handling, UID/GID and sub-ID range checks, group
> +  name validation, and the idtools_unix.go mkdirAs refactor.
> +- Change 3 source files (+94/-61), versus 7 upstream (+210/-117).
> +
> +Signed-off-by: Sebastiaan van Stijn <github@gone.nl>
> +(cherry picked from commit 8ddc17c0885753bd51c3a81482047dc6939030ed)
> +Signed-off-by: Sebastiaan van Stijn <github@gone.nl>
> +Signed-off-by: Yogita Urade <yurade@cisco.com>
> +---
> + vendor/github.com/moby/sys/user/lookup_unix.go | 44 +++++++++-----------
> + vendor/github.com/moby/sys/user/user.go        | 55 +++++++++------------=
----
> + vendor/github.com/moby/sys/user/user_utils.go  | 56 +++++++++++++++++++++=
+++++
> + 3 files changed, 94 insertions(+), 61 deletions(-)
> + create mode 100644 vendor/github.com/moby/sys/user/user_utils.go
> +
> +diff --git a/vendor/github.com/moby/sys/user/lookup_unix.go b/vendor/githu=
b.com/moby/sys/user/lookup_unix.go
> +index f95c140..70ce4f7 100644
> +--- a/vendor/github.com/moby/sys/user/lookup_unix.go
> ++++ b/vendor/github.com/moby/sys/user/lookup_unix.go
> +@@ -21,7 +21,7 @@ const (
> + // cannot be found (or there is no /etc/passwd file on the filesystem), t=
hen
> + // LookupUser returns an error.
> + func LookupUser(username string) (User, error) {
> +-	return lookupUserFunc(func(u User) bool {
> ++	return lookupUserFileFilter(unixPasswdPath, func(u User) bool {
> + 		return u.Name =3D=3D username
> + 	})
> + }
> +@@ -30,21 +30,13 @@ func LookupUser(username string) (User, error) {
> + // be found (or there is no /etc/passwd file on the filesystem), then Loo=
kupId
> + // returns an error.
> + func LookupUid(uid int) (User, error) {
> +-	return lookupUserFunc(func(u User) bool {
> ++	return lookupUserFileFilter(unixPasswdPath, func(u User) bool {
> + 		return u.Uid =3D=3D uid
> + 	})
> + }
> +=20
> +-func lookupUserFunc(filter func(u User) bool) (User, error) {
> +-	// Get operating system-specific passwd reader-closer.
> +-	passwd, err :=3D GetPasswd()
> +-	if err !=3D nil {
> +-		return User{}, err
> +-	}
> +-	defer passwd.Close()
> +-
> +-	// Get the users.
> +-	users, err :=3D ParsePasswdFilter(passwd, filter)
> ++func lookupUserFileFilter(path string, filter func(u User) bool) (User, e=
rror) {
> ++	users, err :=3D ParsePasswdFileFilter(path, filter)
> + 	if err !=3D nil {
> + 		return User{}, err
> + 	}
> +@@ -62,7 +54,7 @@ func lookupUserFunc(filter func(u User) bool) (User, err=
or) {
> + // be found (or there is no /etc/group file on the filesystem), then Look=
upGroup
> + // returns an error.
> + func LookupGroup(groupname string) (Group, error) {
> +-	return lookupGroupFunc(func(g Group) bool {
> ++	return lookupGroupFileFilter(unixGroupPath, func(g Group) bool {
> + 		return g.Name =3D=3D groupname
> + 	})
> + }
> +@@ -71,21 +63,13 @@ func LookupGroup(groupname string) (Group, error) {
> + // be found (or there is no /etc/group file on the filesystem), then Look=
upGid
> + // returns an error.
> + func LookupGid(gid int) (Group, error) {
> +-	return lookupGroupFunc(func(g Group) bool {
> ++	return lookupGroupFileFilter(unixGroupPath, func(g Group) bool {
> + 		return g.Gid =3D=3D gid
> + 	})
> + }
> +=20
> +-func lookupGroupFunc(filter func(g Group) bool) (Group, error) {
> +-	// Get operating system-specific group reader-closer.
> +-	group, err :=3D GetGroup()
> +-	if err !=3D nil {
> +-		return Group{}, err
> +-	}
> +-	defer group.Close()
> +-
> +-	// Get the users.
> +-	groups, err :=3D ParseGroupFilter(group, filter)
> ++func lookupGroupFileFilter(path string, filter func(g Group) bool) (Group=
, error) {
> ++	groups, err :=3D ParseGroupFileFilter(path, filter)
> + 	if err !=3D nil {
> + 		return Group{}, err
> + 	}
> +@@ -99,18 +83,30 @@ func lookupGroupFunc(filter func(g Group) bool) (Group=
, error) {
> + 	return groups[0], nil
> + }
> +=20
> ++// GetPasswdPath returns the path to the system passwd file.
> + func GetPasswdPath() (string, error) {
> + 	return unixPasswdPath, nil
> + }
> +=20
> ++// GetPasswd opens the system passwd file for reading.
> ++//
> ++// Unlike the file-based parsing functions, it does not restrict the file=
 type
> ++// or limit the amount of data that can be read. The caller is responsibl=
e for
> ++// closing the returned reader.
> + func GetPasswd() (io.ReadCloser, error) {
> + 	return os.Open(unixPasswdPath)
> + }
> +=20
> ++// GetGroupPath returns the path to the system group file.
> + func GetGroupPath() (string, error) {
> + 	return unixGroupPath, nil
> + }
> +=20
> ++// GetGroup opens the system group file for reading.
> ++//
> ++// Unlike the file-based parsing functions, it does not restrict the file=
 type
> ++// or limit the amount of data that can be read. The caller is responsibl=
e for
> ++// closing the returned reader.
> + func GetGroup() (io.ReadCloser, error) {
> + 	return os.Open(unixGroupPath)
> + }
> +diff --git a/vendor/github.com/moby/sys/user/user.go b/vendor/github.com/m=
oby/sys/user/user.go
> +index d914c68..2ea96a3 100644
> +--- a/vendor/github.com/moby/sys/user/user.go
> ++++ b/vendor/github.com/moby/sys/user/user.go
> +@@ -97,12 +97,7 @@ func parseParts(parts [][]byte, v ...interface{}) {
> + }
> +=20
> + func ParsePasswdFile(path string) ([]User, error) {
> +-	passwd, err :=3D os.Open(path)
> +-	if err !=3D nil {
> +-		return nil, err
> +-	}
> +-	defer passwd.Close()
> +-	return ParsePasswd(passwd)
> ++	return ParsePasswdFileFilter(path, nil)
> + }
> +=20
> + func ParsePasswd(passwd io.Reader) ([]User, error) {
> +@@ -110,7 +105,7 @@ func ParsePasswd(passwd io.Reader) ([]User, error) {
> + }
> +=20
> + func ParsePasswdFileFilter(path string, filter func(User) bool) ([]User, =
error) {
> +-	passwd, err :=3D os.Open(path)
> ++	passwd, err :=3D openUserFile(path)
> + 	if err !=3D nil {
> + 		return nil, err
> + 	}
> +@@ -154,13 +149,7 @@ func ParsePasswdFilter(r io.Reader, filter func(User)=
 bool) ([]User, error) {
> + }
> +=20
> + func ParseGroupFile(path string) ([]Group, error) {
> +-	group, err :=3D os.Open(path)
> +-	if err !=3D nil {
> +-		return nil, err
> +-	}
> +-
> +-	defer group.Close()
> +-	return ParseGroup(group)
> ++	return ParseGroupFileFilter(path, nil)
> + }
> +=20
> + func ParseGroup(group io.Reader) ([]Group, error) {
> +@@ -168,7 +157,7 @@ func ParseGroup(group io.Reader) ([]Group, error) {
> + }
> +=20
> + func ParseGroupFileFilter(path string, filter func(Group) bool) ([]Group,=
 error) {
> +-	group, err :=3D os.Open(path)
> ++	group, err :=3D openUserFile(path)
> + 	if err !=3D nil {
> + 		return nil, err
> + 	}
> +@@ -232,12 +221,12 @@ type ExecUser struct {
> + func GetExecUserPath(userSpec string, defaults *ExecUser, passwdPath, gro=
upPath string) (*ExecUser, error) {
> + 	var passwd, group io.Reader
> +=20
> +-	if passwdFile, err :=3D os.Open(passwdPath); err =3D=3D nil {
> ++	if passwdFile, err :=3D openUserFile(passwdPath); err =3D=3D nil {
> + 		passwd =3D passwdFile
> + 		defer passwdFile.Close()
> + 	}
> +=20
> +-	if groupFile, err :=3D os.Open(groupPath); err =3D=3D nil {
> ++	if groupFile, err :=3D openUserFile(groupPath); err =3D=3D nil {
> + 		group =3D groupFile
> + 		defer groupFile.Close()
> + 	}
> +@@ -463,22 +452,19 @@ func GetAdditionalGroups(additionalGroups []string, =
group io.Reader) ([]int, err
> + // that opens the groupPath given and gives it as an argument to
> + // GetAdditionalGroups.
> + func GetAdditionalGroupsPath(additionalGroups []string, groupPath string)=
 ([]int, error) {
> +-	var group io.Reader
> +-
> +-	if groupFile, err :=3D os.Open(groupPath); err =3D=3D nil {
> +-		group =3D groupFile
> +-		defer groupFile.Close()
> ++	groupFile, err :=3D openUserFile(groupPath)
> ++	if err !=3D nil {
> ++		if !errors.Is(err, os.ErrNotExist) {
> ++			return nil, err
> ++		}
> ++		return GetAdditionalGroups(additionalGroups, nil)
> + 	}
> +-	return GetAdditionalGroups(additionalGroups, group)
> ++	defer groupFile.Close()
> ++	return GetAdditionalGroups(additionalGroups, groupFile)
> + }
> +=20
> + func ParseSubIDFile(path string) ([]SubID, error) {
> +-	subid, err :=3D os.Open(path)
> +-	if err !=3D nil {
> +-		return nil, err
> +-	}
> +-	defer subid.Close()
> +-	return ParseSubID(subid)
> ++	return ParseSubIDFileFilter(path, nil)
> + }
> +=20
> + func ParseSubID(subid io.Reader) ([]SubID, error) {
> +@@ -486,7 +472,7 @@ func ParseSubID(subid io.Reader) ([]SubID, error) {
> + }
> +=20
> + func ParseSubIDFileFilter(path string, filter func(SubID) bool) ([]SubID,=
 error) {
> +-	subid, err :=3D os.Open(path)
> ++	subid, err :=3D openUserFile(path)
> + 	if err !=3D nil {
> + 		return nil, err
> + 	}
> +@@ -526,12 +512,7 @@ func ParseSubIDFilter(r io.Reader, filter func(SubID)=
 bool) ([]SubID, error) {
> + }
> +=20
> + func ParseIDMapFile(path string) ([]IDMap, error) {
> +-	r, err :=3D os.Open(path)
> +-	if err !=3D nil {
> +-		return nil, err
> +-	}
> +-	defer r.Close()
> +-	return ParseIDMap(r)
> ++	return ParseIDMapFileFilter(path, nil)
> + }
> +=20
> + func ParseIDMap(r io.Reader) ([]IDMap, error) {
> +@@ -544,7 +525,7 @@ func ParseIDMapFileFilter(path string, filter func(IDM=
ap) bool) ([]IDMap, error)
> + 		return nil, err
> + 	}
> + 	defer r.Close()
> +-	return ParseIDMapFilter(r, filter)
> ++	return ParseIDMapFilter(newLimitedFile(r), filter)
> + }
> +=20
> + func ParseIDMapFilter(r io.Reader, filter func(IDMap) bool) ([]IDMap, err=
or) {
> +diff --git a/vendor/github.com/moby/sys/user/user_utils.go b/vendor/github=
.com/moby/sys/user/user_utils.go
> +new file mode 100644
> +index 0000000..c8eb651
> +--- /dev/null
> ++++ b/vendor/github.com/moby/sys/user/user_utils.go
> +@@ -0,0 +1,56 @@
> ++package user
> ++
> ++import (
> ++	"errors"
> ++	"fmt"
> ++	"io"
> ++	"os"
> ++)
> ++
> ++// maxUserFileBytes caps how much data is read from any user-database fil=
e.
> ++const maxUserFileBytes =3D 10 << 20
> ++
> ++// openUserFile opens a regular user-database file with a bounded reader.
> ++func openUserFile(path string) (*limitedFile, error) {
> ++	f, err :=3D os.Open(path)
> ++	if err !=3D nil {
> ++		return nil, err
> ++	}
> ++	info, err :=3D f.Stat()
> ++	if err !=3D nil {
> ++		_ =3D f.Close()
> ++		return nil, err
> ++	}
> ++	if !info.Mode().IsRegular() {
> ++		_ =3D f.Close()
> ++		return nil, &os.PathError{Op: "open", Path: path, Err: errors.New("not =
a regular file")}
> ++	}
> ++	return newLimitedFile(f), nil
> ++}
> ++
> ++// newLimitedFile bounds reads while allowing one extra byte to detect ov=
erflow.
> ++func newLimitedFile(f *os.File) *limitedFile {
> ++	return &limitedFile{
> ++		File:          f,
> ++		LimitedReader: &io.LimitedReader{R: f, N: maxUserFileBytes + 1},
> ++		name:          f.Name(),
> ++	}
> ++}
> ++
> ++type limitedFile struct {
> ++	*os.File
> ++	*io.LimitedReader
> ++	name string
> ++}
> ++
> ++func (l *limitedFile) Read(p []byte) (int, error) {
> ++	n, err :=3D l.LimitedReader.Read(p)
> ++	if l.LimitedReader.N =3D=3D 0 {
> ++		return n, &os.PathError{
> ++			Op:   "read",
> ++			Path: l.name,
> ++			Err:  fmt.Errorf("file exceeds %d bytes", maxUserFileBytes),
> ++		}
> ++	}
> ++	return n, err
> ++}
> +--=20
> +2.35.6
> +
> diff --git a/recipes-containers/docker/files/CVE-2026-61801.patch b/recipes=
-containers/docker/files/CVE-2026-61801.patch
> new file mode 100644
> index 00000000..4dd953fe
> --- /dev/null
> +++ b/recipes-containers/docker/files/CVE-2026-61801.patch
> @@ -0,0 +1,120 @@
> +From 2c56c3d5d089bfa66d01b6c0bb69428e9d5d18c5 Mon Sep 17 00:00:00 2001
> +From: Kir Kolyshkin <kolyshkin@gmail.com>
> +Date: Wed, 24 Jun 2026 12:22:59 -0700
> +Subject: [PATCH] user: limit line length in ParseGroupFilter
> +
> +Since commit 330eb4c ParseGroupFilter uses bufio.Reader.ReadLine with no
> +limits to line length. As a result, reading from e.g. /dev/zero results
> +in the program using ParseGroupFilter to keep allocating memory until
> +it's OOM-killed.
> +
> +The fix is to revert 330eb4c (to switch back to bufio.Scanner) and
> +increase the scanner buffer. The buffer size of 1M should be sufficient.
> +
> +Add a test (which timeouts or OOMm before the fix).
> +
> +CVE: CVE-2026-61801
> +Upstream-Status: Backport [https://github.com/moby/sys/commit/2c56c3d5d089=
bfa66d01b6c0bb69428e9d5d18c5]
> +
> +Backport Changes:
> +- Cap ParseGroupFilter line length for CVE-2026-61801 in vendored
> +  v0.4.0. p2 adds the file-read limits that complete this
> +  mitigation and address CVE-2026-135844.
> +- Adapt the source path for Moby's vendor tree. Moby does not vendor the
> +  upstream user_test.go regression test.
> +
> +Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
> +Signed-off-by: Pawe=C5=82 Gronowski <git@grono.dev>
> +Signed-off-by: Yogita Urade <yurade@cisco.com>
> +---
> + vendor/github.com/moby/sys/user/user.go | 57 +++++++++-------------------=
-----
> + 1 file changed, 16 insertions(+), 41 deletions(-)
> +
> +diff --git a/vendor/github.com/moby/sys/user/user.go b/vendor/github.com/m=
oby/sys/user/user.go
> +index 198c493..d914c68 100644
> +--- a/vendor/github.com/moby/sys/user/user.go
> ++++ b/vendor/github.com/moby/sys/user/user.go
> +@@ -180,52 +180,22 @@ func ParseGroupFilter(r io.Reader, filter func(Group=
) bool) ([]Group, error) {
> + 	if r =3D=3D nil {
> + 		return nil, errors.New("nil source for group-formatted data")
> + 	}
> +-	rd :=3D bufio.NewReader(r)
> +-	out :=3D []Group{}
> +-
> +-	// Read the file line-by-line.
> +-	for {
> +-		var (
> +-			isPrefix  bool
> +-			wholeLine []byte
> +-			err       error
> +-		)
> +-
> +-		// Read the next line. We do so in chunks (as much as reader's
> +-		// buffer is able to keep), check if we read enough columns
> +-		// already on each step and store final result in wholeLine.
> +-		for {
> +-			var line []byte
> +-			line, isPrefix, err =3D rd.ReadLine()
> +-			if err !=3D nil {
> +-				// We should return no error if EOF is reached
> +-				// without a match.
> +-				if err =3D=3D io.EOF {
> +-					err =3D nil
> +-				}
> +-				return out, err
> +-			}
> +=20
> +-			// Simple common case: line is short enough to fit in a
> +-			// single reader's buffer.
> +-			if !isPrefix && len(wholeLine) =3D=3D 0 {
> +-				wholeLine =3D line
> +-				break
> +-			}
> ++	var (
> ++		s   =3D bufio.NewScanner(r)
> ++		out =3D []Group{}
> ++	)
> +=20
> +-			wholeLine =3D append(wholeLine, line...)
> +-
> +-			// Check if we read the whole line already.
> +-			if !isPrefix {
> +-				break
> +-			}
> +-		}
> ++	// A group's user_list may be arbitrarily long, so allow lines that are
> ++	// much larger than bufio.Scanner's default maximum token size (64 KiB).
> ++	s.Buffer(nil, 1024*1024)
> +=20
> ++	for s.Scan() {
> + 		// There's no spec for /etc/passwd or /etc/group, but we try to follow
> + 		// the same rules as the glibc parser, which allows comments and blank
> + 		// space at the beginning of a line.
> +-		wholeLine =3D bytes.TrimSpace(wholeLine)
> +-		if len(wholeLine) =3D=3D 0 || wholeLine[0] =3D=3D '#' {
> ++		line :=3D bytes.TrimSpace(s.Bytes())
> ++		if len(line) =3D=3D 0 || line[0] =3D=3D '#' {
> + 			continue
> + 		}
> +=20
> +@@ -235,12 +205,17 @@ func ParseGroupFilter(r io.Reader, filter func(Group=
) bool) ([]Group, error) {
> + 		//  root:x:0:root
> + 		//  adm:x:4:root,adm,daemon
> + 		p :=3D Group{}
> +-		parseLine(wholeLine, &p.Name, &p.Pass, &p.Gid, &p.List)
> ++		parseLine(line, &p.Name, &p.Pass, &p.Gid, &p.List)
> +=20
> + 		if filter =3D=3D nil || filter(p) {
> + 			out =3D append(out, p)
> + 		}
> + 	}
> ++	if err :=3D s.Err(); err !=3D nil {
> ++		return nil, err
> ++	}
> ++
> ++	return out, nil
> + }
> +=20
> + type ExecUser struct {
> +--=20
> +2.35.6
> --=20
> 2.53.0
>
