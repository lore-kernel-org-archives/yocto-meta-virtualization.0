Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20368.1795988930315298190
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 13:48:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TP3A3bCj;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: john.madieu@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6072213f8f.0
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 13:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795988928; x=1796593728; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nKgPZzDq4iPZ62kj0eW6U9C8FMK3TtqInvhVKFj+UM=;
        b=TP3A3bCjmvwT2CGRENTWKFSjMUL/Zz7GQhzWJvQS9NtqKDpnyK87FIj5I4+c8gbkc0
         oeaXvqBnSf9x8LExrgRO0yk4wcieY7Cx9oXyIF9gK2pFSCREsk8rbwJNVujYVsxH9O40
         HxqWVn618kXrGKowHid0ToZ3DMkQmfgAbpu+CRNS0xUB6C98EV8uAYqqTerLn9xLOckA
         SFIDd+u54cmCnm9yOeQwUD2ESpWP66dMpy3yO+Fc3jDM0FBSUoCJAqfpG4hJDWpCVpUn
         mtgj51ByHRxY65/2NAZGePOs8vorHkiJz3MwxheQycUXQrQpHTntU5mNVN53jSs0M4vV
         u4ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795988928; x=1796593728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nKgPZzDq4iPZ62kj0eW6U9C8FMK3TtqInvhVKFj+UM=;
        b=iPyNYF0WNSgmA5LJB2qibpOLQvuhUeS6qYlyIdzgMj0K6QDK3UFbm7gDjPUzTIeR6z
         quLngJ2xYWcJsHqJYam34FMg4K4tkDi4ZY7XNldNS/89xyXILCeF89FHHPSOPcRrEFNJ
         BLD34SEyVzUfPHeDVgo0C9y1R0MSeLU7nnqRHDmGh908m3EoawD1gqRuZDAsweJ0i1S+
         2vK3v/MSs5DBz6djPvlZzQ/idg4JbkKa+30dN+Ht8h95T81TRIgM2PqVnL9ko/g4/rQu
         8/ysoqQFAPqETE9bIWScl1uW9TAXEAjn/M7QmH0y5BNl4cjfkHWo747P6KEYTgvYGGy6
         2UQA==
X-Gm-Message-State: APuU4Z95mJ0Kr+W2VeUHF+eCv8mlfGm2Bui3ZlqOJ84Q1UlK5iazk+Ap
	j8r9Atk23JKzY0+6okj23szZNZTKN31qBQNbxYVdj+wPXf9oDacpEIpsizz3P80yhVc=
X-Gm-Gg: AZFdTZcWRn/6pkARpo/U8zj8uK2O5yE+A9wADYukF2FjTaG0PTzqh0U/MmrWdP3tClU
	87EetkfCbwNrHE6+uwZ/aHpvCXQFxpItylj7YYkKau2ilvJ9aoRAg5kHztrj3rwlmb+GJe31WHH
	44JTtkbEp1MjbufOJTb7ihZMr6HoODtQBEa2SRoOFdaUC+L4gsIGlBAsw24n7hyUaFnfe3m6KSp
	GJi/hqMzjrwz9r80AXfwq64XcyzQkwiTAh0/B4Qp1tQPl02QwCU52kR7fI8ZabvEIe9QZU6/MQR
	TGB6pzd/LmEXHbGw9VIAYjJezpk1Wdq3880YU+kgLIIpfiujnm9Pu/ToVfRa9uMYdhL+Uor/SoO
	RHAlR99KKbYUSMmTh3HdVebq3cGnbKBY7gJ73I9lAMUzUZWi3xCfLSFr455rIKEITM7CWwiYYQQ
	7pv+HpGlATZXOflvflwFFv1zj7gN3DtTahWTMSUMBGoUzF+4UjjEtuE/S6Yl6qSemo9pBJq/tB7
	Ir3Fs4in0nIewE24wbHCRpURCYokJgyc7/yYJKgEs2i3/aknT3jnqSFb6JgxKGexoV5zVpJKGCQ
	bEQjsVfBB5dOCcEfLxggl0DJLMEbXUHGSZjj3wo/d46Ze5UZQvG+NKcA/p54HMlBodn8GBP7NP6
	ZC55XQq829d73mj0cE68vQ4dnq8QplLs7nHKaUG1GHHI0oRaJBGvRTh1c1kODtFUISe9jSpORbP
	A2oRoT69okaX5Ux0w=
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4aa55bfeb43mr71724752f8f.12.1795988928331;
        Sun, 29 Nov 2026 13:48:48 -0800 (PST)
Return-Path: <john.madieu@gmail.com>
Received: from jma-lap (2a02-8440-2604-b026-f9b8-494a-4e8e-28be.rev.sfr.net. [2a02:8440:2604:b026:f9b8:494a:4e8e:28be])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm58065168f8f.36.2026.11.29.13.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:48:47 -0800 (PST)
From: John Madieu <john.madieu@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	John Madieu <john.madieu@gmail.com>
Subject: [meta-virtualization][PATCH 1/2] docker-moby: drop the check-config patch for MEMCG_SWAP
Date: Sun, 29 Nov 2026 22:48:18 +0100
Message-ID: <20261129214819.2587429-2-john.madieu@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129214819.2587429-1-john.madieu@gmail.com>
References: <20261129214819.2587429-1-john.madieu@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 21:48:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10195
Content-Type: text/plain; charset="utf-8"

check-config.sh of docker-v29 only checks MEMCG_SWAP on kernels older
than 5.8, so the patch that skipped that check on 6.1+ kernels has
nothing left to do.

When the patch was refreshed for docker-v29.0.0-rc.1, its hunk moved
onto the CGROUP_PIDS check, where it opens an if in one { } block and
closes it with fi in the next. The installed check-config.sh stops
with a syntax error after the optional features, before the network
and storage driver checks.

Drop the patch.

Signed-off-by: John Madieu <john.madieu@gmail.com>
---
 recipes-containers/docker/docker-moby_git.bb  |  1 -
 ...g-make-CONFIG_MEMCG_SWAP-conditional.patch | 55 -------------------
 2 files changed, 56 deletions(-)
 delete mode 100644 recipes-containers/docker/files/0001-check-config-make-CONFIG_MEMCG_SWAP-conditional.patch

diff --git a/recipes-containers/docker/docker-moby_git.bb b/recipes-containers/docker/docker-moby_git.bb
index 271f006e..ed944a69 100644
--- a/recipes-containers/docker/docker-moby_git.bb
+++ b/recipes-containers/docker/docker-moby_git.bb
@@ -53,7 +53,6 @@ SRC_URI = "\
 	file://docker.init \
         file://0001-cli-use-external-GO111MODULE-and-cross-compiler.patch \
         file://0001-dynbinary-use-go-cross-compiler.patch;patchdir=src/import \
-        file://0001-check-config-make-CONFIG_MEMCG_SWAP-conditional.patch;patchdir=src/import \
 	"
 
 DOCKER_COMMIT = "${SRCREV_moby}"
diff --git a/recipes-containers/docker/files/0001-check-config-make-CONFIG_MEMCG_SWAP-conditional.patch b/recipes-containers/docker/files/0001-check-config-make-CONFIG_MEMCG_SWAP-conditional.patch
deleted file mode 100644
index b7fe5775..00000000
--- a/recipes-containers/docker/files/0001-check-config-make-CONFIG_MEMCG_SWAP-conditional.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From 28c115da3c6c2e6edda08c30a779f1ffaab2fbc7 Mon Sep 17 00:00:00 2001
-From: Bruce Ashfield <bruce.ashfield@gmail.com>
-Date: Fri, 18 Oct 2024 18:27:16 +0000
-Subject: [PATCH] check-config: make CONFIG_MEMCG_SWAP conditional
-
-Kernel's equal to or greater than 6.1 no longer have this
-option. See this kernel commit:
-
-   commit e55b9f96860f6c6026cff97966a740576285e07b
-   Author: Johannes Weiner <hannes@cmpxchg.org>
-   Date:   Mon Sep 26 09:57:04 2022 -0400
-
-       mm: memcontrol: drop dead CONFIG_MEMCG_SWAP config symbol
-
-       Since 2d1c498072de ("mm: memcontrol: make swap tracking an integral part
-       of memory control"), CONFIG_MEMCG_SWAP hasn't been a user-visible config
-       option anymore, it just means CONFIG_MEMCG && CONFIG_SWAP.
-
-       Update the sites accordingly and drop the symbol.
-
-       [ While touching the docs, remove two references to CONFIG_MEMCG_KMEM,
-         which hasn't been a user-visible symbol for over half a decade. ]
-
-       Link: https://lkml.kernel.org/r/20220926135704.400818-5-hannes@cmpxchg.org
-       Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
-       Acked-by: Shakeel Butt <shakeelb@google.com>
-       Cc: Hugh Dickins <hughd@google.com>
-       Cc: Michal Hocko <mhocko@suse.com>
-       Cc: Roman Gushchin <roman.gushchin@linux.dev>
-       Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
-
-Upstream-Status: Inappropriate [embedded specific]
-
-Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
----
- contrib/check-config.sh | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-Index: import/contrib/check-config.sh
-===================================================================
---- import.orig/contrib/check-config.sh
-+++ import/contrib/check-config.sh
-@@ -253,9 +253,11 @@ echo 'Optional Features:'
- 	check_flags SECCOMP_FILTER
- }
- {
--	check_flags CGROUP_PIDS
-+	if [ "$kernelMajor" -lt 6 ] || [ "$kernelMajor" -eq 6 -a "$kernelMinor" -le 1 ]; then
-+		check_flags CGROUP_PIDS
- }
- {
-+	fi
- 	# Kernel v5.8+ removes MEMCG_SWAP_ENABLED and deprecates MEMCG_SWAP.
- 	if [ "$kernelMajor" -lt 5 ] || [ "$kernelMajor" -eq 5 -a "$kernelMinor" -lt 8 ]; then
- 		CODE=${EXITCODE}
-- 
2.25.1

