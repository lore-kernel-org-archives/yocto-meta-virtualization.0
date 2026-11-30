Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25164.1796009047563603688
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:24:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oyyNLqXk;
 spf=pass (domain: gmail.com, ip: 209.85.222.180, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2049ea7aso699433185a.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009046; x=1796613846; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MLkZ/QfN7WPCNWmKVCqlMsQFpvU2K6r1oO3KzhJomnc=;
        b=oyyNLqXkVDXEQYtasONMBSHeeFTbHOsC5Jt88c+ADPqq10oM0PjXtrgzyT5GwT6ExH
         qXG8OZ+6P3Wf/QFzbeQLYo97UIF6Ch3Y+TpVvQWb6rvQVLnTJJ7tvsew6EpGEkRdNoCW
         J3e9QYbCUMJxGoORVNdrVIoJJcbx5VH573GhntPz5KKLa5ewLtB+MUVgbF1lpn06bDHR
         Xz/IgQv+O6Y59w0f3xAyzb7jyeXrywwkeMab7IzSrlK8uGIkaMghh67LWJJ/S1F+CXt5
         hyCzACXXenLFSbV9frtyZfAdg+ZeXyfdjSR9lSlEfAXaajDSlXAJ3zhGcX/FxSjGcdyG
         rnig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009046; x=1796613846;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MLkZ/QfN7WPCNWmKVCqlMsQFpvU2K6r1oO3KzhJomnc=;
        b=DOExKw0wr893MvONUCrhwb0zUigjn739GOv7H9M6Mp3a54LdvpEx5Xaos8XwsCPz6g
         CtwiNqdmRNBSmOY0dhO2+ApcMrroQmx1pxwjBx1yKKHgIi3baGIpQTVM8Mh/hzPNJ0vA
         IzX7FBO9C9efTTDyPrm05DEuvxDb1mHZ/57sMFUNrvLgY3wpBq4ucpBU4W5y9nH2A81h
         ThoExvg2bjbkBycDP3Qrjl6zsz/pNISgxLJQ3XQ24nc/4c8n9CjwCojbylA6Bfs6x1LO
         0KASzHIMMvOXC37D36jA6co/I95LUdCGW5vucsCXcLArWCj1AlwCKHW5WQo4uPKetZBN
         WPQQ==
X-Gm-Message-State: APuU4Z/oAZUj+jvmibrvQluzLlOR9kfrD5cxOwiKUBPq8++KNiPar5lZ
	c79HNyi8EozJjvAEQJ+hLGGvRjPeZV24/aIW9xwkqnNH1PTCopxcPtsMxNoRpN1VAuM=
X-Gm-Gg: AZFdTZd3qWjzgf4L4W9W1lLZhPWo8waS4q3qbpleM75DwQgb45lHrfaSFnIk34jNOAq
	ezzUecbo7zaXDMZhKwcOhbvU9GBL+SXh3bhJlX/8cvEvcAGMY6IKWkFJazm365+IVYa8852vLk6
	l3C/QwpkkS4r/iFmRCYl7vnrfG/xZ9i8rysCPdMvRCoFl8Y73bOzUvAMY0MuyHbzvUMVq5Gzfm8
	QJHYDN4eg0/QX0SnVqNbMwx69zqAhioKu9NHpLfIkhV+m+pXh0iq0r2jOBvE6W/aXX6ijKdOALS
	vEcxuMkT/0HHbsrzFpy6dV5iR/NxuZocGA5ONaNyLYLAOay+xKFusIZ7Drr1JcTG90NRCBT3+/E
	2Ido7tq5OBiIpkBJf175AJ2q4fQiG0hrJ+wsCDdQLxXKu1FiS+mqWfX1Rh4hCRzZOohDC5jG4Tk
	9KsxZARBcGylBEE1P8dxNnX0yNO9IkSVz7HRPrNKXIkB/X+AIXrxUKmHJnKXWjQLxRq7X+ngSr6
	ra5bSydoaG9BqPmgbKU2wmwOfb1qCbOVlfRtBtCEHC1ubWopkFW01TKkdFtdqLiHxPFQ68btFPM
	4IlsqRwo5FU5dGWn1kz/z/UR4het6D8Zi67eaVB4AUOXMgbnsgbi1lfsrE6jvLQxM2lhC2G95gr
	uDGDK+zCOQ/74k+ysrMun0jHhLygFeK9FHC5Vdn2Fg3dWOjj+qQ==
X-Received: by 2002:a05:620a:6c1a:b0:93f:57a3:ed4e with SMTP id af79cd13be357-949ba9fd6e0mr5059609685a.40.1796009046357;
        Sun, 29 Nov 2026 19:24:06 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0354a9sm2454593485a.5.2026.11.29.19.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:05 -0800 (PST)
Message-ID: <6b0cec55.a37de931.15b612.3692@mx.google.com>
Date: Sun, 29 Nov 2026 19:24:05 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH v2 2/2] xen-rpi-u-boot-scr: replace
 UBOOT_ARCH
In-Reply-To: <20261125225836.83743-2-tim.orling@konsulko.com>
References: <20261125225836.83743-1-tim.orling@konsulko.com>
 <20261125225836.83743-2-tim.orling@konsulko.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:24:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10203

merged

Bruce

> Since oe-core:
> bdcd04bbc5 "kernel-arch: Drop UBOOT_ARCH", we should just use the
> oe.kernel.map_uboot_arch(d) call directly. This was the only
> reason for inheriting kernel-arch, so we can drop it.
>
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
> v2: resend so the author is tim.orling@konsulko.com (v1 arrived as ticotimo=
@gmail.com)
>
>  .../recipes-bsp/xen-rpi-u-boot-scr/xen-rpi-u-boot-scr.bb      | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
