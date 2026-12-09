Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10318.1796824240937975681
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 05:50:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=m4dktvKa;
 spf=pass (domain: gmail.com, ip: 209.85.217.50, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db39aa0479so695444137.1
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 05:50:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796824240; cv=none;
        d=google.com; s=arc-20260327;
        b=KKUEba6F5tONQ6tdk0bObssegtrp3G2Rq88xkJ18diqX1huFKKf6smQ/HQpB+XU0G7
         h3e09uEkRB7zeIfQe98cPosMUCxr5tSU1RYBs6h01lMImGtgAM0YMNIpnMK4t//cCJA3
         hiPEcRzsjE64eYBeZeAp1fANKxeriGrsWUzB6AQ4En6E2hNh90oGDWnGN2U5bp10XSQb
         H7WT1tyeNfQFfzU/J0nLaFDxeoGF+o0oHvTMw2Hsz3usxlrmtIIN1qGtcChy5tjZaTu6
         KuoGUZUm5Bpo9gU6Ka9tTmLdf1N3YAdtcG6mt4iHd79/L8ekr9h2UxvIXll+W74guTLL
         IVng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YbPNLlRej8slj6o47Hrjx3E/e5ivEbGZ6gvgI29AZrw=;
        fh=r9jZQdKFtiqrcf9GQBTLFtUJt3xt4h+BOiHpHftiuSQ=;
        b=q7XgbPE+TsfPXrtS9kd+gJQLITKlAdovwnHCHc2kAga8qKntrd1CNYHwZ8L3o3I8p6
         YoHv7DjQs57/HVqHrQgkwmRNnijXSHlgJ8uvBcW0R7edl2yt/hV/UgIOaeevKhQUWmYN
         ELGJzx9aCUeqbD8NaMLwpk0in7mWeiRJLFrPgowo4i7tPtMHsrxpdaeMXAO5ACXWcRxA
         1Cjs9mj9TwVFMc/HImlYJX/jUpUMRQ1doDFfwEjoSnebjuv6h6wuSO2YVdttKTcWxXrX
         jQ+VAcsZyxtSIMDWlP7AcKRs1DogmUyaVx/uYQ+V7eXxvLX+tZY8W11LAZbAFsLFHEcU
         g8vg==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796824240; x=1797429040; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbPNLlRej8slj6o47Hrjx3E/e5ivEbGZ6gvgI29AZrw=;
        b=m4dktvKaDgkQIuUEWSjrfbtjAiNMN9sjTBaGxGKG4GcKOoaub2qhOQmVBFf169rHkx
         BgWplRPWXSaeAydb3DJej9PxfgfmjAt8e8di8Ig+5iqJX/wMyYVYqxxRi1veeJqoAIsV
         0mqX1Ww7cQQ6gPl2KC+kRhnkIpVNPJc/fiX7OgcvvdJrhIs2e2uUcgDVLj27McRn8xOR
         dN/9F9BoSt3svgGZIz0p+TMt+cN5XGRjoXchVyFpg62apYMKWlwk129nWe2uli9yIuT2
         5NQnQ8go24f16wNK9HTeU9p9ofpLX1xId/WpwS44/TM4YKZNgXGLuXki0BSuilDf8MSf
         M2eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824240; x=1797429040;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YbPNLlRej8slj6o47Hrjx3E/e5ivEbGZ6gvgI29AZrw=;
        b=EWcN9TXK5vXUsMSRO2D/kVHoab5qSJohb8s4Rqqi0ABx08nsyG1LvE120rxoxScS1P
         0+JC8wusF5nZTRN08p6LL4dg4YJ8JD/9bCgOm/s2K47p82j29U1BfD9PM1U8okz2fR8t
         /0eDtJAVWWu+0CXd+yDhUHa82tNkGrF42bdMzCQwS62x1tHTAw1qsQQlyiQwbxItilHe
         e89NRQwc7c7+wJ95crAJt09ZvvyX4IIuGMY3MyRKU7U6dw+Z6NsHjVLb9TA1HC3kotVT
         TJX0eRstLe6FsIAw0UFzKGSqlyj30XX4AHioaRkcSmps3cLwc2sg5qnBcG+hNuIQyOxr
         tdpw==
X-Gm-Message-State: AB4q+uF7d3DKIp874O5bGruZpVCTIlZ5j+5QupHMAjfeuIBVyVspN5FV
	joy6SEW+2t49o1pxU4RT3GHPpSPJttnxZFa7tJvH/umkwqtBcwJ4MDIwQ7aETmbhK301TfL9at+
	f2BWi66RWn6UaVbEoQk07ZPEeriZpU7R3PtIBgNM=
X-Gm-Gg: AZFdTZccQr3e6B8kXE4cYbOWqSjwJVodRHrp7DYW57b2OW3V0bchmz+bBDOr0wfSeGL
	ix7oRCXrRJXRPfyKq86gkw2vR0r2ufVlFlebL0dQOkvbctLmNLLRoYUdbvFe3VSThnAKRgWD2rT
	48Zd9ykwGrrtfVi8nxq/H7TdSMhz1Tx3illQlbQReBqw2pUmKtepIYpCXF7ee6S8JfbVgR1tkx/
	m3J3nVsCyfpAvUfeY62vEwJkOzlwv03zLLl8kbz5kPRiQyVv/0sat10lIxZ+sTA0gT8/eumHRvM
	fcgMcuYiWJaPXCSWyc3IGGs9rbDkxi3ttjtauUy/CVsBE8AD5XmeDEsSSGYrpgjEBPZutrtncPf
	aOK071ygU55AxW4Q0BUiRDOHzl5dBuJcJmBYTTtS+Lul/RljsH/kDxHq9K1/vm9PKhCtLERmDLM
	1j39G1PVjXDKncargGv5Innbn+wlmQ7l+sJ1rZDPp/ySgnhV5wKYHjdg==
X-Received: by 2002:a05:6102:5493:b0:7db:1501:fac4 with SMTP id
 ada2fe7eead31-7db48ff0936mr668845137.13.1796824239526; Wed, 09 Dec 2026
 05:50:39 -0800 (PST)
MIME-Version: 1.0
References: <20260930144705.64792-1-tanguy.raufflet@savoirfairelinux.com>
 <6abd3113.e51cd04b.1fe4c8.0684@mx.google.com> <1760387508.1766093.1791807841997.JavaMail.zimbra@savoirfairelinux.com>
 <6ada5b42.4bcc4235.70a25.8048@mx.google.com> <1074218742.1918618.1793711762503.JavaMail.zimbra@savoirfairelinux.com>
 <6afa820c.01036f89.11cd8a.6ff7@mx.google.com> <1294544681.753540.1795102531174.JavaMail.zimbra@savoirfairelinux.com>
 <6b0cec53.bef3c80f.218fba.5e25@mx.google.com> <1668184833.964989.1796809044394.JavaMail.zimbra@savoirfairelinux.com>
In-Reply-To: <1668184833.964989.1796809044394.JavaMail.zimbra@savoirfairelinux.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Wed, 9 Dec 2026 08:50:28 -0500
X-Gm-Features: Aa3M54qEG-5sHoftlj7Np7heavuCsWeLwuSaxhjja0qnNJrh7s7dl0dIRCdDglo
Message-ID: <CADkTA4NAXGQuBqbs3LCcJue0ptZ_mcK_sttcZ89JqydPBbhNYQ@mail.gmail.com>
Subject: Re: [meta-virtualization][PATCH 1/2] image-oci: add OCI runtime
 bundle output
To: Tanguy Raufflet <tanguy.raufflet@savoirfairelinux.com>
Cc: meta-virtualization <meta-virtualization@lists.yoctoproject.org>
Content-Type: multipart/alternative; boundary="000000000000855899066233be00"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 13:50:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10220

--000000000000855899066233be00
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:37=E2=80=AFAM Tanguy Raufflet <
tanguy.raufflet@savoirfairelinux.com> wrote:

> Agreed, that's a bug. The runtime doesn't change the rootfs owners, so
> with the mappings set the files have to be owned by the host ids. The
> fix shifts the owners through the mappings in config.json when the
> bundle is archived, so with your values root's files are 231072:231072
> and a uid 1000 file is 232072. A file owned by an id outside the
> mappings is now a build error rather than a file the container can't
> use.
>
> It's on master-next now as "image-oci: own the bundle rootfs by the
> mapped host ids" .. let me know if it works with the ISMS container.
>
> Hello Bruce,
>
> Sorry for the late reply, yes this is working !
>

Great news. Thanks for the confirmation!

Bruce



>
> Thanks,
> Tanguy,
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--000000000000855899066233be00
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 9, 2026 at 4:37=
=E2=80=AFAM Tanguy Raufflet &lt;<a href=3D"mailto:tanguy.raufflet@savoirfai=
relinux.com">tanguy.raufflet@savoirfairelinux.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex"><div><div style=3D"font-fa=
mily:arial,helvetica,sans-serif;font-size:12pt;color:rgb(0,0,0)"><div><bloc=
kquote style=3D"border-left:2px solid rgb(16,16,255);margin-left:5px;paddin=
g-left:5px;color:rgb(0,0,0);font-weight:normal;font-style:normal;text-decor=
ation:none;font-family:Helvetica,Arial,sans-serif;font-size:12pt">Agreed, t=
hat&#39;s a bug. The runtime doesn&#39;t change the rootfs owners, so<br>wi=
th the mappings set the files have to be owned by the host ids. The<br>fix =
shifts the owners through the mappings in config.json when the<br>bundle is=
 archived, so with your values root&#39;s files are 231072:231072<br>and a =
uid 1000 file is 232072. A file owned by an id outside the<br>mappings is n=
ow a build error rather than a file the container can&#39;t<br>use.<br><br>=
It&#39;s on master-next now as &quot;image-oci: own the bundle rootfs by th=
e<br>mapped host ids&quot; .. let me know if it works with the ISMS contain=
er.</blockquote><div>Hello Bruce,</div><div><br></div><div>Sorry for the la=
te reply, yes this is working !</div></div></div></div></blockquote><div><b=
r></div><div><div class=3D"gmail_default" style=3D"font-size:small">Great n=
ews. Thanks for the confirmation!</div><div class=3D"gmail_default" style=
=3D"font-size:small"><br></div><div class=3D"gmail_default" style=3D"font-s=
ize:small">Bruce</div><br></div><div>=C2=A0</div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex"><div><div style=3D"font-family:arial,helvetica,sans=
-serif;font-size:12pt;color:rgb(0,0,0)"><div><div><br></div><div>Thanks,</d=
iv><div>Tanguy,</div><div><br></div></div></div></div></blockquote></div><d=
iv><br clear=3D"all"></div><div><br></div><span class=3D"gmail_signature_pr=
efix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature">- Thou shalt=
 not follow the NULL pointer, for chaos and madness await thee at its end<b=
r>- &quot;Use the force Harry&quot; - Gandalf, Star Trek II<br><br></div></=
div>

--000000000000855899066233be00--
