Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7371.1797639905204686833
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:25:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=P1agwAqC;
 spf=pass (domain: gmail.com, ip: 209.85.222.172, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-945e6d9ceeaso238392985a.0
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639904; x=1798244704; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DZ8XaXx19MfGMEF2pV3uwHW9262hhH6bLTzW5qYYgzI=;
        b=P1agwAqCbQUmrRE8brfLea4mzcKueNZuiVSx8P5FD75OA0eg11KNfLTQ7Fxf/Cf8Ea
         jYwIYTCUGsxxxGAJTbufmwntQr/vxFtuLJvqb42LqJTgC2f8PcHR6n6Vam6TMRLZU6XJ
         iDTN7TB7TINbvf6Pu9svYj8QONmMr1vLNFXjiDpPU9dwwWeWH1VKpJi8MuxSMjmiM8am
         b1XjYZiyuc4K2bC4JN4j0447A+CSDROnt2QPVgv15pEfsnJ28IkgsmmEqeugBlGl4voq
         zuZb+++btZ/jEw0Krqir44LSQpnVEg07zz8BkEXIidQdZjQuvGWZzjKasIhBEsVi0+rt
         vrvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639904; x=1798244704;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DZ8XaXx19MfGMEF2pV3uwHW9262hhH6bLTzW5qYYgzI=;
        b=eSwAJhs5525PIeb3+DYJQLgBxKkoRHM3AxfS0hK31n5VfEL/E/uniLiiLPrGJyVc35
         OWxqemJiiA4QSCvffjN7fJU9mA8Ah/JdH6uKHDGOD037dZrt1ebulE7Bbpv29kZiSGTj
         dSVXf6iUojNEcVFbn/09Yt3lZglthznc92HqMs9ikPkBRo55ftEFjpmZf5JGohYm4k2o
         V5bK0nh3ILlJifsEx3L0n0J+d9DsL8BFemksYnNm05vY7TGtKVLTrVyJFsgE+twEw8dx
         f3cdxPL40gUM64oj0vkmMoEwc/d61YoKyeH+4DQyRLaQf3uftlz319VZvYMyFa2aLdpW
         DCOw==
X-Gm-Message-State: AB4q+uGHr9uX8W68XGQ6z72nR7fRQoyk40buVncclX4r9x9wjwRg/rpy
	hUW1uJoG6xVc96zlodjDllbuDUO9RRyRYQMGbbZDwt7zbJEbMABvM/Dkjh6G/qZn
X-Gm-Gg: AZFdTZfQw7nhCVj03xwuiZOiNd8FjTeJ9dPNJkSp7BSn4Y8Da4dcnRT//6jrJn19rUD
	bkcvY3nLNibwmjr6TthF5aIfmGG1lc08nlviZwC1aHkKRmpibLCh2hOUjBjyNp9HLQ9m8zcJa+t
	fZhsF4VhFBwDxmpll7FNEAlP4iE488F8OgODQ4XB6deicLTwGsBAwZFacT74I04CsIcOchkIPbP
	j5NP40/ijA3UZahgPspdDyuji4zj1XH8fZOfWZHnbF1wvIR5uKx4HGeveegbgF/FTCfEydhPYL7
	jB9SKmiT6I0VsJm8CoahknM7bmzRBnLeFn6mINH6deyzOg0NxNb2VFMyG026T8NXLe5M/BqqRCY
	2zXxdC0DY62CepfhWTOiVcxzg0Kj+zp9o4yKLdNCjIAlcYU/0L6hc4P00wb2KFMOgdLyEG1GGsI
	HSdcJNJxbL9N3IAjpK4RrT0Etj3nBL38He5SYDdRF8bcoEmhXjcrVqE+cJKgATwo9E6V97qosRb
	mvEUKSaEr7ULUxUITFc39e+2EPsPIAtr96cAAXgHnhoImZ4js76uhwdjZM+mIflWXLa7q5ECkPk
	pE6ydiU3D7S7FhQLNmcjBoHTc1dhu6MK6nbnXKIdJyZjgKIpn+WNJsIXBBCuMG9ANysawSRWSoh
	XAnbn2cKjch4NUxuQRcevf9kKFg+idjMZcwuIXauiwoI7QrfCrzsVgKG1HSWE3J6YeCnqcIk=
X-Received: by 2002:a05:620a:2941:b0:94c:6567:1f90 with SMTP id af79cd13be357-951da0ba335mr50598985a.8.1797639903948;
        Fri, 18 Dec 2026 16:25:03 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm14248985a.5.2026.12.18.16.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:25:03 -0800 (PST)
Message-ID: <6b25cedf.f0b011bb.a8d37.ee76@mx.google.com>
Date: Fri, 18 Dec 2026 16:25:03 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: richard.purdie@linuxfoundation.org
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization] [PATCH 1/4] recipes/classes: Use booleans
 for task and variable flags
In-Reply-To: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:25:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10241

merged

I did some more conversions after this, in "recipes/classes: use
booleans for strictly checked variables" on top of the series:
EXCLUDE_FROM_WORLD, INHIBIT_DEFAULT_DEPS, SSTATE_SKIP_CREATION,
INHIBIT_PACKAGE_DEBUG_SPLIT and CLEANBROKEN across 22 files, so the
layer parses with the strict checks in my builds. meta-cloud-services
has the same CLEANBROKEN change on master.

Bruce

On Mon, 14 Dec 2026 23:12:51 +0000, Richard Purdie wrote:
> Bitbake now uses boolean values for task flags. Update those flags
> to use boolean values.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org
