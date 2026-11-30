Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24644.1796006513260996799
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 18:41:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VT5UTYUz;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-91e7af9a67fso60531036d6.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 18:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006512; x=1796611312; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bzPI0sf77kk5HVgvXx4T+SpTa5FRQvoz1lo+5s1JyxY=;
        b=VT5UTYUz57G5BEtNr/Ql28MwYx9ddsBESnbZpA71XJG2l3zbPOIYWNWC6SHUe9asNT
         3tcGapHcjkGb4wxaffTtyagSiXaukcUuWpwF26Rbaubjwl7SaMHr5RgiiXRw4Nmz+iff
         5Pa95twHQH8IyFQLM9fiypAIu8/VvhY1pnV4AEAEz6eLX/KYWtjyKooRk7p6SUVEbbi1
         fel4KSBnRBoNmlhJsuMB3Lt6j4gLX3A1TJahT7YF9aIRUue2c30lQFzxZP0hbuD8TswF
         y4c/mrZ8uvCEPy0ieJva2KCvAe5tqyB0H8DjeBYBFzC9C+AEslGFSgApzbx2Srz6E2/S
         eU1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006512; x=1796611312;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzPI0sf77kk5HVgvXx4T+SpTa5FRQvoz1lo+5s1JyxY=;
        b=pM+7rS4wBLPj97orl8l5tMFfmONkN8tnczzOBUJ3zRzmWcZ+ipe2yd4cUpJCW+vif1
         RvOmW5wpovBW3UI2UuMJe1dqtYhzg0XOYW/XUlB7v8JYgA8XzmgXB1vWuj65rY+Ypmg7
         FhJN3sB+q/uvfpdneQML0mmQNlXWC2J+hc7US6G9RatBZupUhWmj8+plubTAtfjzTmQp
         V0At0t/8YO48d+YarJZIFDck3VTx+rMxedJxC9AngQDGH4PP+/68/bI2r4hF66K22TI1
         6HMUR7snQShVNFy8lknGuAgUQoD65oveZ1SukYAX259OAo4En8+9lro1OP8vXs/CX+bZ
         iD7Q==
X-Gm-Message-State: APuU4Z+evUoMkEsS8/R6j6vsYna7TngR0AIV8EERG7ZtRav4RRL6SA9j
	P/amK22H/pgnnLFT/ZtSp4K46+nHppvbjB+YviVJvycHYMd6MElOaGYyQpu8kueiOQ4=
X-Gm-Gg: AZFdTZfRfCazASGt3R2wNZeHakrUhJ+p9SC29l7REO53uQAoxkI6CXwDPk/LqMU1daE
	7MhupHRbzre4LeP4HbL7IfR2Z/u/edA2elgCT6toJfip5QuyGRw1lhG0zsCjL6sl7fzMZ67SDG4
	zT99fLTTjugWWeHGt+sfR+LJj89WI4IEgclCUqIXuJc7cLRdZ9GXw8rvZwNv4HYml0lo496ZrCC
	iVbp9I5yASs5nLXPpxPuaSWYTGnf02Th4tlb72Ydi95LmAHBz7q1NxMeITjn05Ekv32+khaWzUy
	GE5RfMcyp8i83J/3tY+TxTm2XRFiPfLl3/DfenMXNeHnRvnxgBe3CkHPFQqdL7EKvNDVZvq6ZLc
	0E0F5U7Jsg7006kpRYO9Wu+uWty8265AHrIgs6ywSM1HSGWPW7lHfztHQnkDJP9SO8VGZCOWn9m
	re65QDl0wBxUsbYe/O5gQx2zCnB4Mm7/9XiJhVfRsmnb637hFiufbUu/tLnWTvNRlGi1rLntYpS
	s9jt3tYTZPXxIeErKwPbUQtM2NliqyOBXGvprd2T40bGkkKO04HXVc1tP2Od55KfW1Hm3bWv0aF
	9Jbjwh7sfvYeCLbv6hs+dGlom1sWCdEEbLVvgcd955eC4CnhUuntxFvMtCW5RnAGZ4MtO1M5aZK
	1mYP0glK5EUSt8numD7dQz0YVT3CiVRLtZUe+f3zJB/6ZQpJ/nA==
X-Received: by 2002:a05:6214:5294:b0:921:3766:8307 with SMTP id 6a1803df08f44-92137668410mr591269416d6.10.1796006512091;
        Sun, 29 Nov 2026 18:41:52 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm281726786d6.40.2026.11.29.18.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:41:51 -0800 (PST)
Message-ID: <6b0ce26f.a7712a16.339cee.6fc4@mx.google.com>
Date: Sun, 29 Nov 2026 18:41:51 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Deepak Rathore <deeratho@cisco.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH 2/3] docker-moby: fix
 CVE-2026-115538
In-Reply-To: <20261125090033.2807645-2-deeratho@cisco.com>
References: <20261125090033.2807645-1-deeratho@cisco.com>
 <20261125090033.2807645-2-deeratho@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 02:41:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10198

merged

Bruce

> From: Deepak Rathore <deeratho@cisco.com>
>
> Backport the upstream overlay firewall restoration fix for
> CVE-2026-115538. The fix reinstalls iptables rules for encrypted overlay
> networks after firewalld flushes them. The source uses an earlier overlay
> driver layout, so this backport uses its existing iptables helpers. The
> upstream fix and public advisory are referenced in [1] and [2].
>
> [1] https://github.com/moby/moby/commit/f006a6abcf0558072802d0e0d5f8121fc4d=
96a10
> [2] https://github.com/moby/moby/security/advisories/GHSA-6jhp-7446-hf7f
>
> Signed-off-by: Deepak Rathore <deeratho@cisco.com>
> ---
>  recipes-containers/docker/docker-moby_git.bb  |   1 +
>  .../docker/files/CVE-2026-115538.patch        | 236 ++++++++++++++++++
>  2 files changed, 237 insertions(+)
>  create mode 100644 recipes-containers/docker/files/CVE-2026-115538.patch
>
