Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31108.1796041544423422919
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 04:25:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=nojAtsPv;
 spf=pass (domain: baylibre.com, ip: 209.85.222.41, mailfrom: hfranco@baylibre.com)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9851592ada1so2720119241.0
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 04:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796041543; x=1796646343; darn=lists.yoctoproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9bL+Plz3GiZk9Kc4oS7Uym6/QO6beWrgYX702omob0=;
        b=nojAtsPvCIkXc4IJsDH5pikQbU8ksv19p7wN7VVwyuHKMUY9+UAlTuAMu9Eph/6FTf
         PL1NPBSHe9zemRBwiFSJajv6BomUEi+fBBhQQdwBPq/htc2HpYawgR0tyaDXzs7IC366
         8rAh0090p39DxUrUgojR6gaYwwsUef5teZNan2sznZYX1rVA+nLw+BfVvJgHkxJEumO5
         tn8qf0ADXR3va9PJ5P2ReukjLleLoINcRxrcwX/gtD5cgWE5VQdwaPA9Wtepq9U5dK9q
         +69dSh5zbiXkJDOKowdohdP20E8q/IIzGfzaDXjW1qcmYUucOyZqBMFdRg6LFpflAZKC
         j3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041543; x=1796646343;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9bL+Plz3GiZk9Kc4oS7Uym6/QO6beWrgYX702omob0=;
        b=UWOzGjZCcqM4f8nsQmu8Im0M5Hr5V+L8AY1XqMQIpr/vaYvhG6EC5iSbX4FytFfccJ
         HENVgFKGSOIfmDpi2Q6dBrx0UNPCYtpO1LwhmT3KvTugMkC+5Q+lYL9nnqDSns3/SSFN
         DdPccySjX4ZLRffqa1rR7iMPoiFXe5/IeymI9VMNS4xH1TB5e9vcnMxk0pyYxWHe5vY/
         brxX9VriYLL6PO8WGf0suxfSIjLVrR66d3f7vgB3UctlV0yBMatqyHP77zbmosXhBGEo
         M/teK877hhgoJHZLxG3eMpkozA8q1wgLl8B/jNTxD1W9crV/cQUQmEDSyq8kJH2P3/OG
         9z9w==
X-Gm-Message-State: APuU4Z+gjR/BjKntoBIBrXGvdLrrl9GysksLwZrWal9q/KqE8kosOH5O
	WfhM3MzOTMzQLuBMtAH5fvzCP96X/nxQH+OW510hCxYrRTKlG2xfkYP8OuSn8S820Js=
X-Gm-Gg: AZFdTZeGyAIkvi6Kd39od775Gm/WxfWFTHvkgFw/t1S8+NU7FviJyp/cELp0AXCziYS
	6YMM3thPlbjf4CqZeam2W3QWHj6aIfgkG6FVZMM2ZqxFvk+dObeFDbwVmk9CVNUDmKNaqNIQBk2
	gJfKL3tUdzngN4HUpCUiKU4jsq0fEB9cYRrVLUaehyTcVC/vw4Ol2etel+ov77NKGTQBvOMndm/
	rMYYcjMyaDYQNj6UzMvVO68jcmGk9xNhXzaUE6Q8VGBP9iSV1j+04xXS/QzanNn1Yhs0pV7bM8M
	ez3AHPGTZ8YAvt1/hj9H8unqUvxGluI9EVQIC59E4hQ6FOz+V6DA3bSP1rEMpvJ5f/BQs0LaFJW
	WMuna69f/YAND5JJSwHp3v8948Qdm6TuNJl0nEu0hAJFgl3KGpXr9GbDaJ+4GaWunxGFKnm7dEJ
	Nc2jPyXmzsIY7MmydPmeYAOSj2Mjh4EnXt8z0D277qFnH80qdbfDlY6y7ToEZTalPkN1OdWvaxw
	OE4yOHzpEUoaXVdmFDo2YUxLYljNtbN/OSW71juWDi/Le1bMksvRikWjAcfCX3DOuNlwHe/siXq
	sCgHB0UZUdPGaWtsYXpufGObe6S1h9BOTarO4WnslVM2A5wV04zFfxHpv5s9owkwjZKx/dsnt0/
	qY7R7qv3d
X-Received: by 2002:a05:6122:488e:b0:5ea:c120:4514 with SMTP id 71dfb90a1353d-5ee8af3457cmr20595492e0c.15.1796041543161;
        Mon, 30 Nov 2026 04:25:43 -0800 (PST)
Return-Path: <hfranco@baylibre.com>
Received: from localhost ([2804:14c:4c5:8bf0:ed2f:8706:26c4:46d9])
        by smtp.gmail.com with UTF8SMTPSA id 71dfb90a1353d-5ee8b653081sm32590474e0c.16.2026.11.30.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:25:42 -0800 (PST)
Date: Mon, 30 Nov 2026 09:25:39 -0300
From: Hiago De Franco <hfranco@baylibre.com>
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: meta-virtualization@lists.yoctoproject.org, 
	Ronaldo Nunez <rnunez@baylibre.com>
Subject: Re: [meta-virtualization][PATCH] xen: add initial riscv64 support
Message-ID: <g6w2ynycptxzz2r7n4vqrorv5fcikqozfw5hristfyrlvdlgvb@bpfszf4uflvk>
References: <20261126131035.73287-1-hfranco@baylibre.com>
 <6b0cfca6.f66c346f.3e0bd.64ff@mx.google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b0cfca6.f66c346f.3e0bd.64ff@mx.google.com>
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 12:25:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10214

Hi Bruce,

On Sun, Nov 29, 2026 at 08:33:42PM -0800, Bruce Ashfield wrote:
> > Add riscv64 to the Xen architecture mapping and allow the Xen hypervisor
> > recipe to build for it.
> 
> The changes themselves look fine, but I'm not going to merge this
> until there's a description of how to build and boot it.
> 
> > The Xen tools do not support riscv64 yet, so skip the xen-tools deploy
> > dependencies on that architecture.
> 
> Without the tools, xen-image-minimal isn't an option, so I have no
> idea what was built or how Xen was loaded on qemu (u-boot, -kernel, a
> device tree for dom0less, etc). I can't support something that I can't
> build and boot myself.
> 
> recipes-extended/images/README-xen.md has a "Build and boot" section
> for qemuarm64 and qemux86-64: the local.conf settings, the bitbake
> targets, the runqemu command and what you should see once it's up.
> Can you add a qemuriscv64 section to it, as a second patch in a v2 ?
> Ronaldo's test on this thread would be a good starting point, as long as the
> steps let someone else get to "(XEN) All set up" on their own.

Sure, I will improve the patch for v2. To fully test we had to use
downstream patches, but with upstream we can at least see the "Setup
done" message from Xen before it halts. So this patch is a minimal
starting point to fully boot Xen once all the RISC-V patches are merged
upstream.

Thanks for the review.

> 
> Bruce

-- 
Hiago
