Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7374.1797639907350643025
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:25:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vy54fvpB;
 spf=pass (domain: gmail.com, ip: 209.85.222.179, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-951589aea94so53765785a.3
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639906; x=1798244706; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sowl61Q77BH9L7/6zZd9Tmtpq6aF6sT2rs0dX0AsPA4=;
        b=vy54fvpBHjZyiwjH2ZG7z1wYbtzy7VlRDMKPFcbkSMg7iG6EIO6n7Od5ZFZljwT6Kq
         be0rQii6uKW0j80gKj9IxGCEfF0tvamrd1QKhiykzPadZPUtOfg3yx4VFjVOFlVLmBHG
         uHK70hIOIcpjXdk6/eM58KzyTqNW3M7emQ/lDPMWMlbg12ereCRKIi0tDafxBNqU80v1
         3+zJx05M9o0QqZ8SjB2kM3SYZoTWSszY6vHlTlLmMsG0xwxx4k38OVGfRu005pSkdXpR
         8LYKE+YuXCn3IYWYMX1uTTvKaO1RcxcJOGK7g1rl4qtgr9W/eIEyOoEQuJPtHBqGfrmY
         UJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639906; x=1798244706;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sowl61Q77BH9L7/6zZd9Tmtpq6aF6sT2rs0dX0AsPA4=;
        b=w2MryU//Tbi62bMlbtcV7gGDnRJ6mB75eHPXL2pRHPn9SlnERXofE78tsAh1AJotML
         lq9oqh2rgic6HGhOlUjURI1PEaHcoq1tVxwrKDg4lPKUjm1Wp7AEIioPF2kD+8QLj/3j
         8Z2K0JoNUnGI1lc6ucsLZ6rYkB2UmZCKfw/fbzl3wC+carioQD0i8OyWRhfAICmpgXv3
         JOD6pqy2NPgJS9We0lemNGjJUykKGSzEz03wWuXKn/VZgcjeKV6wThwbwVhb83AiRehx
         x5VK192Gxn1GWK9ogoCTo8bOB1Jwt9MBIbUgr8eYSdJ06I/LTbKDjXyVEcZTx0Hw063r
         QjAQ==
X-Gm-Message-State: AB4q+uHqBjEd0k2UEq7lQcVdDs8XhoAW7WtAfkbzSV3kUF/baZHqv7Yn
	M6TMhdjYh/hAgznu5W7Z+23l0a5FlhxBgaSkAkz2Hn3bAfy1b5MSARcT+gO1DrXp
X-Gm-Gg: AZFdTZfRnUykg19sD+1SvQcPyN9YJ1xjuS3LBu7SOcyMmndsd3qk2uOq/alLP/ZrpNd
	T232XVFCqHm8+huHcgGrEvnb1l/kuLiqSn1ua8pIiljf+rKN97XIzddq9BVeg9tq2fAvWp7TUbn
	PluSnULySnsO6CLNqckfk9I3gpTMKaKLDY9UbHk3cAVQSWVWUTHsb7XQZ083K7aIUtBdc6f2WVI
	a0D781LnFfxWWbLN5ZLN1GmjHHhxsEUyyW0oHvbGh7Syo5b+uGIbUIT9f5nD2MVdBIDZHXOcFIR
	Me4JIxTjLRkBgnsRtc3ZLGXYMI5pbGJb9yaqFXV53D22gAXsT9TKhqKBYnIrBD0qTsLNvy2AEiR
	KvTIGWSXvfOBmrVkgdKoVVJsjnD9876wLhn78jSu2bH8RruHBVexflXu391KuAg4uRWt/gfoVwQ
	0bnDXZ47lRWfO9XoOmazXWhZUwBc/gJ92BzSBnYb3mbpXNI2L1xk/f5Ds7oJZAv8uV8y7qX/l75
	xwU18oaZZHVeIY1y866ksoOJZnr1IhpWYuko85I/0u1C0UL7gKLOfHasFy1BQyaTMabB0Ndr8g0
	XdqZT/MnK+28swxGSoJmWJ2AM0y+CXTxikghURuua/szAqns/KePHlfAxyZvTPEcpP5ZLMGOw7A
	FhIc+YVSsOcdRH3MtMp5DvQChGyWX4kqwfamsebf85he7YxcTqeInJY+iNeGU41gZz5QXzDI=
X-Received: by 2002:a05:6214:629:b0:921:d305:b4ec with SMTP id 6a1803df08f44-9246edb9285mr4157246d6.51.1797639906209;
        Fri, 18 Dec 2026 16:25:06 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef23208sm951336d6.24.2026.12.18.16.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:25:05 -0800 (PST)
Message-ID: <6b25cee1.093ffd55.114ee7.4975@mx.google.com>
Date: Fri, 18 Dec 2026 16:25:05 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: richard.purdie@linuxfoundation.org
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization] [PATCH 3/4] docker: Use a boolean for
 DOCKER_UNIFIED_PACKAGE
In-Reply-To: <20261214231300.48048-3-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
 <20261214231300.48048-3-richard.purdie@linuxfoundation.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:25:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10243

merged

Bruce

On Mon, 14 Dec 2026 23:12:53 +0000, Richard Purdie wrote:
> Convert DOCKER_UNIFIED_PACKAGE to use a true boolean type since "True" would
> be converted by bitbake automatically and fails in a contain().
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org
