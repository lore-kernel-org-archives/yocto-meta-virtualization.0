Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20369.1795988933636494770
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 13:48:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VJ0BHhlN;
 spf=pass (domain: gmail.com, ip: 209.85.221.44, mailfrom: john.madieu@gmail.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-498f5fa5103so5748080f8f.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 13:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795988932; x=1796593732; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzDsYxTimfvcwJGT5A93EEOwaMIRqVI9kfTNOel2cm8=;
        b=VJ0BHhlNmtMlSgoMu0mR5RPA4UxuKWXzdw58J0CjMgcufy6W5vOSFYO3fJ9CBdgliS
         ViC6dt06+x+M8WySQvFBiiWDK8/+bnZHM89X52/kmrhoDiyjKxLYbNUsF3CE8uZ5RyRU
         Pb/3+pEH+E9w4BmW2fl+hC81ZsE19XHiVj8Talk9L0KVyxhSlpqs6F9pQ/cy7lBTwshT
         tyU2cctjIJ0fiothF5cTS91/XjKhMU8wP1s2dKc5SARbbLSLFxLfx1QQeyNkygV5OWMC
         /QUul2gxj2yAWpKGur2ElrIOIbAtHii5GoYM6ooH9VZFu1HCRD8Ow2Aljyt/sLXB/MP+
         oFiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795988932; x=1796593732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tzDsYxTimfvcwJGT5A93EEOwaMIRqVI9kfTNOel2cm8=;
        b=ZY06clcoNPiYgZoYiZBX2JVqpWW/gB338oLDj4/0AlhoutejXECXFLwPuB9OrDpjlm
         OSMUP6KhXvXsPAtxRLGKlO/UAgkpZFZjQ+rjtiNv+LUcui5xk+hhfP3TBuMTUXuQCufk
         AxokhOdeeJfb+pALEgwqFbWf71xzKYnJ5D17XJXYEJSLmyILkWisbnCHywa0hKIXODqR
         iazpyik8RPkbWhOzqQHn3AzAK1hqaVmHT7oWDfEXXBK/T5NxxOjxeL1EXt1E9+adVTEt
         xwxJaPu6zqNfal/LqdekAyMu85gY8sKxP4ngI6gSf2tpnkPc34S7q+fJd6Y8qmBQtBv7
         4XEw==
X-Gm-Message-State: APuU4Z/oGq9PFtcmH7SE+RWrCCT1ma/XEGk/d3V2k/lBtrZCBmMOWE6k
	+11yCG/Ku3hb7h+tE9+VoR8zE6XHfJ2mjDf/L4PuDbQo9kuG3EK927wauWigpHveuHE=
X-Gm-Gg: AZFdTZdLiwRAH0jU1tnkqfRsXFIgweir5fHlElhnxByFOfCATVaYO7Sv8PV9W8J3EcC
	tE64UnjWDBBMjhQSekS6pR5SG65TZWKPtI88Bslq/m1+WIHnoQxqrSAB4FW4w4wD7Gbm5TinMrS
	ecmdQWMq8Z84ibx7QbnFrwdDMT2BaA+GZFvLjanICZo/t3LPpTq71UX/H599+bAzBdPiAMe/XgP
	1nXk5bVK3ARIFU2ytQCIbWNRm2fQUykmBBBtOVJ8O75lcNTSTtZFkFjAhFf7LQuokA+UHrTXmjh
	ei2M9C58Lg9MqI/MZw1FqsA087UW5m99Yl1iIUTma3YF3/NdgAqrV8sBr/WVQwTBycIwzygI5tY
	pxDv6DZ6m2WjcmGeAQ4gOB2XoNIFqVRdmx9V6AQVmJ7VP7sfIBGa6Sk1CWleJ7QjOsyPfZtaJ5j
	O9R1HutYGE0BoitM5ibwy8QFckeLLahhXmUJEHFyUgMGXFlf+zIlwijYwIQzbWPyMU/Z1BoIx/K
	vYHkkYZxuZzrvtPu1ZpKTiCnDbbIJ/0BFogT4CvDG8jFoHWvXkOWZF9VzP4KIi0ygkugVAO/pkM
	1fa5BEGki8j4CCupwVJqfgVtkLhE8hTHy/eTrM/FmvUBpkw7jcjfQWdz37a3PHNlOQvd7ht48ZV
	wloYqVSVIBxybd40eoTlz3Idyq8ZGaarZ9E7J0iyi6VxsIWOYUMGjNJr0abnOcQDbWG064XmpT9
	NGIkgxSXjqd6PfADVtyNhRgpN7NoQHNZHRW7/d
X-Received: by 2002:a5d:5888:0:b0:4a7:8406:1e91 with SMTP id ffacd0b85a97d-4abb532eaf0mr54037832f8f.30.1795988931647;
        Sun, 29 Nov 2026 13:48:51 -0800 (PST)
Return-Path: <john.madieu@gmail.com>
Received: from jma-lap (2a02-8440-2604-b026-f9b8-494a-4e8e-28be.rev.sfr.net. [2a02:8440:2604:b026:f9b8:494a:4e8e:28be])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm58065168f8f.36.2026.11.29.13.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:48:50 -0800 (PST)
From: John Madieu <john.madieu@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
	John Madieu <john.madieu@gmail.com>
Subject: [meta-virtualization][PATCH 2/2] container-registry: default to insecure only without a secure registry
Date: Sun, 29 Nov 2026 22:48:19 +0100
Message-ID: <20261129214819.2587429-3-john.madieu@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129214819.2587429-1-john.madieu@gmail.com>
References: <20261129214819.2587429-1-john.madieu@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 21:48:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10196
Content-Type: text/plain; charset="utf-8"

container-registry.conf sets CONTAINER_REGISTRY_INSECURE ?= "1" and
its header says to override CONTAINER_REGISTRY_SECURE = "1" for a TLS
registry. Doing just that leaves both variables at 1, and parsing
stops with "CONTAINER_REGISTRY_SECURE and CONTAINER_REGISTRY_INSECURE
cannot both be set to '1'", so CONTAINER_REGISTRY_INSECURE = "0" has
to be set as well.

Derive the default of CONTAINER_REGISTRY_INSECURE from
CONTAINER_REGISTRY_SECURE, so that the documented override is enough.
An explicit CONTAINER_REGISTRY_INSECURE still wins.

Signed-off-by: John Madieu <john.madieu@gmail.com>
---
 conf/distro/include/container-registry.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/conf/distro/include/container-registry.conf b/conf/distro/include/container-registry.conf
index 357e7913..1ab512f5 100644
--- a/conf/distro/include/container-registry.conf
+++ b/conf/distro/include/container-registry.conf
@@ -24,6 +24,6 @@
 
 CONTAINER_REGISTRY_URL ?= "localhost:5000"
 CONTAINER_REGISTRY_NAMESPACE ?= "yocto"
-CONTAINER_REGISTRY_INSECURE ?= "1"
+CONTAINER_REGISTRY_INSECURE ?= "${@'0' if d.getVar('CONTAINER_REGISTRY_SECURE') == '1' else '1'}"
 
 IMAGE_FEATURES:append = " container-registry"
-- 
2.25.1

