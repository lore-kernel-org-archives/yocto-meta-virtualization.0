Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24964.1796007071402472514
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 18:51:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zYyM7qdZ;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55b8cd4e2abso102948491cf.1
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 18:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007070; x=1796611870; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EwJeYIIToyzCVH831Xe+qONKEPw2VUE7o2wLrmS2KLM=;
        b=zYyM7qdZSQgZRiF27yjl3HKFr/jj+0PV63/u00iv5xWx3zGfFW5Q3wdbnSVnhTuqo9
         04rprLKZuxJ1hqAg8oKD82L5Q9Bp5Afp/3qFoh6+Qn671wJTS+AGMrbGdmF3DjQJhNeh
         qb2ntyxJw8ySc+g7rb+wXO9zTvn9MYmJkz9S72avYN1qK/OL+Sk8YDXWk7OuwEucQvHA
         8Zjz78Ge/3XA74/GZ3HOOY8PvN2dbN6WwXMYbl78ItLpH+us23tp0b4cxCHhaGBlwaov
         Q7BH6wEzHpAm4e7iw56UdTN6Ciz+Hl3iMgWXCDIOBrxGpKveFyQJbggqGGgBDlGvIVAl
         iq5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007070; x=1796611870;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwJeYIIToyzCVH831Xe+qONKEPw2VUE7o2wLrmS2KLM=;
        b=VU3rZbiXspGuT2hzDU1J2j4Bk+V6Z+f6S0rbRQu9giAWaGi02+304Ebma4WmYj7K6j
         /bQrkbV9xYQwKzRCHJLEQ/BfHLeHxKmu8Iw00PBqcn5jg9Vo0h6k2wENldReCJAikOiZ
         c9gBMPrNi+0fl8xbVqSdhqniaExiZmPuLXsx/HMlGZvpFemPAfUkV5dIzoPMqNIedyZe
         HR7cxP5p1PJlKIer6pQV20NrcLPG4uikyD4zcYl+YvXkB3HcWWQ404/NugjdLSKfyyio
         X+c/H+pSrBXmuq5emAyjYz/VOPxwy3iJggfEhV3v4LQZo45d6+FzmjOCdJ9Y/F1KABeP
         vYGA==
X-Gm-Message-State: APuU4Z/5mOds1S4cvX9i2/83HoCFw7FEW/mmel2Oywh4g67Adjaz2ZkV
	rcM8TDNHauliA2FUoXLu2U4jMw86uZRS1E1AxhM+XkiPwUEdz+JQ72x7
X-Gm-Gg: AZFdTZc4jwgv5aYnBZP8lLOwXGGhy0PllcmKc0T86YftpJcVCw02WCWlbaZ7zu3H5yn
	5kpdOElaXGyvYtkiBaXHGr7yt+hkIrsozil99M0XxG4o/sV7b2nXBHfFTICslYIbtpESpuXVUGM
	fqsN+gXVj/x88tiHx9PCRtfSUPkTil7nk7ubbrwSeJjsVev5Cif4Rj+iB//1IRUm4/BceH1qvS7
	afrv2dyPGGhgjgEKohP9EVfJCXFlCEICbnZ+Y3iX+FT/N6gNQ99Rhd7VFIIS0hR66nUuVda8+a3
	3j95Mcowryisq1aTWMrbv03Ret9xP7sm/+4W5TuDXUG61cqt7PxV24RD5SGwnaWd2TufiLHtJ4E
	t7Hgk2p9giGkK8n4z4CooRL4mAEcFNyq/7JwGGtubqYxUVmxQiqGiK5LxB8CyUGNrqfDfwYAENg
	3jO6Ec6aPWwlWcK+bAkv5ZnVL7gw37eWGpWxIY88IHSS4GMKq2qYFfMEVObSxXf8yQ05MnCDXM1
	QopGxoK8kZpaQBGFwmkLkXRK5JrPH2KIgCIG7znSFYcfsmYik1cKt1JBphyjfIHYtlGMiYxDT0e
	MCIXcoIy8ckEYusapYycuQ1IFJPvUzCyCNBXtOFtfyoA9lQgMOBJpyzAvyWNt7bsiS7P7gH8PcY
	AabGnPY41T8pC+MYPJyIQl+D6rNnnfocrE0ACBI6z1MYnj+15HQ==
X-Received: by 2002:a05:622a:2b49:b0:537:c478:70e6 with SMTP id d75a77b69052e-55d76ac210dmr604301491cf.36.1796007070170;
        Sun, 29 Nov 2026 18:51:10 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8absm265734651cf.27.2026.11.29.18.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:51:09 -0800 (PST)
Message-ID: <6b0ce49d.a9a8a742.8458b.8120@mx.google.com>
Date: Sun, 29 Nov 2026 18:51:09 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Patrick Vogelaar <patrick.vogelaar@belden.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][scarthgap][PATCH] podman: fix CVE-2026-94603
In-Reply-To: <20261119-fix-cve-2026-94603-v1-1-39caa8013648@belden.com>
References: <20261119-fix-cve-2026-94603-v1-1-39caa8013648@belden.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 02:51:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10200

merged to scarthgap, with two small fixups on my side.

> [2] https://github.com/podman-container-tools/podman/commit/24706290d5c974f=
078d8ca284026802515f28e92
>
> ---
> Signed-off-by: Patrick Vogelaar <patrick.vogelaar@belden.com>
> ---

Your Signed-off-by was below the --- line, so git am dropped it and the
commit had no sign-off. I put it back in the commit message.

> +Upstream-Status: Backport [https://github.com/podman-container-tools/podma=
n/commit/7728ba0a90094408ad9078e36c3622a651d49616]
> +CVE: CVE-2015-94603

That should be CVE-2026-94603, otherwise cve-check won't see it as
patched. I fixed that in CVE-2026-94603-01.patch.

Bruce
