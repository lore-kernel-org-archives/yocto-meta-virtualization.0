Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26024.1796012829339257443
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 20:27:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CptLRV3J;
 spf=pass (domain: gmail.com, ip: 209.85.222.172, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495d543b91so606217285a.0
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 20:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012828; x=1796617628; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/D/mLRv7fhdQnFuo+PCdPhklX4dbt9Ztj8++/P21V64=;
        b=CptLRV3JUHye3GQdklI9GhIN3A+VxBMngqNsyUYAL0sGKsMPda/ZYv3+Hpwbb0m1w+
         Pn2pJed0xt/C/2tkVeGpjs8Eul6kDqPe6/NrBO4Rcn532AfXX8i088vf0mK2SabPNQIC
         NpqUHnjRBQ/ppOu4TEqmse0S/dO2TRjUJTKbQuRs5hCAmgISa3xp32C7lhb7KjQR1z8n
         UP7KmHYo5i2nAnCPT95LwDJzPgV9QBCnCrEUYb3re/YmpvYnZPPisFXieCfsTd5K4qRJ
         uq3c6MwGPxXMRJrRRYKuZay6wWE8F3lE1sQ5Lzu71JsJ24JQ8utMzKjW8mDujfbBMtcc
         I8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012828; x=1796617628;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/D/mLRv7fhdQnFuo+PCdPhklX4dbt9Ztj8++/P21V64=;
        b=OeW35j89KqjhQkblOOClOSCTr9QWESVsQsIP6jDH412qkv5MX6CC23XGlB+djSOV10
         F2E2425LWS2bzjtdeDvpd36K77dUhOdP68+ASRQHxAdHXfNikEsFpuYzGI1FmsqR1+lP
         ZRbVtsLHys4gUrnjLp+Tr3jXphrncrdIbBkZxgV4Jhp6G4P52IC5eUHPUppoppRy/wAH
         2i1PiDx18pyFbdqqASz/n0+PtLwlslRnUHWAwtW4CSfCSHP5uNkTDGtO5bqME0f6m+OC
         qQ8Q6wqWpqv/Tk8F7m/706lX6i6JgeOa45XF24DSlhC5nfyvH8PUxdXJlLh1cEKzrR3b
         BjtQ==
X-Gm-Message-State: APuU4Z9rAEHT+Yjy1KvgKqYaaFRJz+iOk9Y0KmDghk5JV+8Q2GLk//vA
	/o9k0haNZmR4cwLf0e5ThTmQDv4i84jaRG/Uq5GfmPFNLTGdMpSXw79o
X-Gm-Gg: AZFdTZdK6lHeLnGIzR/tFo6S8tKiLqtxX1gFgV54c14agW7/ZSBb0fFK5ahAq42y9pf
	vXFEx5Oxm8OIU+hC5ifGUcnWUlQaDc3lVWv6hngzsUXiEk0pIi6cDusQhf3zVtOj/8vgrtp/5eQ
	fX3vci9e6JFwDBJn5aLaOKwWwB0pyjosq8jYDn4CbpFOTWNA1HJw3NMLAgIB+fLdF8DwCUQDknU
	dGIcNg7Fx2/c3Wbo97EsD4/lAMGXyt58WFMhyB0qWF5OJ3ZNVlvjvQZs1rafAlE7D3Sgmh1kvaR
	Gl0JfUii9MV9vhCk6QAMlZ/47+wI103erKTST8VPWfZah/eFl9c0LsW35IZc1VK7TVP41332CO6
	tHhpmn6avxkzpLABe9RzoMAmG/K+CB6dYcNZYNaWjHM+j9D4UZ792VB/mTn1fiBGw43lae0vX+9
	9Gw/D4yRST5Fr5ON6VXWFftYsBcurk0LyK5qA6UnWwJi272i2ZDpnjL9Z2ZwMlor30bw5OrrBt3
	ewHZ+i4KW0/rVtJxKku9TWp2/ijtZsH1VChdULQZedN33coXndTHmYH1o42cVp4RycDpDktlwdS
	xfSl5ukUPpj0AZ1Jzk6e9yjNjzMZl9eGbVXVTR6A2VosZxTL3p09qjZSSU2luXjvwfxJP7henAz
	/OyHsGySdDgHdlkM84zJoYS5l1hMztb3U70pNVpDEHdr3NRXMOQ==
X-Received: by 2002:a05:620a:6482:b0:949:35ae:6458 with SMTP id af79cd13be357-949bab0c169mr6144086785a.43.1796012827934;
        Sun, 29 Nov 2026 20:27:07 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm2450511885a.11.2026.11.29.20.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:27:07 -0800 (PST)
Message-ID: <6b0cfb1b.757e2132.247dc9.ba9c@mx.google.com>
Date: Sun, 29 Nov 2026 20:27:07 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Ronaldo Nunez <rnunez@baylibre.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH] xen: fix sstate namespace collision
In-Reply-To: <20261123-sstate-collision-fix-v1-1-ba36dfe1ccdc@baylibre.com>
References: <20261123-sstate-collision-fix-v1-1-ba36dfe1ccdc@baylibre.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 04:27:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10209

> The sstate namespace is defined by PACKAGE_ARCH which defaults to
> TUNE_PKGARCH. Building for a second MACHINE that shares the same tune
> will fail due to a collision on that namespace.

What was the actual error you hit ? Can you put it in the commit
message, along with the two machines ? Without it, I'm guessing at
which part of the build is colliding.

> Set PACKAGE_ARCH to MACHINE_ARCH in both recipe include files, so each
> machine gets an isolated output namespace.

Making the hypervisor machine specific seems reasonable to me, it is
in the same spot as a kernel or bootloader.

xen-tools is a different story. With this, every toolstack package
(the libraries, xl, the python bits) is built and packaged once per
machine, even when the tune is identical. So I'd like to know what
actually differs in xen-tools between your two machines before taking
that. If it's only the hypervisor whose output changes, then only it
needs the change.

> Tested by building xen for qemuarm64 and for a qemuarm64-derived
> machine with the same tune, both now build.

What does the qemuarm64-derived machine change ? If it's adding xen
config fragments, or anything else that changes what gets built, that
would explain which recipe needs to be machine specific.

Bruce
