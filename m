Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8546.1798118190952067683
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 24 Dec 2026 05:16:31 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so17049265e9.3
        for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 05:16:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118189; x=1798722989;
        h=to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q4oojghGKxLowOGPtqzqgD9c+vszmqRgdmG9xFHKXts=;
        b=ZDxBXyIulzxftbLYnGo2K6x+26OAhwrPDB2egqMjrmHs2c6ApXZtypbHE8/pfeIEEO
         IhUeaPfTQX4+f4xRETodNL3eoO2u/LNv8W0H1s6Zw1JzYH6OmHSJWnVdHjg2q+uVKrsF
         rHeSQakqb949Tc7ldyQ9ZMWoawgeU+fen06JY4EQetuKxTJ793H6pi7BEpf8NQ0tnsBS
         FQRx8J3mZFUmnqz+pcB6rIFhnDtH8jNiw2TzJvlKm0kZbuiA1BmLzKxNa1j4J80z4/xA
         Wfzu+eJraKgV+mMFyZwS13QBXwYfjedBqjMejPhbTxqV2dTpjExn3no4IlX3J9bjAK0r
         QFpA==
X-Gm-Message-State: AB4q+uEim52sz5D1j2ADO6T4GsKr0f1cM2WtK6O7INgteF3eFNUNdUgw
	dOku75axhBtryZ7Of1KIqLW6XkjECg3mvLubSoxYPBe93AfwX0ntmw8yMeDhBNqclPk=
X-Gm-Gg: AZFdTZdMcyFz0ocoK3yXd++wsnsXetvc/TKICRv2YpK3wpmHMJ0wxHwYeqSRfhBpzjm
	5TjuUhUlQfFOiPpnaH/FUjLMiu5n+KlxrmQyHGeJ04fPwrWqtiUHbB7ZZHO+CftAoQ54MmoHE4a
	eHiLSJu+/KJ2DHpYbbZOfDZeeuaNXdog+T3LYSVrGFonJtFdfa+gjeWW6/kK/YYarwVS/znas6P
	rd1+zlHvCKXkpUTgGU4ADeor6pBSzAoyqWsW2Utofuzx+88NZNXRQO89laQ4sfB9GaTqoLfMddd
	eR0wCKdE62UB+yVlX4Aojz/qL7BdHL7BLefJVfuUItYS+Xf61HSah34IbFZB8kYgBmG3GIvTeJs
	ymTQn1lr23YxDf+DtQxSHyi0hd1OowC10NgULsj+/5VRN01vAMaGKi3HeaW6YFo4L/ztd0GM8Fn
	U/5Yvk9MhnkxWma9pnXmYhYI+3BI7zRfrTQQj2KywfV3lVBXNAJH/3odG/L+xQn6ttW5/obtbB2
	bO85pT3+Y5xRco36xGUx4wRIG+ixhtNLzJXTRQVdM9WmwVmSqnrl9zHABhHYxzHRx51KlpwZyhD
	7bM6hwxMwI5X82GEgZ352hS3Wbx6JSTwZbep7pYsMvTGqOlA0rq7jf1D8sMiwHNUxhW9ztI+9B2
	4wDxEQ7/D8lmp/cyFg5Ib+ot3qwIgKfiSfMMRJDa37bRf0sCe3L9l4aWjTrkc5HzyEsRNkg==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr165879485e9.23.1798118189392;
        Thu, 24 Dec 2026 05:16:29 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm383697465e9.1.2026.12.24.05.16.29
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:16:29 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 14:16:30 +0100
Subject: [meta-virtualization][PATCH RESEND v2 4/4] crun: add PACKAGECONFIG
 for krun
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-libkrun-v2-4-864d6bd2cab1@roosesweb.de>
References: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
In-Reply-To: <20261224-libkrun-v2-0-864d6bd2cab1@roosesweb.de>
To: meta-virtualization@lists.yoctoproject.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118187; l=1245;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=0leRkiPyvyKxmMHt7IEfzVwIKuMgJ1RcwTAeHRfX2Os=;
 b=YIYMNIFKHnMMn+oXdctGH/n2KfaiAhdvBs99X+hjllNcRVm/ru5xKpaZ52nOOKM7A6hdY1Lah
 5fjwC2xOWVaDSkO7qPDc8H9E4exy6mL6SFxkPA07jmH7W8btLhLWSFv
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 13:16:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10253

With krun, crun can run a container in a small virtual machine with its own
kernel, for example with podman run --runtime krun. It is off by default.

Recommend passt, as the network needs it when the guest kernel has no patches
of libkrun.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 recipes-containers/crun/crun_git.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/recipes-containers/crun/crun_git.bb b/recipes-containers/crun/crun_git.bb
index dfb82e7a..c0008834 100644
--- a/recipes-containers/crun/crun_git.bb
+++ b/recipes-containers/crun/crun_git.bb
@@ -43,6 +43,9 @@ PACKAGECONFIG ??= " \
 
 PACKAGECONFIG[caps] = "--enable-caps,--disable-caps,libcap"
 PACKAGECONFIG[external-yajl] = "--disable-embedded-yajl,--enable-embedded-yajl,yajl"
+# run containers as virtual machines, when crun is called as krun or with the
+# annotation run.oci.handler=krun
+PACKAGECONFIG[krun] = "--with-libkrun,--without-libkrun,libkrun,libkrun,passt"
 # whether to regenerate manpages that are already present in the repo
 PACKAGECONFIG[man] = ",,go-md2man-native"
 PACKAGECONFIG[seccomp] = "--enable-seccomp,--disable-seccomp,libseccomp"

-- 
2.56.1

