Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2494.1798083190031654040
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 19:33:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ODQiOV3L;
 spf=pass (domain: gmail.com, ip: 209.85.160.171, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560203069c7so22736911cf.1
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 23 Dec 2026 19:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083189; x=1798687989; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VW+Rbq1/+XXNYVZCfhAvKh0eGHHZDMfxpCWGwXxPr6w=;
        b=ODQiOV3LO0wPsSbniDDC9AsyAXsRsVTEIxygjDYjVFAkjf3lH4KJKpRewCzcJMimZl
         YttYHUdrP/HZYPBWzgOlvRHtab7VX5XIVZm/ngtzCDb1wjF9qmHxRXQQewBmc83ECzFv
         haTPrN7YQFK2z8TDUzkLc3OfH8a6Ey6IMecnqTkzr6tvJ+VGEkOUKO1E1EdRJJEgiF0H
         CJQJ4+OS6udP5W0/N/ytQi8w6p780ttb/azAOT++Nm9A/5f7tRtmrsE/IA8QPk63k3bw
         n3ruS/RYnYusmTh/uiaggw+0KTp5MDDXF2T6IxEtp2aOsyDiZKCVjSpDwvBWDhvdqvyB
         adbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083189; x=1798687989;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VW+Rbq1/+XXNYVZCfhAvKh0eGHHZDMfxpCWGwXxPr6w=;
        b=anH2MDHxbzNZS8MkeKRMCityAqDNv3ddDoTIPGJSVqadO4rgODmj8wdA1V6vpNnVFC
         4D+t2jtwQomxWAtV6qxmz90gF80Nezb6vip25EkXiDjinHQTkYTJ5ALIDnfKhkkqwgoN
         rp7YudVwsq7maSok2NVBFMp7K8SBS6bZtjskLonLUNxU3Z4v+YJc+MrUrJhvtHUb4ufY
         In969G68nYG6A0y41B9IjhCYdP6s8cSYhUuUTI76ywM/drsoU0zA5uh2SxhSwQQT6I5n
         2j6sGijSvJmwS0bV38qPfCas4BrnbEhiLvHUty3Z0JTwxfjLL8G7L2HHA3SC7Kaju6t9
         d8/g==
X-Gm-Message-State: AB4q+uFe4xzpI+tIdk7fiPc6Yk6sVaBFKomGFV52HAd/YDLaBUzcLjag
	5JOB0kq50Duq4YRr4dl/fJD3gQ/y8pMQphSnFrYLKRHgRE5oFecZl8Nqyp1/Ax5y
X-Gm-Gg: AZFdTZfhd19NcSppdfMwkU007VwRubtFk/YB53z0a1y/Zer2f5wxIPxsMAU5Nx/qn8D
	/2n5KWo7cQ6GlwaT/KvqT0SiDc60mp4zIv7lt6PSAu0rPKaps7UWTX5BiMJdeOgI4nVSuVz862q
	CzUsu5YVfcHqo3LrRYSdFMojLbN5Dbcj6u9gp9v5USeHRBJcN6zABdpI6wjD7uyDy24BLDlOPyD
	ZNky8EzQhOo1H6Y8ekG4lC4aQ1c4LbcejX6M4z2g1I1R0xH85RqGDFCLUrjX3NWkSfzJ6l+/+2o
	VeSzJoLi4XLgCF0WwMt/qScRlMMX2RaW2ygAdnAyF/ee01NCF8JPmFfXyskh7nPQsY7ztjHMcjA
	np5vJ3nlg3qFi+K6h9YIzldqm/GaGRhIkMSJK6E8zy+vb5jYs4UB+8KzJ23C62xYKeJD+B/+eAH
	nmLRK2ZdyRlu4nS/af6t/i5tfzDyZ0jrbK+Uf56Jxx+ke0dAfDsugBFzaRK+fQuL24w8Ln6Spwr
	Yjf0kQZwD6poIcEFLreoKhMWPcS9bWZBe3TmEs7ZsIIXy+g1C+3i8EmnUYT925/TQWmcTbqkBLU
	8yslNSI3a597sKvskfcsMpRnr2MnRioJaSSvArHO5ptCuSxMc8q7L9yyrz4WetNLlYoozOXKaf/
	eR0iCuROpmF1lsEfkkYX1ABjx5i2eGT0iwdQNrNRBL1PmF1GS7xzeLayZeycvBcG56DfxN66Kmc
	hrTXpC1ClxBZR6cQa7
X-Received: by 2002:ac8:5a0d:0:b0:55e:d4f2:33fb with SMTP id d75a77b69052e-5608f4aa54amr133988971cf.75.1798083188821;
        Wed, 23 Dec 2026 19:33:08 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm135456421cf.27.2026.12.23.19.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:33:08 -0800 (PST)
Message-ID: <6b2c9274.a9a8a742.c8620.8616@mx.google.com>
Date: Wed, 23 Dec 2026 19:33:08 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: Thomas Roos <thomas@roosesweb.de>
Subject: Re: [meta-virtualization][PATCH 0/3] libkrun: run containers as small
 virtual machines
In-Reply-To: <20261224-libkrun-v1-0-ff5e7eb5fb6d@roosesweb.de>
References: <20261224-libkrun-v1-0-ff5e7eb5fb6d@roosesweb.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Thu, 24 Dec 2026 03:33:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10249

> This series lets crun run each container in a small virtual machine with its
> own kernel (krun):
>
> - libkrunfw: the guest kernel as a shared library
> - libkrun: the virtual machine monitor, also a library
> - crun: a PACKAGECONFIG to use them, off by default

Thanks for the series .. Let me open by saying that yes this does
belong in meta-virtualization, but we need to do some work before
it is ready.

Choice is good. But the choices we offer need to make sense and
provide features that are compelling. What's the elevator pitch for
this ? There'a alread a long history of containers fronting VMs in
meta-virtualization, so we have to consider it from That context. If
you have a use case where crun + libkrun is the right fit (the
KVM-only part, the single process VMM, something else ?),

I had looked at libkrun a few years ago, but haven't been keeping
up with it since.

The main problem for me is libkrunfw. It builds a second Linux kernel
outside of linux-yocto, with its own source tree, its own config and
its own make invocation in a library recipe. We had exactly that with
runx, and getting rid of it was a big part of why runx went away. A
kernel built that way gets none of the kernel tooling: no fragments or
kernel cache, no -stable updates through linux-yocto, and CVE tracking
sees a "libkrunfw" rather than a 6.12 kernel. That's a lot to take on
for one runtime.

In meta-virtualization the preference (but not the only way) guest
kernel for VM-isolated containers comes from linux-yocto (that is how
vxn works), and I'd want anything else along these lines to do the
same as an option. support linux-yocto AND something custom.

The frameork for VM isolation (vxn) and the vcontainer runtimes
that are part of meta-virt have KVM support arriving soon (as my
presentations last year were saying), so it would be nice to align
the offereings as much as possible.

I actually see how I could use parts of libkrun to provide the KVM
backend for vruntime, and it would allow me to create as little as
possible that is new.

> The versions belong together: crun loads libkrun.so.1, and libkrun 1.19 loa=
ds
> libkrunfw.so.5. The newer libkrun 2 and libkrunfw 6 do not work with it.

That's the other concern. We'd be starting out on the old stable lines
of both, pinned there by crun's dlopen. That's a maintenance burden from
day one, and the kernel in libkrunfw 5.6.x is the one carrying the
security exposure.

As far as I can tell, crun's krun handler can already be given an
external kernel (krun.custom_kernel and kernel_path in /.krun_vm.json,
via krun_set_kernel), and libkrun only falls back to libkrunfw when no
kernel is given. So a version that boots a linux-yocto kernel and drops
libkrunfw might be possible. I haven't tried it though, and the default
TSI networking depends on libkrunfw's kernel patches, so it would need
passt or a tap device instead. Needing a patched kernel isn't a
selling point, it is something I've avoided for the most part.

I would be willing to carry those patches in a linux-yocto branch
as part of getting it onto a common kernel base.

In other words, I'm willing to put in effort myself on helping
this get into the tree.

One smaller thing for a v2:

> +# After update_crates keep only the part of the Cargo.lock at the top, the=
 others are
> +# for examples and tools that are not built

The crates .inc needs to be what update_crates generates. A hand trimmed
file gets lost on the first regeneration.

Bruce
