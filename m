Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30135.1796036669543231161
 for <meta-virtualization@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 03:04:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WYvbXki2;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: john.madieu@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5b910c838so9654c88.1
        for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:04:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796036669; cv=none;
        d=google.com; s=arc-20260327;
        b=icel93+G1wNWsD8TgRUmhJ7zQcgOJcqcO4xu2vXO0VRLe7M3Qhzwl7nuhU+Uyh0gPe
         ts4M1U82B7H30Fv4IUgzBKP+je+Mbr/r2o9+extIYVGM85qrFFQML27Du6rI3h8Q/Nft
         mlHgNsAKHhyYNA8xsjnrVUn9ciq5oc/xSv7y2nPSotsGeEe93InC2ossYdfZRRRIDoyV
         CD4Ex9EwCdsfkkRQRATvzqS+ZZIM4dIbr3EATwwuHliDlkfvxg52EzTS6q/Byy84gBZS
         0XSNBTnar2g/raqN6pED8sLnYRPp/zQAUO2bZgJZe3n+oY6kKYd4VTYSLVyvTVca911n
         dwwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ai8mdlS6cPxoDHBZaYtlDo61RE2QSo53q0mt/CNdmCk=;
        fh=eCwnOjlv6B8KHYbz1+dR8q8uprCZzyTQ1RaTi1tuuHw=;
        b=jGYvT3p3Hc+1k00hp7ReMsbipy0peGFuz+ATl07hsT85XcuCMkxKdi63STOAeDEHB1
         oy4oMK4Z35Hm/qZHaTF0NuHhemT1NeLgSeHVORsJ+KT1SdLxeOGD6HA64s3Q7oVJ0Kw3
         MYdNn6KuXd0xxZFYvBSdN0v+IiU8SjtyeRGYTYpw32c4xSUV3QQBuA6YmmraEKsRbnFT
         fxXrUrw6UNn0ME6tx50Nb1DnCUpWEicp/OALe7Ay8OQCbP5Fd1Ssthl/hEgLOqFlFu5c
         +zaQwm8M8KrZ1nfOf+vGAdXoIkc8Vhot+XUwjw5tkQP6kfXkeAzeVuMNQRKPwNNk9rN0
         DM9g==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036669; x=1796641469; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ai8mdlS6cPxoDHBZaYtlDo61RE2QSo53q0mt/CNdmCk=;
        b=WYvbXki2owysqFhKbMcCrdTHCrt7raMn/ag9eAacVF47TN5fk5p9LoHmxbfuWg6x/q
         /dDJ5EFC0vDLQrxw6ZU55QBm2iIt4snZ+75N2F1ldfujeK1D+t/rW1iyI2l22AlFlE2p
         bf7vs7I16dZ3hg7nLvCLmfyh56KqgI2JHF4uT1VGXCz/99Do33aFS/uKmnNX6M+lDi/h
         YmmUTyE3ZkgeXgMA+pJMikiEJjDgvkPSKfCSX3OehsH9dQbbsUl3AucXKSahfum/p0+b
         sP3rK062e0WbFHZZHBBTrSfOImWikUNJr7T/XZb4+SyoJymF8uR0OpiSu+oj5enC9RWy
         bHyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036669; x=1796641469;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ai8mdlS6cPxoDHBZaYtlDo61RE2QSo53q0mt/CNdmCk=;
        b=gRjqVH4x8lsBUOuQ6VXPdw4yX5RuIS+doObCev4TCouHdMDiuyiTBEK26EWCn7PtoT
         r/RhUkMiozeD2jbY3ofH5gJ00QJl0Ed4uRmqTfD0iajJ82YzVOCulVGzW2H+ORoDGT+V
         /dVmGQEBl+CsuaA+AlebQC7O/exUw0EludAHCKrKzUIJSXYPfeRJB0cg1xqYFMe3jmOP
         txwKx/hzvoVT399Oozr+12LxnHA6Cm4s4vAUJwNV38s/fYm6Os/pqdsI5x42Afl/E3KE
         1BUbKwTr7vdN8peMthoOEtDhd3Hajr60xh5yJnhszamEpXjp39UjTl/iRFHz1fbUcN9U
         V92Q==
X-Gm-Message-State: APuU4Z/EiK0QsqLqqjmGEV8IX+FpQ2aQNtdnVQjM5noBcfmOSByOu9oS
	9ZbSq0q9qMkbaIpN9rQ63YTxQpJnyQbGo9TC6hRvzOnszDgb1ylxNg3AkKYXhW90rX0lhVxLigb
	XQzFWgqgVCahbOoghcYZLsQnLrPnQ9CI=
X-Gm-Gg: AZFdTZeP3vOCfqLUHVWNexqVBU7xvOQIHELbbCXH709ZQqHHSeTDZTyKcqI1HrZzyay
	Bh6fm3d9zB+pKr44H5MlqQqtV5+9FaUSzz1G1USLi3/axpUKq1wJ4JfqCA/+gt2h105XdcmToPn
	L6gVkOT30hC/Rd7m/59tnzYTlJ+/NR7ChLOHVB3eQZSulSmNSPBm/LYGk2fgYzrugS0+7zixoXd
	fj1/0mNk3Pr+xK5ZihWvTquqCuZS8czONjHPNbxf0UMpsohymrfnZESbEkkHaPkql7h8TU/h0HP
	wR66pRlvI5hyAMzrX7v66Hl1UbGrvDxmDkNqPz3pDfYJjvLJWPEF8OrEduMk2s41fLRA4R7hFat
	1xRrVZ2gRtc+Tkyac9gwZljgs4YxMt17aWGRxjLpRZzEmJ/jZMEgGalR36z1aneqz5gIE2Z4d5m
	uFZKTV/iZ736W/PV9WUzumQBdT7NCl4I/cv+9Y/xPURmDTs5IHF+Nf+TTRNobT38HnQvOMVWAsI
	vx9NiXX12hMSWDXEIg=
X-Received: by 2002:a05:701a:815a:20b0:1b2:4e29:92f4 with SMTP id
 a92af1059eb24-1b5568eaf10mr28545803c88.39.1796036668722; Mon, 30 Nov 2026
 03:04:28 -0800 (PST)
MIME-Version: 1.0
References: <20261129214819.2587429-1-john.madieu@gmail.com>
 <20261129214819.2587429-3-john.madieu@gmail.com> <6b0d03e9.a56822fe.c8a21.a227@mx.google.com>
In-Reply-To: <6b0d03e9.a56822fe.c8a21.a227@mx.google.com>
From: john madieu <john.madieu@gmail.com>
Date: Mon, 30 Nov 2026 12:04:11 +0100
X-Gm-Features: Aa3M54pIF86Egh68htyq1KpExSmpFvaLBVqHakxdaO8TlCBPP5whxCBeZWFqTeQ
Message-ID: <CAM9Qs9B9BQSsPkbiKmBL-LPR1772CxbQO93KpE7n0aw-n7-QhQ@mail.gmail.com>
Subject: Re: [meta-virtualization][PATCH 2/2] container-registry: default to
 insecure only without a secure registry
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: meta-virtualization@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000a4941606617c5fb9"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 11:04:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10213

--000000000000a4941606617c5fb9
Content-Type: text/plain; charset="UTF-8"

Hi Bruce,

Thanks for your feedback.


> The insecure fragment and the docs point at it, and including both
> fragments is still an error, with a message that says to pick one. It's
> on master as "conf/distro: add a secure container registry
> fragment" .. let me know if that works for your qemuarm64 setup.
>

The secure fragment works for my qemuarm64 setup. With 8f20dd54 on
top of OE-core master, a Docker host that only requires
container-registry-secure.conf builds, gets the registry CA in
/etc/docker/certs.d/<registry>/, and pulls over HTTPS from the
generated registry. Requiring both fragments stops at parse time with
the new message.


>
> Bruce
>

Regards,
John

--000000000000a4941606617c5fb9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Bruce,</div><div><br></div><div>Thanks for your fe=
edback.</div><div><br></div><div class=3D"gmail_quote gmail_quote_container=
"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
The insecure fragment and the docs point at it, and including both<br>
fragments is still an error, with a message that says to pick one. It&#39;s=
<br>
on master as &quot;conf/distro: add a secure container registry<br>
fragment&quot; .. let me know if that works for your qemuarm64 setup.<br></=
blockquote><div><br></div><div>The secure fragment works for my qemuarm64 s=
etup. With 8f20dd54 on<br>top of OE-core master, a Docker host that only re=
quires<br>container-registry-secure.conf builds, gets the registry CA in<br=
>/etc/docker/certs.d/&lt;registry&gt;/, and pulls over HTTPS from the<br>ge=
nerated registry. Requiring both fragments stops at parse time with<br>the =
new message.<br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">
<br>
Bruce<br>
</blockquote></div><div><br clear=3D"all"></div><div>Regards,</div><div>Joh=
n</div><br></div>

--000000000000a4941606617c5fb9--
