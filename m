Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25431.1796009395183282410
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:29:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kPXoK2NG;
 spf=pass (domain: gmail.com, ip: 209.85.222.50, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso5688952241.3
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796009394; cv=none;
        d=google.com; s=arc-20260327;
        b=DnVSywlcLOGOMvK2ZsqbLQoTzKqaFMZcxl54mM7lMHcfnLgjExY+f04Op/eY+fawln
         tPFimxCieAxJMypINyfK4452+wd4W8sXVu9tkfCFBYiOuXO4z23QlSSmbTXIILJyp/X5
         0tS5/KDRcaSO5KAvPHsfpGotiuclkxSmXmsQaFA+UfMGkSTUPdTCewv5fQjnmVZ8aeI6
         0BhPkQjslpgg1Wd6JeAYZZV9UIUTAiAhch4uPWkz0AgRY8ib2Dnlb8QDrFPbmLJr4xXU
         Sodf9AUz8E8fBV70WavyKk/Tm6ePrhHTtzK1r3uHorWslxB47Suo6GzWMsWWgE6efH8N
         KxqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A+Ys/u4alNtFqtMPXQQpOBCs7Jx+nrJA60jnDJO58A0=;
        fh=cbXMpBCiCJRG2YTIBYuacuROHLKJbptCtZdOoXK6NSU=;
        b=dnpEZkqxmVoapUR70J1B4DbVxNDs1StxWoulPl6TzZnUc0BCNQUeO8ppAw7f2Uraz2
         dV+S/0pEEBNX/An7zaYwgMsG5sHyNL6pA33zZktvVGIXWVr2zxoThH5OtywBeUvgiNzr
         wGqzobcHIGVC4wiQuzRDSib1vFXZ5VZAMwUd0nd8sqv5z+LH//JvZX+KvqlVngSVur5b
         NTGP0O97afd56cvf/Lu3d1vKtt10R4UAIiZ5q1HTb0Q3OtaKbydN7vUr80RNOOl78ltg
         KmfTO/UNxNH9DbDPeWspt6QOhL+ytkLLNZ4CBYJHcI6tCZf2yNfv3ZtIhOTm5r/mYaAe
         VXmQ==;
        darn=lists.yoctoproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009394; x=1796614194; darn=lists.yoctoproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+Ys/u4alNtFqtMPXQQpOBCs7Jx+nrJA60jnDJO58A0=;
        b=kPXoK2NGAkcWTWA2y5iJycH3MbYTDrYIJn/nXMF2JJgKxA79zpQiL4km69qyee4xBL
         XEFB3ju0NXTDUHdsvfaRbstQyxujUQcpPoQPUhR5RKrgb8UxDPf4TvUcwi6AvgpPs+jT
         XQyVNuPOlQV6xcf+gjEEs5Jt7mNqt0JmXlqE24QCeoBzm3URm+Q/PG5LqcxSKKRh+ilH
         r7XMFDl7t0IjLEqIAQ4Gdf3EdORYUTSRInC7ETzY0bn2YIHeSUnQQUWwq5Jc5cvzOkf0
         Pop2PjkI4muIPetqzqNA6dS+xzE2ZfgGzvxNeCe4rcfwmpkixqS67ddq9h0iWkGj/drT
         qT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009394; x=1796614194;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A+Ys/u4alNtFqtMPXQQpOBCs7Jx+nrJA60jnDJO58A0=;
        b=e18jSCa4I1Vjz+rmk5bK0ypUWv+tYDKZSSr9xzNDwfvTamF8EH4CZYG370vvR9iOyD
         30nQg2qbhSH/RAPZpITAc36FQ8gfDwqQPBrp2gjT4F+CxeMtOZzeCIntqKPYp/oNTYJy
         cVDfu2AL2jwaQ35sNvq6Sdv0rWC9SwIYzECnMtPSZ4ofWzN/iTL7U6IfnhVB6gy1r4II
         foenjQL7hu/8iG0GCQ1fIJ65BqtHNoIz5vckX98h/msFFRSZuM27eubIeI+zOMrFe3jI
         qPAtkTMYQjWgPlUbasLdyr5vHQVrnXVCoDzuFdUg1eiQuWzc7f14qHMLQxKHiJ8N/HSH
         b0rQ==
X-Forwarded-Encrypted: i=1; AL+hErHcy2hx3kS0yAprF9UtX6ztn2ojhVjkbme0rzvCnIAfUD3dcw1uc39KEitzaKMa/oqf4WF1ciQTuFnMfuAQKDoVvAyZ@lists.yoctoproject.org
X-Gm-Message-State: APuU4Z/Am7Is81beCeFc74C7Z47YJ5TpeoPzF5JNsMOosGlB5GGGc6iq
	2IF6+4crVZJ+HXYWK8kMrHBw38t8k6DHglYaCwvH5mxlyraU70vcjYg3i94YfFu17me/hlr78/f
	jeVX83X+q8yTCZlf8BzlkOsmI/bTCH80=
X-Gm-Gg: AZFdTZesFH+zTPV4dohGOUKECxrHuBVxLaViUB8+X67hw3DVw7dC5wyS//UD4LjVcZP
	jPOP3x5f/JXP0h8QpNyGf3M2ZaIWBDZev1QhpAHrOlSnXjONzW2L4JpP+SalsDLeELb6AsqUwQ2
	Xenz8vIJlUSIulKt1azSLLJ/XO8zHKQti4OIOY/781RxA8ven6FUSn7dpxt9EF2MC2i+hBZAg92
	zgf+gAoF+6fxZun4RhNAprRknAIrrVm9odl2S2TNdBQRiNBSavJoIDVA3oY3tgWofPY4xCHrUh3
	tAM51Gc0Ty7bP+L/JGjVSxk4PTugwyp+Snab9ngvnbdTNpz/tjntMFJ1hggNOj/h5E59VBTwT3N
	1LF8C5UGrnLLVbrc1+ZM+5T1h5LVgbrNczqOH4L0zMDMbEdpxgyaKkC3jI3XckWT9E+JddyEacb
	8jo0XLslP/9RZf0YYdDYOPzUrbq4+mrcNx7vKqBBcpLQxQPKhWU1fAsg==
X-Received: by 2002:a05:6102:50a4:b0:7cc:2bb7:1335 with SMTP id
 ada2fe7eead31-7d7395e01b0mr18846204137.33.1796009393793; Sun, 29 Nov 2026
 19:29:53 -0800 (PST)
MIME-Version: 1.0
References: <20261125225836.83743-1-tim.orling@konsulko.com>
 <6b0cec54.9583f403.1e4299.67b4@mx.google.com> <CANx9H-DuHX1urQcu+r_RbFDBrwCeUK7QEdemCtasPdbz-wDxgA@mail.gmail.com>
In-Reply-To: <CANx9H-DuHX1urQcu+r_RbFDBrwCeUK7QEdemCtasPdbz-wDxgA@mail.gmail.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Sun, 29 Nov 2026 22:29:42 -0500
X-Gm-Features: Aa3M54qklJazB2Y7kjpauGDMWxp3d2UUWEoRdjKx_zw02UUmdzNtjun8SVJhIFk
Message-ID: <CADkTA4P36pn1YURwJLqp1QCunE-Vari40e97C1eDhodC6B9GRA@mail.gmail.com>
Subject: Re: [meta-virtualization][PATCH v2 1/2] xen-rpi-u-boot-scr: fix UNPACKDIR
To: Tim Orling <ticotimo@gmail.com>
Cc: Tim Orling <tim.orling@konsulko.com>, meta-virtualization@lists.yoctoproject.org
Content-Type: multipart/alternative; boundary="000000000000ee2d81066176051b"
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:30:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10205

--000000000000ee2d81066176051b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:28=E2=80=AFPM Tim Orling <ticotimo@gmail.com> wr=
ote:

>
>
> On Sun, Nov 29, 2026 at 19:24 Bruce Ashfield via meta-virtualization
> <bruce.ashfield=3Dgmail.com@lists.yoctoproject.org> wrote:
>
>> > Since oe-core:
>> > 46480a5e66 "insane/do_qa_unpack: add checks that ensure S is set
>> correctly"
>> > S =3D "${UNPACKDIR}" is needed.
>>
>> merged.
>>
>> That check went into oe-core in June 2025, so this recipe has been
>> failing do_unpack on master since then and nobody noticed. Are you
>> actually using it, i.e. booting Xen on an rpi4 ? If no one is, I'm
>> inclined to drop it rather than keep fixing it on oe-core changes.
>
>
> i just revived up-dev-day_virtualization, which uses it [1]. However, I
> can carry it there if you prefer to drop it.
>
> [1] https://gitlab.com/moto-timo/yp-dev-day_virtualization
>

Nope. Happy to carry it. I just wanted to see a user. Hopefully I'l
remember this time :)

Bruce



>
>
>
>>
>> Bruce
>>
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#10202):
>> https://lists.yoctoproject.org/g/meta-virtualization/message/10202
>> Mute This Topic: https://lists.yoctoproject.org/mt/122454521/924729
>> Group Owner: meta-virtualization+owner@lists.yoctoproject.org
>> Unsubscribe: https://lists.yoctoproject.org/g/meta-virtualization/unsub =
[
>> ticotimo@gmail.com]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>
>>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--000000000000ee2d81066176051b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 10:28=
=E2=80=AFPM Tim Orling &lt;<a href=3D"mailto:ticotimo@gmail.com">ticotimo@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-le=
ft:1ex"><div><br></div><div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Sun, Nov 29, 2026 at 19:24 Bruce Ashfield via meta=
-virtualization &lt;bruce.ashfield=3D<a href=3D"mailto:gmail.com@lists.yoct=
oproject.org" target=3D"_blank">gmail.com@lists.yoctoproject.org</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">&gt; Since =
oe-core:<br>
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
on" target=3D"_blank">https://gitlab.com/moto-timo/yp-dev-day_virtualizatio=
n</a></span></div></div></div></blockquote><div><br></div><div><div class=
=3D"gmail_default" style=3D"font-size:small">Nope. Happy to carry it. I jus=
t wanted to see a user. Hopefully=C2=A0I&#39;l remember=C2=A0this time :)</=
div><div class=3D"gmail_default" style=3D"font-size:small"><br></div><div c=
lass=3D"gmail_default" style=3D"font-size:small">Bruce</div><br></div><div>=
=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div><div cla=
ss=3D"gmail_quote"><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex" dir=3D"auto"><br>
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
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--000000000000ee2d81066176051b--
