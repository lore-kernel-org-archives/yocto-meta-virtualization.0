Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10945.1797601727970456439
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 05:48:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SevywJK3;
 spf=pass (domain: gmail.com, ip: 209.85.217.49, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db1ef651e3so1075068137.2
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 05:48:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601727; cv=none;
        d=google.com; s=arc-20260327;
        b=Y32nb8l4cqNplBnl/ONAu79qzYVSoGwBMixi2HD/pcL6zRO8bMy2UdTs05zg40YuOR
         XMIk/PJromaJwE/UbcNywASYc/3pOtp8ryeUvX6z0wTN1gsbcPib9oDBwdWfJrEhpota
         qpiq/geI86tgDwdWmxBAKUWl+xT+Z1JZLgCK+rvbVaaRBruLjJPOC/wa4WI4ZEJs/sTy
         dSq8QmEc340dvGRDHuK/mMuWciLa1byXMk5XTLdMQsitEHFpYRbaEnxjmdvZ/EAn8ZR3
         xXXrZ2Bx9fBUYv7mVGr2sNyRQr+dAs76PPm841FmxxklT+NFUQxSlobNXiNnYtjHOT2C
         8jdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=54uFNfnNkCDRBNVZPp5kGeKd811K5ryBnnqMKYUBIO0=;
        fh=r9jZQdKFtiqrcf9GQBTLFtUJt3xt4h+BOiHpHftiuSQ=;
        b=Nb6EDR73Deb6imWTHhgpwOdEozx15mSGgfeU9BaT8VsviHMoJonTvPRtfbCJgsTrt3
         AL96kWfVkHwi7AwIBsr/RtJ5TW+7J4aniGxSgXsTp3ODyOyxUcC1ZfOIBR/bmOWSt6Qp
         KwDHT9rlgd+G1MvkxdLrkdPF24NOMkpIOeimk/BkPMMWweLWhHwLDf/tdfB325Lk88dg
         8OgGauSRxg91cBEHAV4n3f2WQulCedVzUGEz4Rb1dd+EzrO5cn2jbvWS7PpfD/jcgiFF
         DanlG1TZFHSQ3JBDIZec3ixtaEaM5W5CCorYj6QUKmxbJ1rE0bfXBnOIKm5Tm/0xx1Fb
         ndPg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601727; x=1798206527; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54uFNfnNkCDRBNVZPp5kGeKd811K5ryBnnqMKYUBIO0=;
        b=SevywJK3UmpGkwcguLNO6YDTL8vCb68sgRBoqUpq6fsx8oL10iaPWgNyGuzpkdZ0gM
         j9VMP8mE8J3sj3TqDn7qtKBJZzzZw8Se5Lq35I3+ElAGPLVqIAoew7kjyXQYsoZLnGJu
         NmsuLhlkmEOo0PRQzU/tZ22OPwGwp3C+/FB111DH/Yx3zv0Vgjng/J6/FKVrm6TDBZk6
         zOrL1ID0eIeYv8xmu9+Kx6FxoOWbBIJAwZ2kV0kkN8FmMMbqk8UbUHBf0m0ZMBaE24+r
         rwM2WZCE/exeMaqsBcgfvgv1xalASN7wmycUd25IoKnI4cFhBNWOBjq2lHc6ACAJm66s
         bJNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601727; x=1798206527;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=54uFNfnNkCDRBNVZPp5kGeKd811K5ryBnnqMKYUBIO0=;
        b=LYLTuyTCAdzt6woRkh2tNmMI/xFmzrwCMpw6v8rbsEjZB2t9fZX0NxFIxAASUg5Awm
         REH7z+BPk9hJeBawGGhN6m4yuZ8qXXYp3erzLuU1X+t1UbbQmGAuN89z4PJrL5BYd0Za
         ogGnwRR2gWMLxOpG+w2yB+GNxtTtkAec3mEXR5cdgb13cdtD44tY4y77VadEgsogbyWj
         2K0i1up1rR1y8xGPVY9No3yRiiY0vNHhzVRt4+PPnV36YXkaINzPVK5NByCozkmAVh03
         Lg5B5YyMRaa0VvkZgigigNKPD6Xpa8xb9LBBeZ3re5lYXn8jIrQDOGdBJr71YlLlbOzh
         e7Ew==
X-Gm-Message-State: AB4q+uF3tkRXhOtVBEKHFBZQWO5yQwN70v7G6/veijXI3gAPbHb0v/VS
	DusDgBxZEm4Uh/9rqXo6BFfWU9G+NVv7iO09lS/YOG8jeO/VehprlP/4miPa5ew1IkMyG3ack7N
	vThS6aIIRQtW7TgQ8ECf6oTLXRvQuXsY=
X-Gm-Gg: AZFdTZc5LETgwDu081sHWQ0f92Jvdo8/cHy4sITU3LPpJkvZ7oabW0/nYrq6t2oWDYf
	9ImbKrOP3DG2xcXnbA3FufoyftIL3Jc4Gy5HsKMRvejntP1Rg5HW3piK1fqNBeoFGTZ0qHhg8rc
	PYiYlz4mRyXVUJIn9SYrD1oVwhWemDD+zTwVwcyA4eLgolFkbx+CAjGIkG3z49zeHAtSYlqxqhB
	ca610R5Y/N3vgs/cynRT5PwjoU9iCnr/leqzgN2W98FWclfDSNC/+ouKO8EBkWtX8dYRmCMeuzW
	5tgVY0T7YBTUb0URboOoDbzAiOnw3cOIEVSMd4oOnlk7TMd5ZJ4TDME/I2iW/Oc6jxU2CqePzzc
	PVo7+ugnUp5JUT6LXfd1Lspv5r3EYkmyOoQHDQE3pThbl9fWvsW7eQ8bs7xJDV6w0+RsBYT7nHi
	HitHp3FS7RvtT4SaBfBwJbjAqik+9x8Kg/Xv/V9lBtTD+x7u6QC/AxKlMvkMbVz5cYN3Er1l73Y
	TM=
X-Received: by 2002:a05:6102:54a0:b0:7dd:8912:2e28 with SMTP id
 ada2fe7eead31-7dd89124a2fmr112675137.12.1797601726788; Fri, 18 Dec 2026
 05:48:46 -0800 (PST)
MIME-Version: 1.0
References: <502420093.1728325.1797585464299.JavaMail.zimbra@savoirfairelinux.com>
In-Reply-To: <502420093.1728325.1797585464299.JavaMail.zimbra@savoirfairelinux.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Fri, 18 Dec 2026 08:48:35 -0500
X-Gm-Features: Aa3M54p5LZZOC_evVumNTc0b1Ul-TSq4YDZO2XTg2owv-Np58H4lrQFdiujPuvk
Message-ID: <CADkTA4MCaFArOOTQ7bioFOETCO1gChCWZgDz6onv4qQ2t8qzYg@mail.gmail.com>
Subject: Re: [meta-virtualization] image-oci: ownership lost for non-root files
To: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Cc: meta-virtualization <meta-virtualization@lists.yoctoproject.org>
Content-Type: multipart/alternative; boundary="0000000000005f78330662e8c405"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 13:48:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10235

--0000000000005f78330662e8c405
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:17=E2=80=AFAM Tanguy Raufflet <
tanguy.raufflet@savoirfairelinux.com> wrote:

> Hello,
>
> I have noticed that files intended to have non-root UIDs/GIDs can end up
> with incorrect ownership in OCI images built with meta-virtualization.
>
> The image generation flow copies the rootfs into a working bundle with
> `cp -a --no-preserve=3Downership`. Pseudo tracks ownership separately, bu=
t
> umoci is an external Go program that bypasses pseudo's syscall
> interposition. As a result, `umoci repack` cannot read ownership data
> held only in pseudo's database, and the OCI layer can contain incorrect
> owners.
>

Right. This is known, and by design at the moment.


>
> The Yocto flow runs umoci's unpack and repack operations in rootless
> mode. In this mode, umoci cannot always set the container's UID/GID as
> the host file owner, so it uses the `user.rootlesscontainers` xattr to
> record ownership for repacking. I have also observed cases where writing
> this xattr fails, for example with read-only files, and the failure
> appears to be ignored. In those cases, the resulting image uses the
> default ownership (root:root) instead.
>
> I have a local workaround for one specific case: a single-layer OCI
> image without a base image. It archives the rootfs under pseudo and
> adds it directly as a layer with `umoci raw add-layer`, rather than
> unpacking, copying and repacking it. However, this workaround does not
> cover multiple-layer OCI images. Handling these cases would likely
> require to define a dedicated mechanism to re-inject pseudo ownership
> into each layer.
>

I have something for this in progress, but I've been tied up with
keeping up with the oe-core changes and figuring out how to get
my parse time down from 40 minutes to something usable.

I have a large queue of patches to review and test already, so
it will be the new year until I get it all sorted out.

No hacks with tar and pseudo are on the horizon, as pseudo
isn't involved in these operations by design. Unless of course
I can't get things working .. but there are issues with deeper
stacks (as you probably ran into) with everything from whitelisting
to attributes on the files.

Bruce


>
> Regards,
> Tanguy
>


--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000005f78330662e8c405
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18, 2026 at 4:17=
=E2=80=AFAM Tanguy Raufflet &lt;<a href=3D"mailto:tanguy.raufflet@savoirfai=
relinux.com">tanguy.raufflet@savoirfairelinux.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">Hello,<br>
<br>
I have noticed that files intended to have non-root UIDs/GIDs can end up<br=
>
with incorrect ownership in OCI images built with meta-virtualization.<br>
<br>
The image generation flow copies the rootfs into a working bundle with<br>
`cp -a --no-preserve=3Downership`. Pseudo tracks ownership separately, but<=
br>
umoci is an external Go program that bypasses pseudo&#39;s syscall<br>
interposition. As a result, `umoci repack` cannot read ownership data<br>
held only in pseudo&#39;s database, and the OCI layer can contain incorrect=
<br>
owners.<br></blockquote><div><br></div><div><div class=3D"gmail_default" st=
yle=3D"font-size:small">Right. This is known, and by design at the moment.<=
/div></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">
<br>
The Yocto flow runs umoci&#39;s unpack and repack operations in rootless<br=
>
mode. In this mode, umoci cannot always set the container&#39;s UID/GID as<=
br>
the host file owner, so it uses the `user.rootlesscontainers` xattr to<br>
record ownership for repacking. I have also observed cases where writing<br=
>
this xattr fails, for example with read-only files, and the failure<br>
appears to be ignored. In those cases, the resulting image uses the<br>
default ownership (root:root) instead.<br>
<br>
I have a local workaround for one specific case: a single-layer OCI<br>
image without a base image. It archives the rootfs under pseudo and<br>
adds it directly as a layer with `umoci raw add-layer`, rather than<br>
unpacking, copying and repacking it. However, this workaround does not<br>
cover multiple-layer OCI images. Handling these cases would likely<br>
require to define a dedicated mechanism to re-inject pseudo ownership<br>
into each layer.<br></blockquote><div><br></div><div><div class=3D"gmail_de=
fault" style=3D"font-size:small">I have something for this in progress, but=
 I&#39;ve been tied up with</div><div class=3D"gmail_default" style=3D"font=
-size:small">keeping up with the oe-core changes and figuring out how to ge=
t</div><div class=3D"gmail_default" style=3D"font-size:small">my parse time=
 down from 40 minutes to something usable.</div><div class=3D"gmail_default=
" style=3D"font-size:small"><br>I have a large queue of patches to review a=
nd test already, so</div><div class=3D"gmail_default" style=3D"font-size:sm=
all">it will be the new year until I get it all sorted out.<br><br>No hacks=
 with tar and pseudo are on the horizon, as pseudo=C2=A0</div><div class=3D=
"gmail_default" style=3D"font-size:small">isn&#39;t involved=C2=A0<span sty=
le=3D"background-color:transparent">in these operations by design. Unless o=
f course</span></div></div><div class=3D"gmail_default" style=3D"font-size:=
small"><span style=3D"background-color:transparent">I can&#39;t get things =
working .. but there are issues with deeper</span></div><div class=3D"gmail=
_default" style=3D"font-size:small"><span style=3D"background-color:transpa=
rent">stacks (as you probably ran into) with everything from whitelisting</=
span></div><div class=3D"gmail_default" style=3D"font-size:small"><span sty=
le=3D"background-color:transparent">to attributes on the files.</span></div=
><div class=3D"gmail_default" style=3D"font-size:small"><span style=3D"back=
ground-color:transparent"><br></span></div><div class=3D"gmail_default" sty=
le=3D"font-size:small"><span style=3D"background-color:transparent">Bruce</=
span></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">
<br>
Regards,<br>
Tanguy<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--0000000000005f78330662e8c405--
