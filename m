Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24846.1796006514663355867
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 18:41:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iAgjxmMK;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213fddb596so65257866d6.2
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 18:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796006513; x=1796611313; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9pzVTWUOUQ6vlMBHyYq0Ql/TFVLt6mMH3wb/rDqu9c=;
        b=iAgjxmMKiAoUWpvN+K/dbkTl3twy5tHKrXArSfNhjAwWusnH73hfqydh40at6OWM9C
         DNBMXvzfRh/aBzPeQ/eqHYU2H3AELaFB/pXV211pa8DvVIfS+WEqi1jV3gt+wyEhIb6r
         5k5lFST8E02qvV5px0hQq4oTuxWe08q9Xy3QbBKtkQW1q62/EJFYL2b5yKadhwT8/cS3
         tSHRBU9sQZdZHBSMPKYE5F/DQoL4CrOfZ8WFpz33bEJsgeI5+9cPKHKde4FiI+wf2dka
         akdPrBXUwGuyJLjFnRox/yZ2itqk7Y7sXc+zJnGLLpyaQe5S7dVPt4PaBYqQ9dnVysf2
         YdFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796006513; x=1796611313;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9pzVTWUOUQ6vlMBHyYq0Ql/TFVLt6mMH3wb/rDqu9c=;
        b=mzDxdODVuCL0hOdoag9iaYo3ZrIT1LLx2ccdJVOZY6OzRUUCdx5eYg2E0Bmq3WucKY
         M/rHnKXIzAWvEeBqisrgY0pmjv6c1aCHgz9lxj6149484AwQQxPnXF/JgLWZxLSEe53T
         G3QqSx6J9UGdVmCjCN0S7ExXtXyfIE5uxFwWZfvzkCmGV4oIpKxWzADMzjMm63NLoX9B
         nnyRAzxHuSDNse4WrRQc01l84ATbqPOW/R1Rwk+Q5r+vQjNDVsIhp4ZbBPCmT5uLtWDG
         CschrlaXBVkI8/d8SflmJaTIufctU2YbQ8V8/5GJ2bka15nRs7DIOpg1TgODUEj+R+X3
         /L7g==
X-Gm-Message-State: APuU4Z+ogbxRk2mYTDLf0Pv7KmwQA+U1SnLDzt9txvfEOT0YTjJy2Oqg
	c4vfRcE3vcRArKuBRdanpD2E40JvXuFC1MVvXySyDmPLqdUTvwTVKGjy
X-Gm-Gg: AZFdTZdCRHPNL2PMnFQ2qi8kBUsrF/DKqPHrPH0WpKWzWZj9/kbOEvS41bWfuGXxP5m
	84m0EAwci81DgK6eCTRZkXS2QOtUGFe+1E0mN7GdSo/6csyvtVPFnWxfTXPsk/UIIOAxYNKCCWn
	OmoGYEjdpMnLDXG+9vjr0+UFQcVzoHAtZ6CifUEHUXsatoedf3OUaOIqCn7hW5w8hxjWJVNPVBt
	axM6lkSk/LBfbKFYUaL2coab3SGz3bYBLU3wdTZQRfS1fTQTMLE0VBTNmXbOZiZJytedaV6A1f0
	B2d5WJ4fIHQ6Ak5T4MH84VlUNmpZjCDm7BmmQZfISPYNBZ9+I57rGUeg11pStuDqGttW8o96naB
	CKa+VIz3ZsO3xtz/GneAkKytDvLTZyEtUjjfxNspb3wsMzg+7czKB0H7OAJFjCoh3b+EKzKCMuj
	ROu7zSzlEaXexbyvyauvVDyXAdz4V6K2J5u6k6lqBio5jNViy1likQVE91ZihMcHUYehT1XZiTi
	0jR1lPzc53Vzc36fNZ8HvnWjbg6Am1+z2L9wvWjP4t0/floaB20CGpdKgryPYt4kf8BxXTXb5qZ
	//XZS6l60Ca1dtUnuP/M2OBjD9cICfOCMAbU/FhojkCLbtg/4dWgXUSNDAUUuOYm0ptFGBvABR0
	em1cX4Ea4rIPGoe/Y6r3dLwNAzDYQZBhB2rSj3WLI8yqPoVF/Jw==
X-Received: by 2002:a05:620a:8089:b0:949:6d95:f62b with SMTP id af79cd13be357-949ba9e753cmr5495216285a.31.1796006513358;
        Sun, 29 Nov 2026 18:41:53 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb41c105sm2460342385a.39.2026.11.29.18.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:41:52 -0800 (PST)
Message-ID: <6b0ce270.bfc8419a.16c417.1a55@mx.google.com>
Date: Sun, 29 Nov 2026 18:41:52 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Deepak Rathore <deeratho@cisco.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH 3/3] docker-moby: fix
 CVE-2026-115539
In-Reply-To: <20261125090033.2807645-3-deeratho@cisco.com>
References: <20261125090033.2807645-1-deeratho@cisco.com>
 <20261125090033.2807645-3-deeratho@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 02:42:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10199

merged

Bruce

> From: Deepak Rathore <deeratho@cisco.com>
>
> Backport the upstream SwarmKit fix for CVE-2026-115539 into Moby's
> vendored source. The fix preserves forwarded client identity across
> manager hops and rejects requests that were already forwarded. The
> upstream fix and public advisory are referenced in [1] and [2].
>
> [1] https://github.com/moby/swarmkit/commit/277b683581ba7fdc38427ceed8d9e19=
34aa2c52c
> [2] https://github.com/moby/swarmkit/security/advisories/GHSA-628g-hv7f-pgjc
>
> Signed-off-by: Deepak Rathore <deeratho@cisco.com>
> ---
>  recipes-containers/docker/docker-moby_git.bb  |  1 +
>  .../docker/files/CVE-2026-115539.patch        | 89 +++++++++++++++++++
>  2 files changed, 90 insertions(+)
>  create mode 100644 recipes-containers/docker/files/CVE-2026-115539.patch
>
