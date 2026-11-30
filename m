Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25915.1796013223801898193
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 20:33:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DcNRiK9f;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92182125ec0so45800646d6.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 20:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013223; x=1796618023; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FE3wyRpgrulPr+TQDG2Si47NgYiPSTersTI60zo8qtk=;
        b=DcNRiK9fGP6cfRX9W4WTmNdFDIrPyOmnzKiZPkziN5ODl3dBZwzJSrYrlKtHsirRhJ
         ZQpFJoVcUVvpnxdYAp9ExbLLfcgbatIMXJcyHDw1DD0xyLBhVAJVQsOPnJsXPX+vnW2H
         x9//SykEmwd/LTJGHncsl7Kc2ubcFj+W/wrSncZ9WSzHcngztn4SmeWEAFS8XVTfGJLK
         rI7ygZjiUC4S/n4KVCacjeUuul1A3BBavG4Ohwfk7JRQ++xvrn/Xh4OvkKLyqMNlJZXB
         djRoryoSh5V6JoZqMnve0iRy6vGJxaFSYhBegxzGSV0X94iqnXHp79cstzHgo8ugZjkX
         qciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013223; x=1796618023;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FE3wyRpgrulPr+TQDG2Si47NgYiPSTersTI60zo8qtk=;
        b=RPt6WZOH8NvBVZVjv5fbz3esmVT4kd4S1pgoRe8BM8+22ibOAENUxMhghK4c/9nKGC
         eOBdVivX5hpUkrc2LgM6UiNx78Fz6T+1OVuLT0xBXy97ezMePV+03kTxckzTi9PtGshZ
         dKQ+RRPSvWvowUSSQHLnNdXvrUWTzyn6L993SX9/CiWEfHfEfyjql3tsI2/wV36Sp0q0
         sBGUPlZv+b+mumQ+pQ7cxd1J77l7w68Q3ypN8eS2/bLOKxa8b4/OHR+HvvB5aZeQD8NC
         fu1LXpuERgDDiuL/zGf1YvE9LZJcVSWtFT+LHhu2Orem+zsS0rpZzJi8DLOJ1KMDCgq1
         YGjA==
X-Gm-Message-State: APuU4Z/mq9DDd63zwAcymYHNlYCPshCJfAnsc3si/DFOHgVPhCRBUsfZ
	7Y29fAry84Akng5K9JGY/ifAf5W7jEXweflJk0f1bp0+8UU9z8cGGnpD
X-Gm-Gg: AZFdTZfNplb9JPlM/eWfPt/doTpy1LEWbvthnpkGr9Xi+gzUakdoSUmTHx9UKUdLaYx
	Z6zWZ6jgCzfGqhznN1f/ye1OGLzpShHs/21NyN8NT9K4VlKoReuOrNOI3cWnlqpOWgNW1+/av25
	n3F1O1w9h9gIeTcEQtG1om1EYV9ChnIRNX+NdtkwxZpnM+wFjnWdbE7OUTc+4/MWJlc0Udm+V4z
	SAJjVfaLBHFOAfRWrsVLlOcd+7qo0UtRUYmQuJZ3GOBCF5JILznGvlokYndAMarnJ+dijlIV99c
	83oL779Rb9wBUpL8lpp5lRFDrUdqPoE+c+rSV8MaSGvLzfd3An9SEwqfsAPsXcf1ll8EqGO1cIw
	YM6I7jXS/wDQZJV85Bb1uc8ZLwVKXXsD/gCkrx1Afc1jhLAIWXvU4/AYcRbpY3Y/fSGYZ9ryj19
	Wz20+JE/ELIC5rbYVDDQOWqjX+sRXooOYwJazwQI9PrS/8IWdwHLkEtvl6+uz5wexmaom6zOif9
	BJf8JXmfgp37ri2C/Vz7OMy39gkkt8VqWukQyQDwW8+kpVyVo5ocrH1+f9EDzshqTBaYCC+fLZU
	Lp2sr4OApNAndqNUTBVqHY8m37kkNSyzsok9j4viwb9lC2qXOWoGt9+20WmhTxur+HEW6BD//zF
	tPDlxpEaE9WNTvMzG8Hh+fwnhw9kv5EXpkgab5jH3ryrCY2YMwQ==
X-Received: by 2002:a05:620a:2949:b0:949:673f:72ca with SMTP id af79cd13be357-949ba9b4a76mr5751375085a.42.1796013222557;
        Sun, 29 Nov 2026 20:33:42 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2418344885a.38.2026.11.29.20.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:33:42 -0800 (PST)
Message-ID: <6b0cfca6.f66c346f.3e0bd.64ff@mx.google.com>
Date: Sun, 29 Nov 2026 20:33:42 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Hiago De Franco <hfranco@baylibre.com>
Cc: meta-virtualization@lists.yoctoproject.org,
 Ronaldo Nunez <rnunez@baylibre.com>
Subject: Re: [meta-virtualization][PATCH] xen: add initial riscv64 support
In-Reply-To: <20261126131035.73287-1-hfranco@baylibre.com>
References: <20261126131035.73287-1-hfranco@baylibre.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 04:33:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10210

> Add riscv64 to the Xen architecture mapping and allow the Xen hypervisor
> recipe to build for it.

The changes themselves look fine, but I'm not going to merge this
until there's a description of how to build and boot it.

> The Xen tools do not support riscv64 yet, so skip the xen-tools deploy
> dependencies on that architecture.

Without the tools, xen-image-minimal isn't an option, so I have no
idea what was built or how Xen was loaded on qemu (u-boot, -kernel, a
device tree for dom0less, etc). I can't support something that I can't
build and boot myself.

recipes-extended/images/README-xen.md has a "Build and boot" section
for qemuarm64 and qemux86-64: the local.conf settings, the bitbake
targets, the runqemu command and what you should see once it's up.
Can you add a qemuriscv64 section to it, as a second patch in a v2 ?
Ronaldo's test on this thread would be a good starting point, as long as the
steps let someone else get to "(XEN) All set up" on their own.

Bruce
