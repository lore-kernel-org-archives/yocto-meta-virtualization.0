Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26388.1796015082107074766
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 21:04:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VcsErBKC;
 spf=pass (domain: gmail.com, ip: 209.85.219.53, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9211bbce3abso77214276d6.3
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 21:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015081; x=1796619881; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qZ8Wzy+IG3OXyq0Kp20HSN2sCekcpUBsI9upUrY/CrY=;
        b=VcsErBKCez3ZaepcM2tqRZaU4YVce2sKbsR0IaYUNGqP81M1MWuupNFEkHq2Y0yust
         Qe+V/XNqIB/WOqWM1J2ZiZFn4/L19SrE6Z/Dl+NOkBtCbrsxCbkECJ+ncLMT8iSheovR
         g+KlVsKO3GcSTrTt5hcaYv9lwlqVNiwZY6vK0EhcxnDLi/w7JI62oiNep45cRKJWxzjI
         IRs/N6wwgTnQqcLTggLmvQbP+Il6dvFspcD6J2BLdMRglBZSk7BOKvc+ynimq3bh0OS4
         eaazG78kar7BcWPwoPjg15jv0UrAguoVaXhco3oB0QXf5PFwi6YXh2FTCiZYY0BEEWwA
         OHgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015081; x=1796619881;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qZ8Wzy+IG3OXyq0Kp20HSN2sCekcpUBsI9upUrY/CrY=;
        b=pgfP8NlalPQ8iF9z3hiquAsbTPqfPdsel7cV4uEbdBolc5GUoGI7iFU5ZvurC7ASDI
         kgzgxWLKxT5rjHzw9wDbI0QkRCMoZlLZxdKCdOiXInNdV343Mwf3i+rv/9TaVv0t17B+
         gTsKnkJevNnsJvCV/nsRAp9+Y2nMnpsGQhcQg8jlaLAw3Gs3ElP2pboJE5Dotg9xPuTQ
         NuoDF6PabfHHYcaf9OxWAJVlSDQhzGcQaZKNgl08WzeNHkB4T7NEZD1HFytURyrE2u9x
         qHGkWXPlxqZeOcSAnAoL+xE7d16pd+fWcpooDJZi0MkYliuWj5/eOKOXuqzuedHJqED7
         Fvzg==
X-Gm-Message-State: APuU4Z8O1xSCo29k/KFLKHWWhE7k1l+31fzOxeXeSlH0PqwuaWypK0Uw
	MhhPGZPNUUq+MeEQEAFSjv3u3Qg967tlWTig3b0Md2wiVpy1R2oQlni5
X-Gm-Gg: AZFdTZd7mm9CM/yIKyE2sCcFXdf2PYoz/IGUXmH/CHTEKIZnYQai0esqZZfnWhjej5O
	ZfDs3NrN6bjrZxz6fmmHcG8qPulc366uRgYbo+L4RErw8PWqBPPjTlNvJF7aN6AzFDNqRsa9xdp
	RGTs3fdaqDWa06RMXlZEhCP4mgqYB1tbtcbDAP89pn5kOYIRYrjXEWwt5vpDdRd1+ddLjJPws+T
	RCgr5ljU6b5cvHVRBJoJKz7nTq4rHZglMt91BIadyH/0vBPhcePXth+G97AmyF/nMbHrLg8wClB
	dGr7i8oM5bHXBCc+3hgsKK6O6C7vFpEJihTxtGjLjSiZ9mxWP+y7M45SWGSTAdy1YwzIbtO2JII
	QeeTecvZcemvZjYs9VjNGIpGvUhOnOwuB8dBuv1TLjJUZWhGpCy43lQvXBFokXXJscbAOM1+VHF
	NNa3VYqt3lpckqvfVcwia/qBRXToz9TET8jpkgn/WbxhE+KROBzCrsdwrOTgyq2ZJJqx7SVdLWd
	dFQYBQc/wmNOl7lpBYxoJzqEW3qY3fXUi/OHEWPLDtatjIMrZ1SPghFk7KuHAmTy8oiLr90zKdJ
	9caAuZSGOhFQjCkdE6bsazUK4Vd+Ihfvkrxb+9WzgcXfU0bCUPaEyyoc7oN3LlQO9PHiBHSiv/h
	YRQ3vlGn9f6t0T6a2qBKYa9ww7aDZefmJU1vQm9B/RalOWxZneXwZO2d79wU1CHP/wNzS8ho=
X-Received: by 2002:a05:6214:21a5:b0:921:6e9e:2fe6 with SMTP id 6a1803df08f44-9216e9e3073mr348209366d6.19.1796015080787;
        Sun, 29 Nov 2026 21:04:40 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a058aasm283005316d6.33.2026.11.29.21.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:04:40 -0800 (PST)
Message-ID: <6b0d03e8.f8e917fe.2417dc.d4b6@mx.google.com>
Date: Sun, 29 Nov 2026 21:04:40 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: John Madieu <john.madieu@gmail.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH 1/2] docker-moby: drop the
 check-config patch for MEMCG_SWAP
In-Reply-To: <20261129214819.2587429-2-john.madieu@gmail.com>
References: <20261129214819.2587429-1-john.madieu@gmail.com>
 <20261129214819.2587429-2-john.madieu@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 05:04:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10211

merged

Bruce

> check-config.sh of docker-v29 only checks MEMCG_SWAP on kernels older
> than 5.8, so the patch that skipped that check on 6.1+ kernels has
> nothing left to do.
>
> When the patch was refreshed for docker-v29.0.0-rc.1, its hunk moved
> onto the CGROUP_PIDS check, where it opens an if in one { } block and
> closes it with fi in the next. The installed check-config.sh stops
> with a syntax error after the optional features, before the network
> and storage driver checks.
>
> Drop the patch.
>
> Signed-off-by: John Madieu <john.madieu@gmail.com>
> ---
>  recipes-containers/docker/docker-moby_git.bb  |  1 -
>  ...g-make-CONFIG_MEMCG_SWAP-conditional.patch | 55 -------------------
>  2 files changed, 56 deletions(-)
>  delete mode 100644 recipes-containers/docker/files/0001-check-config-make-=
CONFIG_MEMCG_SWAP-conditional.patch
>
