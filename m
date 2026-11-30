Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25675.1796010485946366770
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:48:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DH1YTtFl;
 spf=pass (domain: gmail.com, ip: 209.85.219.41, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91c847584b8so106668256d6.0
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010485; x=1796615285; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7uCwIYWoR4WM7VZa+/lA0cqgCkZbmKhnUlcuI4wOfY=;
        b=DH1YTtFlAeZCyAFS5e/fPZpxV98aaaccaokG48BCibuF/glgxKOS6118L2xRaz0StK
         f6EBmRopJKsVkoU34jxbPHfL0gQBLKAA5SJCvstvScZ55jUelv187zz+yufR+kGriICd
         bquc/8Z8bxXMzUV5d/rF8saSxdTcYtWOWCVUgTe3AeWG8U1IXIBDk43BV3A1UsFw0ZVZ
         zFS6KLHMDsGqQm9K6ePEBx/chVNJG0+7KNCYbPywELWUBENSFtMh28WzhePZC7aO7MFK
         JKJMaV+n6GX63HRWlCv7J6K4bZm9O1sXdjixemmdTpfyhHkemM2xvR8GwfIoAlzRuJe4
         b6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010485; x=1796615285;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7uCwIYWoR4WM7VZa+/lA0cqgCkZbmKhnUlcuI4wOfY=;
        b=xxh62i7u0qYYAn4rR3fcYTMuV+MLeTt+/7Uu/JP3CsYOdx2wCxVi1Ki6GLSDVpgOuY
         xx5fJn/bGKwlPrKb/3qkIOmwNBbDtPDErWO18t3GUD2malZyn9XJYJmk2BHY1g7r2IW9
         VFAs6nAykfeu2MzyxKNruYqkJS5q1sbdDskEHzrcGiabInpg/g4zRC2jOV6gRsRG5Mqs
         NYJOmA2VskLa/Pc4RmiX1WoP4lCpZI9bsUTyp+4qnasZT24CEiWD/SVgJ9ZqGMZHHWPh
         pfX4kXJRHyG2ilBRsZeL/Zmwv+y1j0GvmybPJNxFGWxZPbc+eB7OnZF+S/RadV9XTQgJ
         LmQg==
X-Gm-Message-State: APuU4Z+4k00jg1ZdjCwJjh/3/NaSDjlZCz+1fGXdbmqGL9XsneMzMoTh
	GNu8Ol/QESCo2T3X++HziS3UpVxQKSV2hXKJiV6f0tJ07sMC6MuDudYc1wsv1lraUnw=
X-Gm-Gg: AZFdTZcEVN8porEwccESyvZgioIBrzFwVCdIX9HWMHtrHisuRt/mHkVHDn3ihOHZZXA
	vejyW9ilmWs5f3l5buL1l2lpl2cMlcF6wkIEA9hFDIz1oy6zduz9brxR/NxeZBBdcEN6DvOOyMe
	RbJdtUmRaTv2m0xSGSKjg73mqR+lnL+fv7ayZMWJgqxroGmswuwyFJKfR3Qsh8vG/aJGVwE2kO+
	xuMu8/MRBtYY244gcmeR9XmmhRtCkx5NeR/14awB4cg1aPP1n7yxDnRuLKj06xlieEWplyWupcQ
	lt+foE7FcUnGxbROatQLVpTOKGR7i36ykM0h1QhkEXLz1RLTeaXX4AdSH/sNfhHPVwx45EluU3f
	q2o0cSNLYrpe+0dS4OahCnxkhe9m0M/UiP3AWElDPtRPGwlDvDXSWRCXwoZTUzCSFg8CdBqL7Lh
	I5X/4LSGObxiT1FfCHmGq/Vop+b6cHmwQeOPB7QQIacLXnWEtonRSw9APleNPngawWnfgWR2s98
	RqRCrKhS7II8IF+hDeuPeJHCRFYbyq1G6x26489JGswZfXfIqUv/hGdnkWYWksJLtKrDBPO57j+
	Mn0DzkCS8P72kNedSq6SAu3Fk0TyL+Wg2HuCXQfldQjSFAtn5Ui+4JrwehynQK/KqJ8Zwa+uhH8
	3Iwt+wB+z1Re0WXUL1iY9VWdiqoyG2e/k5rS1zAj1iiLSMzeHLw==
X-Received: by 2002:a05:6214:27ed:b0:921:d0e:3980 with SMTP id 6a1803df08f44-9212e09d4c6mr581876096d6.13.1796010484730;
        Sun, 29 Nov 2026 19:48:04 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d0e35sm284197926d6.20.2026.11.29.19.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:04 -0800 (PST)
Message-ID: <6b0cf1f4.2c42b817.14e49e.7712@mx.google.com>
Date: Sun, 29 Nov 2026 19:48:04 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH v2 3/3] app-container-nginx: create
 /run/nginx and /var/log/nginx in rootfs
In-Reply-To: <20261126004756.89781-4-tim.orling@konsulko.com>
References: <20261126004756.89781-1-tim.orling@konsulko.com>
 <20261126004756.89781-4-tim.orling@konsulko.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:48:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10208

merged

Bruce

> nginx removes /run and ${localstatedir}/log from its package and creates
> them at boot via tmpfiles.d or populate-volatile, which never runs in a
> container. The nginx-dirs layer and NONROOT_OWNED_DIRS therefore find
> nothing to copy or chown:
>
>   OCI: Directory not found in IMAGE_ROOTFS: /run/nginx
>   OCI: Directory not found in IMAGE_ROOTFS: /var/log/nginx
>
> Create both directories in a ROOTFS_POSTPROCESS_COMMAND, appended after
> rootfs_fixup_var_volatile so the /var/log -> volatile/log target exists.
>
> To reproduce, build app-container-nginx with the previous patch applied
> and check log.do_image_oci for the warnings above.
>
> Tested with the containers-library autobuilder target (aarch64 and
> x86-64).
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  recipes-containers/images/app-container-nginx.bb | 6 ++++++
>  1 file changed, 6 insertions(+)
>
