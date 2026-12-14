Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88654.1797289991273987770
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 15:13:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SRqsQ9Mm;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so91218f8f.0
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289990; x=1797894790; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNJ2r8cMqizGJKCTQrqQHnCQ+AoPbk6Uui5RcBJ9MVw=;
        b=SRqsQ9MmqQSVxB0BanSSm9Iu5MLgHvU3IvX4b8/VaWs6WTilIccQJ14iLYELb9IDrQ
         S/xDHgOhFWgb84SaaaahK+BdaHhVwyDaCoyobGELVyo6DA0XC1LJynm2V+Aj9LEdG5zW
         hRCgyoOPtWvIcpoq5NtPbBx1CfvcUALK4+fLg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289990; x=1797894790;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNJ2r8cMqizGJKCTQrqQHnCQ+AoPbk6Uui5RcBJ9MVw=;
        b=Y/A4SE3hAo7OhZiD7QgvfTEtf4IVzRrRzKHqJYX5uwn3M5FF153T/x/q72sXxflULP
         V/zOEp5GOKjL1jNVw4ndwsfNeFqR4s3jtbrYtlGqKmLxWZGCs5bDiCAMEhQsOJfKeaYV
         KtxK7d3vKuWr2jfZlpuvvLLb349DM6ZGBxGczWD9sBvb/XKx47E2JoXyxEuWkM1RJdVG
         bqsx+uefepR1wh/FnpcWaY1a0Nskj8eHLjpZMhKudXhk9JtJp1wK553KvgV4sHiLPDht
         2NSXkeqGcRa5RTygLN0NkFts7SIoEzrmGe3QVIpjIdmIaYh7/JJfAIl9rx43ODzT0C42
         codQ==
X-Gm-Message-State: AB4q+uG1VEiNLL/I+u4D88lyDamYgti3uflrN1+H7cpEQfotj3naHo9Y
	XqKPg8c745fHlNxz3DxPCMEJl1b6MnSl+9SnFJB5M2FBbEX+9jZ5dGjOruxHCqx9la+WcIfCkna
	IC7R5PCU=
X-Gm-Gg: AZFdTZdMrrXk4WWPJVsUOJAimx4YUOLyHvGGF1CGSGqdCYV9V8YFvidHN9vfbs6wf5G
	j7MOJD9B7IryoTI49HqlxlpxQ9R/pxkoOs3cpwkpGzdj4gT8M98fllX8tTNu7C8kLnjpX4o440W
	O/p5rq7GFQtCBqtSkgVQC+Voo6RtJtOeuMAbKye8MxQNiTM7mSPGiqTXHFHjFG2tHvoRYXvqOde
	dPijVWNRxkGWfOSf8E84m45FFMFqgCs6PmWfMZcviiy4DkhjmJSjgQfdvbN3TQuWgYgFLhnCcGS
	PO+7I8IaJtB/jKcyUP3LLcgRuH1T4jhdsyXQzbzsJfJRhnEOd1ctLTjfJoVrANdcj2U2xs0NOeR
	qKsKedmM/0vfUWun6u1xjmjRV/zmJ09hFJrDaqg2dVwR4gHW9bSLTHwtYzjtQCRVzUFqe6bzqUz
	Dd1M1QbCTyguA+eIfrIq4B0a5V/IMXFMR76QUXMv9LhQ3yxAW794UZ+btlDi0HqfkveJEc+IqHC
	qcEPahPRc8DfajQVlHHwQmnBeCWHPDn4n1bL8kzclTzREZNfLS/QjBuNtOnC5NqMt6iD0XvvOT/
	Gt0bUUgucvGgPoggV5jKMwWEHQJShJwcY3BalUUYIGp/NPJdmqA7GDlKcMyN27uuMvkscvHL2cP
	hjek=
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id ffacd0b85a97d-4e55a2126a5mr9904249f8f.40.1797289989757;
        Mon, 14 Dec 2026 15:13:09 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186e8c5sm1050907f8f.8.2026.12.14.15.13.07
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:09 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization] [PATCH 4/4] bootimg_efixen: Check INITRAMFS_IMAGE_BUNDLE for True
Date: Mon, 14 Dec 2026 23:12:54 +0000
Message-ID: <20261214231300.48048-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 23:13:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10228
Content-Type: text/plain; charset="utf-8"

INITRAMFS_IMAGE_BUNDLE is now a boolean in OE-Core so use the correct
string value that get_bitbake_var would return.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 scripts/lib/wic/plugins/source/bootimg_efixen.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/lib/wic/plugins/source/bootimg_efixen.py b/scripts/lib/wic/plugins/source/bootimg_efixen.py
index 51c6ed20..00d554c0 100644
--- a/scripts/lib/wic/plugins/source/bootimg_efixen.py
+++ b/scripts/lib/wic/plugins/source/bootimg_efixen.py
@@ -65,7 +65,7 @@ class BootimgEfiXenPlugin(SourcePlugin):
                 kernel_options = bootloader.append.strip()
 
         kernel = get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") == "1":
+        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") == "True":
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel = "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"),
@@ -154,7 +154,7 @@ class BootimgEfiXenPlugin(SourcePlugin):
         # Install dom0 kernel — xen.efi resolves paths in xen.cfg
         # relative to its own directory (EFI/BOOT/)
         kernel = get_bitbake_var("KERNEL_IMAGETYPE")
-        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") == "1":
+        if get_bitbake_var("INITRAMFS_IMAGE_BUNDLE") == "True":
             if get_bitbake_var("INITRAMFS_IMAGE"):
                 kernel = "%s-%s.bin" % \
                     (get_bitbake_var("KERNEL_IMAGETYPE"),
