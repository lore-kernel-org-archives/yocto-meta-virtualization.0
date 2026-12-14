Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88651.1797289989306495655
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 15:13:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ehS8hk+a;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso1385005e9.0
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289988; x=1797894788; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oXvxN7qmrx5Nh3O9/lh3PqfuPxvxbuoEARwesGXrg7g=;
        b=ehS8hk+aYKuDaGCtsOFiuCHFzvoCulfn9wfnky2IDRDuOOGIhoC5HK2RXklvVkENFM
         397xmIQdEW94iVVfhdAtt36+eKiJnR88YIw7+3bZVmpi43DwCNx7HAIc63zrn2UJn1Np
         Md8OAtd/1s2qQbMeR5OeTVu2wvevQilSSqI9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289988; x=1797894788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oXvxN7qmrx5Nh3O9/lh3PqfuPxvxbuoEARwesGXrg7g=;
        b=2aCsnIZEgKIVS548LwNZ+J8oaAc0z1iakdDGVDXASO3NxvTBeU+wmiweOXgfhiD+bA
         W9hR/0GbU3uKurwTupXooUfCV9fuEU2L2A8pzwQVBukcmCmnMWVu82a8TeGa8JjpRPkQ
         hkImPXMJ5AxxNYzvCa9XdEB/q/U6TXPWIB+IZHArF+FoVklwFXbN0ew/MTSJ79sVk/VV
         IuDCaZy63JSEqCJWpd15Zx4FfiELSvyoo08oiEDpdUV6mBIVWGQUy0RWq8PKCaN5ELM5
         6UOHGr7teyOiaMEBSSlCZPiwYLCq9owdG1iYW37XZ9AXkfeEfKp1bZyG4iTdiKhXA7Rk
         Om7A==
X-Gm-Message-State: APuU4Z/XPCSDJQ+Z9jbckwzVRZqJqlxkRsBDS1i3ltgIscrNLo1OjdVr
	Xktk5fz7+ymzI1NaYJg31ZcdvCAGf18pqUbp67NaOjBQFsozIxuWe/6zPJXtvQq354kDdg6WAUk
	u3czZZHc=
X-Gm-Gg: AZFdTZcR8X4gjZ9YfEie4XZrNIUhRNNZaisI4jXOxIxfqRpFs5eWL+5hqu7u5xsoVij
	hX0HycSFdbKm5ptoiAzG/cGuzT1zNilEDOEoG0muBzHW7J0zCh6v5szThifL1UJgC3QCtvRfiST
	xqSCDV4SLELoggXH6+hDsZ2PUEvXwOJCPneMXRR05ULef8ucncOU6MzboUeFEnZ1K2mosUgnkWq
	2d5P1icRHWUdqza4e2AuOjDapVy2IGxKuodgKQV5Kdjp5IrtHIPE80zzOBftdY1v6h0neIVT0xh
	gNvqM46sZrEtJS10daTbRgPIvPAOsJzn8RnjeY1bSbKpAX/o+TgQSFKXVkUXw3TiPDNeOb4KoUd
	qUI8QtXQCQw3mc6w3OV5PExLz7fTbO/GrC0E/XC53XvwIt7ssvKN55DZSklU/wyzcAA36t0e7Id
	b0Ig2TKeCmrzRU17f+DLPkV5yACzV9mRmDrCcOR5AQqZOk2dORNHdNk1hQh+CYg1JZpeD/irSVA
	MQ6tjftfh47aRCu1PrKubBry3QqT15BOL7LjKvvgZQjNTiskWcgkvsHUPR+EYv5jKuvKfC/dCIy
	Q2T+6WuoemXTS3gkBbaEB17Y8Tqe7l1uMUc+SuVERgx2c8U8Y7kuT99OOEThzlRl6zG1zJX5oIF
	no2Y=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc368b910cmr130411215e9.33.1797289987786;
        Mon, 14 Dec 2026 15:13:07 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186e8c5sm1050907f8f.8.2026.12.14.15.13.05
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:07 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization] [PATCH 3/4] docker: Use a boolean for DOCKER_UNIFIED_PACKAGE
Date: Mon, 14 Dec 2026 23:12:53 +0000
Message-ID: <20261214231300.48048-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 23:13:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10227
Content-Type: text/plain; charset="utf-8"

Convert DOCKER_UNIFIED_PACKAGE to use a true boolean type since "True" would
be converted by bitbake automatically and fails in a contain().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 recipes-containers/docker/docker.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/recipes-containers/docker/docker.inc b/recipes-containers/docker/docker.inc
index 711a242e..8b9cd026 100644
--- a/recipes-containers/docker/docker.inc
+++ b/recipes-containers/docker/docker.inc
@@ -174,5 +174,5 @@ FILES:${PN}-cli += "${bindir}/docker"
 
 # set to "False" if packages should be generated for the cli and engine, and
 # NOT rdepend to get a classic one-package install
-DOCKER_UNIFIED_PACKAGE ?= "True"
-RDEPENDS:${PN} += "${@bb.utils.contains("DOCKER_UNIFIED_PACKAGE", "True", "${PN}-cli", "", d)}"
+DOCKER_UNIFIED_PACKAGE ?= True
+RDEPENDS:${PN} += "${@'${PN}-cli' if d.getBool('DOCKER_UNIFIED_PACKAGE') else ''}"
