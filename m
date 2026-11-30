Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24845.1796006512415575274
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 18:41:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Dn6NDQ7G;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d82so1039174985a.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 18:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006511; x=1796611311; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r/TJ4A33TUvWKj2iYB4p735GYjoCNzOFLMLZvZcbMV0=;
        b=Dn6NDQ7GKBKqh3qd2SQ1IzfA8dfMdJtvvp9SNlGby9VDtdqxlx2kUKF+6kuQwcOfxO
         csOtigWIcLAeRDbhzDF/OmAWBC2TBYKJdzeWvcJYbeLDgGOG/ZYHKxHFOILSYIH7yKcD
         RSMfLYNJFdBAOFSDMSxv44m69oAz+JDQmHMxygTaA/iqyC2GYgZFvitJxqgoBggz3yj8
         JBbKQRA6ep7pCfkrvn5axkxD/DyBi1Z7162Uu2MV0wGIqp+YgZcnerk3yEuKigOoHHLk
         70uJlYm2wRjuLKoqfBp/2YghdxAYZtqDjzkyZbC5/q1GLKaWNpmNETDmAwtg1Jljpxkh
         sIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006511; x=1796611311;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/TJ4A33TUvWKj2iYB4p735GYjoCNzOFLMLZvZcbMV0=;
        b=kGANX5Eevl6zPIWLEEkkD0pBQsq/Z8HE+DyH0DOjB2JKHeq2XxfzAnPVx1T7I47wVV
         gawBAWdbHxRgZZ5hTdWN9wntOYpvzJMpe4/x3vbJPsGJJrmhzAU7GvPanMwTpXTX7gLZ
         dgKaeb20mAV2gHWTje5fKnMYjC0t+lrgPqYL5XkuIgRXFNwhDlMXk8N/V10zHLxAutyk
         zwj79ijirqYj2Q5LO0XyrFh96y3+mWOo8RVAXmvNDTYUtZSG25olq+6Cc7S1qtcnugFu
         TD0v7oKhTBFPub/YdAnOHEKeifbhgd6s2aKDFgiAbOL/iZeXlktHbzglz2dLpd4dpx6h
         5e3A==
X-Gm-Message-State: APuU4Z+qjxwZNIEZzZcIiYQCar7wbyNniRhAbnY6R78oGrxZvMPRVWus
	g7u4F1Dy/H86G8qPwvzF+w7YsAng0xHXzTbkjNFyrFbDwHeWUEtlzg8Z
X-Gm-Gg: AZFdTZeJULMwSsuKt3mt7cMo6paJVWyj3iEprOsVxGfk7AynwsG2qEQim7yYKxPhNOt
	PnohPJiP6gvI9sCeXUx/rRKgqHaGR2UPY3TG2Wy7AZoPRHAXp6cXE5ma1LvaQ+7mXrK2YIyTT29
	QnVqHqcTTA6p38QF9Unb9575zTaGegii8dKQmi+BvpQQFkYFc89ehDpqLSRTBfK9dU1Gxkpmdfq
	DAfScQcna9GMRAgXoj/SIg1yo5G73qUmd4gX1Ybvg1HLbWI7QFXPiPFKgHT1PST6CIyeo45qIdl
	UJTbGZ2b5jWFkXtYyoCrbUPetkWpR/dOlxWnnfHiqltPSx3ZCeSyacU5KnhJcxws+w5x3yn45zA
	oAz952XuXiCC2XW9Hx2T+maySrjTwUyGX+aAj21xTkW9HmypYEal66zSOTc8ocVNbk/hI4H9szZ
	3pQfhQo8lJ+hKY/vLzlbS+Wxn0V4CtzW6rXDoa/cwDIwcdy7+srmr0HeOmdGY+tVfm6LjqkwyPU
	ntU4Ht8qXvqVx719nsbgoRV9FBXFZO2mp9nFbfCkhL6TQjen5H4Pnnj0dYTt6nhSOMt02b8uXdZ
	Gk6nakte41D+YmLuW4BZOhFip0Kq1aHwbotsx8Eosi+W2L5j1hrDcnCw7Gj8KUkglvedMsJEVj3
	utKAdVO5cy9dD7kT9l/goEqNfLJy7fW6e7T2qQUmTnveGaXEnKg==
X-Received: by 2002:a05:620a:414c:b0:949:ba12:58e3 with SMTP id af79cd13be357-949bab383e5mr5834219685a.80.1796006510998;
        Sun, 29 Nov 2026 18:41:50 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1204018385a.32.2026.11.29.18.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:41:50 -0800 (PST)
Message-ID: <6b0ce26e.88724709.3ba65c.e242@mx.google.com>
Date: Sun, 29 Nov 2026 18:41:50 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Deepak Rathore <deeratho@cisco.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH 1/3] docker-moby: fix CVE-2026-17106
In-Reply-To: <20261125090033.2807645-1-deeratho@cisco.com>
References: <20261125090033.2807645-1-deeratho@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 02:41:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10197

> Vendor go-archive v0.3.3 to fix archive extraction path traversal and
> preserve valid archive handling. Apply the upstream path-resolution
> correction so symlinks are resolved before parent traversal. Adapt the
> archive option setup for the target source tree.

I've merged the series to wrynose, but this one needs a follow up.

Moving go-archive from v0.2.0 to v0.3.3 is about 100 upstream commits,
including the os.Root rewrite of tar extraction and the regressions it
caused that were fixed in v0.3.1 - v0.3.3. That's well past what we
normally take on a stable branch. I looked, and the fix doesn't
backport to v0.2.0 on its own, and upstream only ever fixed it by moving
docker to v0.3.x .. so I'm taking it.

> +Backport Changes:
> +- Replace the complete vendored go-archive directory with v0.3.3 because
> +  the target source starts from v0.2.0.

What testing was done with this on wrynose ? Image pulls and loads,
docker cp in and out of a container, and anything with hardlinks or
device nodes in the layers would be the things I'd worry about.

In the future, something like this needs to be clearly stated in the
series itself. A note in the commit message (or a cover letter) saying
the dependency is being moved across minor versions, why a smaller
backport isn't possible, and how it was tested. As it was, it was only
visible in the backport notes of the embedded patch.

Bruce
