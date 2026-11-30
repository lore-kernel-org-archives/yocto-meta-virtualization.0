Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25163.1796009046310926107
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:24:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RiIMwll6;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921342fae7eso103477186d6.3
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009045; x=1796613845; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYsfPdK0mptKFEiIkwusuRlIGERUuaGQO5jluqiNZQI=;
        b=RiIMwll6UQY9hCWGpe9HnXLs+xoRdOvm+6kXMK+tFn2ZQpwVppCd27DrSYXnZtzPXE
         UqoyCwZvuMFYdUlQzbds++wKmWXPcPKCC5thbBCUaZXxMcnEMuk1EmUXGr33SRybY9Zz
         L2DwR7nYR59q/srAODMIsXiDdzcpuL7Hk0OyN3nEHTiYYmipCfTK1ggFD9PN13LUViqw
         nADnPB1O/RklCZEUgvWNCU1FnlUfyMfkWu3/pBrZyNNmke/DRDGECkejLQA2BHqLgQOz
         99yY4qlBbUW/fusFJ2PCXi14haYEl0nnsBXnkqSElleFz35YofeAxnip0qgxdVe5W+/s
         BwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009045; x=1796613845;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYsfPdK0mptKFEiIkwusuRlIGERUuaGQO5jluqiNZQI=;
        b=OU8jvCdAd/1OaDP/vAUrOfIBRAW4GtvFTvWSHOjWa9FF7i51k+d68XMeEmCapYZVRb
         oPI+z9YpUhEgmuWjGewpkssqQWux5B4suzdLjaU5MaldMD8jTV1oIoSJPE9k6gkdB7c8
         LBMsu/L9lEDFFNve2TbRuw3mpTf2WC9/Maeyft61eAReoFRfvNauqeffSiyR2Os24wJY
         pvjrGV1L3h9liGQS5jpOTLI0BLjaW/fSej7UiAVLtn2I7F5Y58+MokbjRhUDn+JkhnqK
         e3NKkNg14VknEQ+997+ZEQi3d7GG5nWj/JjDuetYa6J2VgtOYNW8GsOicOG7FIMx1FLM
         2v3w==
X-Gm-Message-State: APuU4Z8ljh2K8oLhaohAXa8RLFXi0mBL9gsHKE4qN2wrZbRfbechrIZa
	M6xrwEctPtV5VdONSRjYONFeCibMY79Gyn4ijYmZjWekpMouAAoNEAEbLZwLcK62uj4=
X-Gm-Gg: AZFdTZcJxfIbJK+Mf1pwj3wjojq+x4+yDiPSiBuY0mFMlzeTAVT2pejtqTsLorC9Cv5
	VO/IyR/QqtE2dSMf+Cro8NP3xUGVxxmVwNspWbZuTPd7g3rKk6XEzT01iPlBaUdZYAU3aDerFC4
	DqECmu2djzIBFLBEg/ME1dKxxaviC4K4pGU+HHEMjSiU19ARNL85B40PPhDS7KjMexPY8Bv1Prt
	xS5exxjlMpT6fUy/lp60/3dyRMpFWsuvGNRJ+vn6BYJe4OUxDCSnOZeffl21rQz+lXwn1UQC08M
	4Scbx1n9LTNKI+miMlzDSF5XHTyX3QJ7ydZt2sPUYFckVci8Du6ZOvi7isqtOJW8SMFDPSXTfNv
	dFEZ0/354/e4KNaHNspkJuUSlp8f+xM4QXglj8lMQxu8eZUa8hNPSZapRs9y7xMbxOnEX9b1VYb
	DH9s9SI7WjKjN2b+wPmRIJKFXijLfze+CE6AJq0CndC+3pCaH7YLT1RTKYTn6DD60pDWjchMtNw
	jtvxcCGnWUh4AoXg7zJmBSFmhg9E6el/IY6OnfiXFvefQiGLx+AdxQkxJkhFWT+OoyH4Yj8qyUp
	M0eAE2vxP7lJWXc3c2W/A++p4ghlnY2lT8FLqUmea+S29limFligKVpzO/xvNEO/XKe2DQTwz53
	IUbULykScr6YcGdqQGdRuyPtvWdiU6Q5ASGwQeduhG9iSFpmVQ8JpSdkPZJikzhmwgXYomPbb
X-Received: by 2002:a05:6214:dc7:b0:921:38d7:3aee with SMTP id 6a1803df08f44-92138d73c1cmr620781766d6.28.1796009045107;
        Sun, 29 Nov 2026 19:24:05 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921787f6847sm143417486d6.30.2026.11.29.19.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:04 -0800 (PST)
Message-ID: <6b0cec54.9583f403.1e4299.67b4@mx.google.com>
Date: Sun, 29 Nov 2026 19:24:04 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH v2 1/2] xen-rpi-u-boot-scr: fix UNPACKDIR
In-Reply-To: <20261125225836.83743-1-tim.orling@konsulko.com>
References: <20261125225836.83743-1-tim.orling@konsulko.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:24:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10202

> Since oe-core:
> 46480a5e66 "insane/do_qa_unpack: add checks that ensure S is set correctly"
> S = "${UNPACKDIR}" is needed.

merged.

That check went into oe-core in June 2025, so this recipe has been
failing do_unpack on master since then and nobody noticed. Are you
actually using it, i.e. booting Xen on an rpi4 ? If no one is, I'm
inclined to drop it rather than keep fixing it on oe-core changes.

Bruce
