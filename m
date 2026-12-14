Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88648.1797289987375681022
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 15:13:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=D7HU7MRK;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.47, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso1417735e9.2
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289986; x=1797894786; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KqiOWOgLDdgnsP7Xne1ZivPyqDsb3q0JdtAB6/evNZQ=;
        b=D7HU7MRKfzfkY/zYLuJApwWW189Q8yKCFwEuSlflYIn0+S6HMhXsLBC7E2nBfpNRxJ
         Wyzb13bTeKndSIfRrxvoFspWlT68VKlfthCzNrtEHY/M6I/68aveg8YKNKP2cuYD6A2I
         1pWC+AJ7hVniII7j9BcH91KnOcb2opsy3ICSc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289986; x=1797894786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KqiOWOgLDdgnsP7Xne1ZivPyqDsb3q0JdtAB6/evNZQ=;
        b=cxewMOJs31ZxYNwJY9PpTz2btRdUvbsd0mmeiw+opRRCnNo+UlDtJLlDD4GlLGycME
         nuvRyCe40xxubIy3tn32N0bmhK1WPJwPkE+fSWzV/wSd2yYSNm5OmQYuNoaKjkja2g9k
         PDYsrKhCfQc6nAnVEGYFqXY0UEEYKTZLK+M0UVu5Y9HZ0tUZsduYQnCkBzrwivoRteY8
         KNJwpdUJkWr+IbDbYFfH34vnGUhjW8b4DYrEkP742tPo7cscZ1ZzXV2v1/ozNu07bvDZ
         LXVauGhDQjTkHyk3x37/pWft/WlB+JcHCKU4EiZaBa4JJOnnxqq2c0UWoYnVJE9h/16D
         M2Zg==
X-Gm-Message-State: APuU4Z/aZclFY15c+8NfLU+AF4cV3uB3Wf3XZGCohDvGPDVbYg8IK+4Q
	h+LTY+FCnwXNd0RBEQ5SMPMLRY9Nhw1oCQuLcwKuB3RgE096Aq3vkXlduEILQqdkwDYgUn9OY7b
	utx4Uljg=
X-Gm-Gg: AZFdTZcIqkNebTW7ggYdmX9YMNY0ru4QQZmKqZIYRd61qJD5ED3E/QSLsPBwZZs3fdS
	WJ9m5KcrJmVAgf6Ka97+eYQHvViNSXgFTOFUKpOrtNoUZHUmOjO88eJXYwRg90HjIGstHz3EV9M
	+5hEb4jfGn/fumQp+B7iooi3mGm53Xk0l1HwfR2bP+fl7lVK6sqiCiofUvdM9gJhSn0d8m1z+HY
	vz3KZcsKawmEXNlmvelAALHkfb3XT8eEb1ZZdLEG2GQS0NR5P5DIuD1u21IZHTFK0jLhfBkmjnB
	IkE/V9sls0zoucTqy6H/KbBCm5dIcoPJSS8llNn8C1Bc1wT/GUWXW+eNilRyWTYfVlHD+cPYueu
	7Oe/6p/p6BrZX7e9jtB8TZj5rQIc/wmRenhabhXWgySrrRdWNd3uZZmjRVOmio0YdSdpXWwpgrj
	al6HFBQBzHF4+rI2ELffiFfkStcMc2ubLK1h7NXdZdnPPtJCzk36SPpIU5j9tmhgpCV8vDqomsX
	RudoMoGDTQ0vY7D7L2hjxi2cHjHz6MNAWYb2+vuWFpDemuNOgCXTbXRg8ujoKzMCeWyivDg3EJK
	ElRLiHzqZb/yf/as9oMlN/XZPZp02Paixc89kzA0oaHXTQF9pdMTGg/OhcqebfL7TBasMJbARKk
	mrIc=
X-Received: by 2002:a05:600c:a04:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd8c507b4emr2497175e9.33.1797289985747;
        Mon, 14 Dec 2026 15:13:05 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186e8c5sm1050907f8f.8.2026.12.14.15.13.02
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:04 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization] [PATCH 2/4] ceph,incus,libvirt: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:12:52 +0000
Message-ID: <20261214231300.48048-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 23:13:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10226
Content-Type: text/plain; charset="utf-8"

OE-Core now reads CCACHE_DISABLE and INHIBIT_SYSROOT_STRIP with
d.getBool() so use boolean values.

Swap vartrue() for d.getBool() for consistency with other usage.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 recipes-containers/incus/incus_git.bb   | 2 +-
 recipes-extended/ceph/ceph_git.bb       | 2 +-
 recipes-extended/libvirt/libvirt_git.bb | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/recipes-containers/incus/incus_git.bb b/recipes-containers/incus/incus_git.bb
index b9bde5aa..7efe6967 100644
--- a/recipes-containers/incus/incus_git.bb
+++ b/recipes-containers/incus/incus_git.bb
@@ -57,7 +57,7 @@ require go-mod-licenses.inc
 inherit go goarch pkgconfig systemd go-mod-discovery
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 INSANE_SKIP:${PN} += "already-stripped"
 
 # Disable CGO during discovery (uses pure-Go incus-migrate target)
diff --git a/recipes-extended/ceph/ceph_git.bb b/recipes-extended/ceph/ceph_git.bb
index af450324..9c5b95e3 100644
--- a/recipes-extended/ceph/ceph_git.bb
+++ b/recipes-extended/ceph/ceph_git.bb
@@ -282,7 +282,7 @@ PACKAGES += " \
 INSANE_SKIP:${PN}-python += "ldflags buildpaths"
 INSANE_SKIP:${PN} += "dev-so"
 INSANE_SKIP:${PN}-dbg += "buildpaths"
-CCACHE_DISABLE = "1"
+CCACHE_DISABLE = True
 
 CVE_PRODUCT = "ceph ceph_storage ceph_storage_mon ceph_storage_osd"
 
diff --git a/recipes-extended/libvirt/libvirt_git.bb b/recipes-extended/libvirt/libvirt_git.bb
index 3013a36b..f8cad396 100644
--- a/recipes-extended/libvirt/libvirt_git.bb
+++ b/recipes-extended/libvirt/libvirt_git.bb
@@ -47,7 +47,7 @@ USERADD_PACKAGES = "${PN}"
 GROUPADD_PARAM:${PN} = "-r qemu; -r kvm; -r libvirt; -r virtlogin"
 USERADD_PARAM:${PN} = "-r -g qemu -G kvm qemu"
 
-CFLAGS += "${@oe.utils.vartrue('DEBUG_BUILD', '-Wno-error=inline', '', d)}"
+CFLAGS += "${@'-Wno-error=inline' if d.getBool('DEBUG_BUILD') else ''}"
 
 EXTRA_OEMESON += "--cross-file ${WORKDIR}/meson-${PN}.cross"
 do_write_config:append() {
