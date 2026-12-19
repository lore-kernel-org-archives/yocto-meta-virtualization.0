Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8254.1797643855343180516
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 17:30:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oXMPQp70;
 spf=pass (domain: gmail.com, ip: 209.85.160.175, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e6cf94434so25716471cf.3
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 17:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797643854; x=1798248654; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVpT+sW80iJZLjMGyiOdeOyg4QDYA8qF1Kd65releHE=;
        b=oXMPQp70EvSRgHNkxwzjnTwmcHJsDoWcOi05HCXlds2K/VEP1GqO7SHLpzMfOebJ4F
         yqurIInDO+oA1sX84vwv7EYF8+iZaNSFsa5SzR7cCKD4EbHrCruU1P9PJe7DtKk2XbAe
         Ee8+wEkDB9bahNOeemwMLkt09ffFubVSOC0HJ56ExTE2honQMZ2+6pKIHPvjJ5veswpk
         6d+SSnl7yCo7j5gXPbrwVITqj6Yu8m8T3V2MeDcfMeDzCs6xLrfR/QbAJZOVOkTVPpwo
         +2G/UOZyO1tATJDY3ekAN6sgp6w1ou/G48qRNFUkqeDTMeQ6ZOaJszT3wQSv7OG763TF
         XxDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797643854; x=1798248654;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVpT+sW80iJZLjMGyiOdeOyg4QDYA8qF1Kd65releHE=;
        b=PTVXDlxroaKhfewWkEt7AeHM9plARf74LAT/D/IB/23pZ5okIHhKmmvmxgKWYR18zi
         koPZlHFED3rwDXQhhiZ4FlbZbJMEMhOSqa3AMxhdtemJEz9TpXsc/zOB1//aoZn+00Ou
         zEhDGTjVXdJkOf9VmleOhin0jnKGkxwI2rVBgZF3U7wpCKd5CoesijwOHPyqu6GsC7q0
         lBhPwPmImYtKMlVaxN22CD+R42IGNnM9bfpt9o1iCnDecQ/VaZLwzrbxWqdbb6G2VWSx
         l2thVFsygtS+Q99GTT9UHmAGJF2rbS8BOcs71UhKThc4WHKZOm2vfNhiXzsVjLrdE6Y+
         rziA==
X-Gm-Message-State: AB4q+uEyf+69HUOFkyAnJ98wgrAEs1aNLdrZw3u9eojHO4Z43nafvmpQ
	zraOU9YDNdIpNX+AG5qFX6BRuyEtQhZMz6t2LqXOvlNzNFklT/S1PvS9
X-Gm-Gg: AZFdTZf+rc7eqGoqVHLFXQ+O5pwb9Lb/gqSOx3Qi89e+9cIWLGb5lc/jpge0choENu3
	mOgUZ/mt3MNrrzevkjF7hvNvl0CvocRhBILRQfkUFiJQQ8MhLB61glhpxbnmMbUPxXmXY9VcSaV
	ZNLGLmQXtFe6YAF5CWt6BU0vQSUoxttOrIKCoeXP8LC8Qliu302KD5ye7oCSKUCaeY3/40YkpqW
	pgUdVYHPIO29WYqnHyI0JFrezkeDqgZkG/EV7Vjn0RKj3G0jGUM20i+NWrsKlhQYANXcLhh/UHV
	zAuj973meom6hi+xoHDuS/l8mNflqTPiKCewYIfDcvX8rwVn8K4YTNv/mADQaNpu0xQ2HJSdlm6
	XmqgkfrgTZ+CIyOfAGIQ0qrc+9sjfGOJhfOcXtVvXTnn48FIVVGwn9GXxLVp6MJaDKAmRAV+8xo
	uMKJ9IOWJghXujvcE2DD4e7RU6708pjG3wEGzVwoaPAmdLzOalYwdpwYXjkAmaqdTpMgPfgi9tn
	m7pdvLBnqUjIJLY/6LstsqrBJc/H5iAvsz+WC9hJx/2+AwE5FAYDpXTVKR9SsWA7dxgHhYE4NSa
	hp/TD1WIDYF9yUB9h6/4c/V1Y5gtWwoNdkJCFApO0vtc0tZoOij53GfyzK9f++uUXlHDAhgALGa
	1ksXYPzG0mQiUgchc+pMi4mHPQY/S+PhHPak5bob5J1jb4A9ThDjseRz+pF4fC56nv5INNX4=
X-Received: by 2002:a05:622a:44a:b0:535:84e7:5a76 with SMTP id d75a77b69052e-5606c4952a9mr424281cf.59.1797643854235;
        Fri, 18 Dec 2026 17:30:54 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a685105sm2900691cf.26.2026.12.18.17.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:30:53 -0800 (PST)
Message-ID: <6b25de4d.1f6d1e42.2dafe7.f58b@mx.google.com>
Date: Fri, 18 Dec 2026 17:30:53 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: deepakdas.linux@gmail.com
Cc: meta-virtualization@lists.yoctoproject.org, christopher.w.clark@gmail.com
Subject: Re: [meta-virtualization][PATCH 0/3] Xen Dom0 support for Rockchip RK3399
In-Reply-To: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
References: <20261217024824.3737283-1-deepakdas.linux@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 01:30:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10247

On Thu, 17 Dec 2026 02:48:21 +0000, Deepak Das wrote:
> This series makes xen-image-minimal a bootable Xen Dom0 image on RK3399
> boards when meta-rockchip is in the layer stack.

The series has been merged.

> Patch 1 backports Xen commit 641e838d1e ("xen/arm: Preserve host GIC
> #interrupt-cells for Dom0") to the xen 4.21 and 4.22 recipes. RK3399's
> GIC uses four interrupt cells, and without the fix Dom0 misroutes every
> device interrupt. The fix is in Xen staging but not in stable-4.21 or
> stable-4.22, so the patch can be dropped once the recipes move to a Xen
> release that contains the fix.

Agreed. Nothing on the stable branches has it yet, so the patch is the
right way for now. When 4.21 or 4.22 picks it up, I'll bump the recipe
and drop the patch.

I added one small change on top: "xen-rockchip-u-boot-scr: use a boolean
for INHIBIT_DEFAULT_DEPS", writing it as INHIBIT_DEFAULT_DEPS = True
like the rest of the layer now does.

Bruce
