Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.79755.1797267156459124190
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 08:52:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=Wm56+j3j;
 spf=pass (domain: baylibre.com, ip: 74.125.82.176, mailfrom: rnunez@baylibre.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so306122eec.0
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 08:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797267156; x=1797871956; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MNZ3Af7CdcRLMsPiMhMgHYWsXdTw6zTuHMhLo+MKtlQ=;
        b=Wm56+j3jxRdE2wuEzWBj9Mh0DVCuzZU9uO3hG2cxzlC+xf+P7kMPxdbuyHy+v/K9T2
         R94F+WihG9A/MmE3Ei4qwwsN2zOZeRfVHVGKaKexqbhmeOeOQ40Dz0Yso+gQ9+E6PhsI
         upKcthGmSVenbyiZQxWwAAYY+QK1A3i4rQWwe4n4NUduW4AH1/OBlvW0rwIyF6+y43Yo
         EGvzpbyorBmqDkqz+CEIy7nT1LIkaWTH4Z0Esux5TIBguCODFtq4GPqt8sl2kNkkKjeW
         c8/TZwM8VkEGq18iCZZSrQEgKMmbRnLBbmHan6pa3Fvk3sIqwMGWW3G6OWLnj/W1ymzY
         n+aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267156; x=1797871956;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNZ3Af7CdcRLMsPiMhMgHYWsXdTw6zTuHMhLo+MKtlQ=;
        b=fCgpoNHWJHdt+fX6HMJMCXN98K5gFjmjiwwE/36W2mbs0423P7wBw4Nq30NU1i99Bf
         CvEGFVHjFh0je1hWiOwr1v/l1oLRC5bXIqQ4kF3H6o09asIfmB2Vu8G7Oe/y2JnoyCyO
         6/OjwcK7ytfWbbI8HqjpbpIDnIRVSwqiIhTcBthMO725NEUzFRHlq33vBm1AzsrIxOzV
         jyX33wfYiKmvJo7HN2zQMwl2KIOhQgt9mxQV39ODV35PHMVSTAU1v1SCL1Ft41RFc1br
         EoradaeH2u4atqoIYrprDGRbMOVUttZ+kY7oTSnl0EA6xsLxklwpFpd/H8a2o43Gs3o3
         2tGw==
X-Gm-Message-State: APuU4Z+9LA0iePTrQ6rWPoXY1ZtR0v9wKAcIvh+OTPOCsyMMX3SFS9ww
	CSh5pAfkBuRkIc4kSZCHX+QZ0MVw7DCnAWKMqojs4WrpIu2fyT+5e6SHreZ/5CwwONc=
X-Gm-Gg: AZFdTZezaLsG2CiymkGZc7H2b9QzVDimGInxHh+6EytCGeJLAES3l9KxHU9sKxSsAUr
	w1y/GBVsZLWQW104RSkgqXvKQfEmMWOdfupcBwMYsP35a7rRgIeMqi1ywjW3sbE6DyUostM++gE
	+auP0ynSVMp/XpN8eZwgPtxwKtw0I7kt/JjIZrLBxuO6TS+0m3uzccTxdlHqP02DWMaPqXOMHfZ
	yoKJ9aXPmpT03JnABd9RTDw+x4fAr0B7f97p7tPc2wRMDsyDby3mOlKc32NsCTQ7w+4lUOthg91
	p5Tka0naFbW186gAiD+V59EH2rZ9bwdVYrWIy6h3BxLAkCuOEJwP7VYPtbjaSZyILV67O/PR6NC
	YVOMoCArsr+eO36iTk5wdpyqCyrENCeAPbDJpbcLuV0jjfm6FlgIGj1HNU26QFEVQfJkI3sx0gT
	MXxSrnfi08QipMMOfZBhwIEKPqqWZENx6lpMOkD8qa9JWH/i1PfLI/dMhLCob1iFN6C1TXN9Stt
	NAMRLQE32d2217adnmm7l8+bmTL66um0YSLB76wW6YN/qMup3BOiH5d8FFWql8Bv5pP21kdgu8l
	7QCWzVoL/LI7qELPYZsu
X-Received: by 2002:a05:701a:cc12:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b77f5c86eemr410526c88.3.1797267155610;
        Mon, 14 Dec 2026 08:52:35 -0800 (PST)
Return-Path: <rnunez@baylibre.com>
Received: from acer-e1 ([2804:7f0:7540:ff5c:5471:ddc9:4fc9:4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm13751134c88.4.2026.12.14.08.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:52:35 -0800 (PST)
Date: Mon, 14 Dec 2026 13:52:31 -0300
From: Ronaldo Nunez <rnunez@baylibre.com>
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH] xen: fix sstate namespace collision
Message-ID: <ayAez-hIo6ZL1Hxi@acer-e1>
References: <20261123-sstate-collision-fix-v1-1-ba36dfe1ccdc@baylibre.com>
 <6b0cfb1b.757e2132.247dc9.ba9c@mx.google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b0cfb1b.757e2132.247dc9.ba9c@mx.google.com>
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 14 Dec 2026 16:52:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10224

Hi Bruce,

On Sun, Nov 29, 2026 at 08:27:07PM -0800, Bruce Ashfield wrote:
> What was the actual error you hit ? Can you put it in the commit
> message, along with the two machines ? Without it, I'm guessing at
> which part of the build is colliding.

The error raises during do_deploy. The actual message is "Recipe
xen is trying to install files into shared area when those files already
exist". I'll include that info into v2 commit message.

> Making the hypervisor machine specific seems reasonable to me, it is
> in the same spot as a kernel or bootloader.
> 
> xen-tools is a different story. With this, every toolstack package
> (the libraries, xl, the python bits) is built and packaged once per
> machine, even when the tune is identical. So I'd like to know what
> actually differs in xen-tools between your two machines before taking
> that. If it's only the hypervisor whose output changes, then only it
> needs the change.

Indeed, I'll check xen-tool case deeper, but I suspect that keeping
only the fix for xen recipe may be enough.
 
> What does the qemuarm64-derived machine change ? If it's adding xen
> config fragments, or anything else that changes what gets built, that
> would explain which recipe needs to be machine specific.

It adds qemuarm64 to MACHINEOVERRIDES after inheriting qemuarm64.conf
(it's the same trick qemux86copy used by oe-selftest).

Ronaldo
