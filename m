Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25405.1796009335169315937
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:28:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IzniPvrv;
 spf=pass (domain: gmail.com, ip: 209.85.208.177, mailfrom: ticotimo@gmail.com)
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ad5529ae64so78853641fa.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:28:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796009332; cv=none;
        d=google.com; s=arc-20260327;
        b=Aj8A398/5nhScghYLT4umAxJSnD1CiGba8ecqCdUlC6og6AqeHCzyu+vLmXRHmGLyW
         POXAXaQK7iZcgRVvECX4B1PvvmWWYHny+WmzHavD2npvE4pKbqzdjJ/2mEXp1IKlcfoH
         dIBcEoxY9Zz92LZ6ScLBxrMNmaKKUYzb9xwJNGa1rP62VJNcySus+GhyFLm5tS+8ZAJ6
         2ZQHtH2X41jgYm/i4Wg7xAk2WE+G+2HltNL6QxqPYT2kcEMRrKw+6/ueBAquVfP/jw4S
         M83gJn0TDuarVpAmkhlgeKc2uRK9iBdVaCbm8vIQU2T1j0wTbink374oFDbo1/OzY5cr
         7irg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Bo2DMOz/w0iPKQe+6H8xGSEBStzLjyjcRWfe9dIZtNQ=;
        fh=mkEOA5mZPoLMNn2StiCsbF/0CoM6PYKGJJ4xAoaVN84=;
        b=ntLNmcl4VzveLfzrADx7ZkBCHhToTxZBRW6EjNqwZYhRIFAjVShpz2ILJALOaVWOyy
         zfpkZNi1j7OwMBq8VOR6p/6lawgT4Upi7+pk6+DTN0fhPJ4YNA2v/1LIdlKPY397gvwJ
         GXoAxKCjvEReVTMM7If5mPfRHRrn2vufDDNBdVpdnQGr2iyW5W6Ovn57AuJi5Wx0xubU
         AChwhFO2C6Eb2ZiVtsfeMFznm1EzDy1vl1rlInnxSGp01wDF7VuDPn2F9MFvBF24axi6
         BySS7sgeNTXmwldeoY/Nb9ESirp1xDZ7G6gGyq9TnRLg2wFqrEpGYxssOL3TtKWj7Sck
         VMrQ==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009332; x=1796614132; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bo2DMOz/w0iPKQe+6H8xGSEBStzLjyjcRWfe9dIZtNQ=;
        b=IzniPvrv3/RbhC/ENMKGRtQ8wxwDOak0gPUmOG/s/PY9l4foMNvX23t73aXbjAUwFF
         NFNnOeMMfiDECNhhxVEiOAR8DzWRucVdvXnaOndNQyIMVHIeZNVJpKoDDFqXI95+B0tm
         Ev07by5ZN6muqLfAYEMJysPPkW01VObHXmvJuMQirQ9HGHjcVrJAonrl94oMX2q2pdeZ
         5G5M+YR21o/wUVvRQt8rwpJE2IxjRRhYLtdIJbn/xbaLGrdXdNXAsEz10uhJJXPAG54h
         DAClTRGoY8jcm2Vmf90TK+SOJSfCUL5qttIQq4sglzoZBpeU3jBgrwaMu8CD93xCvbib
         8OLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009332; x=1796614132;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bo2DMOz/w0iPKQe+6H8xGSEBStzLjyjcRWfe9dIZtNQ=;
        b=n6zzbRaztXvzHEIU8J5/T0bSm1ILwCuj1THBQAicxKQC4UyyA0DU8KFEHHgim7Sdee
         c1ZukvRhyYlm12NHmKdLJUCr1MFcjbyXRXkQQcQ4nmN/Hm7XTBwn1C4+emb9GTLAbkEO
         YrMgIv9wWakSu8CY6xBK54rD2mBYdOWYkzjnAETlwjZY7as2r0gevypthSLsfk+Hu36G
         FbAsCLtcyn5SojqVZmnEDr7Id3P19QTAWnsI626IylhMDoE8K3yCupDKyMyl6bkSpqH3
         GQNgDOrU1L43MXFnv+KCf358aUxJeuWpv1LVsdT+E2a4ML5AvSGH8jyfGCpRMpkPXssB
         2wTw==
X-Forwarded-Encrypted: i=1; AL+hErHzM8Dw4lK9hqQZeFZoZn6HKBcB77pJHASgllYZhq8g3Whn+uUghH6sJrLWvZiWj4fMVNzPgpdufRDjoyG4M1CxVZhW@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z9JkgCRdT15S99oDyOLe7O/1nI+nIPnHk7dMgj7+zT2cg5xaih0
	sB8dBZchrMsEs7eR+m1yHy8gfnkf5j5zyWTdXA4cnfY1cbwYpCBq7EFvLtJO6Ynxzk1B//HEbNV
	zjMbkJnzDzsC9z7zXmpat2G3a/EC8Vsc=
X-Gm-Gg: AZFdTZcoipgo/XYQ0HNBp7WX8ksoLLDkTX3bjR3nN5PXne9PWs2CHYkJpifrqyy/lVR
	4SlDr0qsGBlSC5pn1GqaEjU5jcJyCVB6WhhKQK5pJ+sJhXsM6HJAiu7FsFNeoUHDxxGXelkZwzg
	Us6IrLCOuCa5zEIQkyjuuEDmEXx/mGPhCYU5RSbVqCzf2KZi+DpEKZIb71dsW4EEdrGEqcIxQBj
	6F63quDBJPMa00tiRG7VyZPaub9aDSgsIsQPl9U2ePksmxQFj34Pkb0PCgB/+mLDB0ucA0jrp5p
	7Eg8F9W2+Orx+0GOJdWwmmDZPg5cwMnQPaeAfFHK4TQYQqbqdbW9F7uF89HW0A61LUGa/Ii0WDo
	iZMicucajY40p1Fc6CJ1nyrdYTLAhKzr9AMWyoB6MdCAzlKzVd+chniwYgpfBnRsFGUQgug==
X-Received: by 2002:a05:6512:3f0a:b0:5bf:dc07:3c10 with SMTP id
 2adb3069b0e04-5c1bc7bc316mr9074992e87.19.1796009332241; Sun, 29 Nov 2026
 19:28:52 -0800 (PST)
MIME-Version: 1.0
References: <20261125225836.83743-1-tim.orling@konsulko.com> <6b0cec54.9583f403.1e4299.67b4@mx.google.com>
In-Reply-To: <6b0cec54.9583f403.1e4299.67b4@mx.google.com>
From: Tim Orling <ticotimo@gmail.com>
Date: Sun, 29 Nov 2026 19:28:39 -0800
X-Gm-Features: Aa3M54oFiK3O9YQdGFfYg8181AsVAQ4Gd5dFr4-woFAXdmFulU97-fx5y548aEM
Message-ID: <CANx9H-DuHX1urQcu+r_RbFDBrwCeUK7QEdemCtasPdbz-wDxgA@mail.gmail.com>
Subject: Re: [meta-virtualization][PATCH v2 1/2] xen-rpi-u-boot-scr: fix UNPACKDIR
To: bruce.ashfield@gmail.com
Cc: Tim Orling <tim.orling@konsulko.com>, meta-virtualization@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="00000000000042fbf40661760259"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:29:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10204

--00000000000042fbf40661760259
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 19:24 Bruce Ashfield via meta-virtualization
<bruce.ashfield=gmail.com@lists.yoctoproject.org> wrote:

> > Since oe-core:
> > 46480a5e66 "insane/do_qa_unpack: add checks that ensure S is set
> correctly"
> > S = "${UNPACKDIR}" is needed.
>
> merged.
>
> That check went into oe-core in June 2025, so this recipe has been
> failing do_unpack on master since then and nobody noticed. Are you
> actually using it, i.e. booting Xen on an rpi4 ? If no one is, I'm
> inclined to drop it rather than keep fixing it on oe-core changes.


i just revived up-dev-day_virtualization, which uses it [1]. However, I can
carry it there if you prefer to drop it.

[1] https://gitlab.com/moto-timo/yp-dev-day_virtualization



>
> Bruce
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#10202):
> https://lists.yoctoproject.org/g/meta-virtualization/message/10202
> Mute This Topic: https://lists.yoctoproject.org/mt/122454521/924729
> Group Owner: meta-virtualization+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/meta-virtualization/unsub [
> ticotimo@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--00000000000042fbf40661760259
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><br></div><div><br><div class=3D"gmail_quote gmail_quote_container"><d=
iv dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 19:24 Bruce Ash=
field via meta-virtualization &lt;bruce.ashfield=3D<a href=3D"mailto:gmail.=
com@lists.yoctoproject.org">gmail.com@lists.yoctoproject.org</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">&gt; Since oe-c=
ore:<br>
&gt; 46480a5e66 &quot;insane/do_qa_unpack: add checks that ensure S is set =
correctly&quot;<br>
&gt; S =3D &quot;${UNPACKDIR}&quot; is needed.<br>
<br>
merged.<br>
<br>
That check went into oe-core in June 2025, so this recipe has been<br>
failing do_unpack on master since then and nobody noticed. Are you<br>
actually using it, i.e. booting Xen on an rpi4 ? If no one is, I&#39;m<br>
inclined to drop it rather than keep fixing it on oe-core changes.</blockqu=
ote><div dir=3D"auto"><br>i just revived up-dev-day_virtualization, which u=
ses it [1]. However, I can carry it there if you prefer to drop it.</div><d=
iv dir=3D"auto"><br></div><div dir=3D"auto">[1]=C2=A0<span style=3D"font-si=
ze:inherit"><a href=3D"https://gitlab.com/moto-timo/yp-dev-day_virtualizati=
on">https://gitlab.com/moto-timo/yp-dev-day_virtualization</a></span></div>=
<div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex" dir=3D"auto"><br>
<br>
Bruce<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#10202): <a href=3D"https://lists.yoctoproject.org/g/met=
a-virtualization/message/10202" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.yoctoproject.org/g/meta-virtualization/message/10202</a><br>
Mute This Topic: <a href=3D"https://lists.yoctoproject.org/mt/122454521/924=
729" rel=3D"noreferrer" target=3D"_blank">https://lists.yoctoproject.org/mt=
/122454521/924729</a><br>
Group Owner: <a href=3D"mailto:meta-virtualization%2Bowner@lists.yoctoproje=
ct.org" target=3D"_blank">meta-virtualization+owner@lists.yoctoproject.org<=
/a><br>
Unsubscribe: <a href=3D"https://lists.yoctoproject.org/g/meta-virtualizatio=
n/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.yoctoproject.or=
g/g/meta-virtualization/unsub</a> [<a href=3D"mailto:ticotimo@gmail.com" ta=
rget=3D"_blank">ticotimo@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--00000000000042fbf40661760259--
