Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7055.1797638445139073912
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:00:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hKEILxGk;
 spf=pass (domain: gmail.com, ip: 209.85.219.41, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d556c05dso14371626d6.0
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638444; x=1798243244; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T2AzL6/XHQ4nY0ziyilpa/7vjNNhE4c6zl3U6aPsNgw=;
        b=hKEILxGk3f090xXh8vdIJ5haAcVa0nYQctK+ECva0vH6RrQbpYXoHtCs/EWEhIl8yO
         eHq2ZV9ygZwlmBN/SUGBfy2OQX5gLjFQ6j3n9t28Zqtq66i6SRx6URZXBmG9q/5uj+Qc
         mvk6w29YU4tLf3Amw6QUG4UCD1EQJ6yrZWZGFYYpWGZWqJmQlE8FPnj4DeJrlecKKEF5
         BA87npWPmEaALRPVLxhlaEoHrg6RUimudRxl2lySFqheijmBWeOGyZucSq8SLZ9lNx/y
         ZuAsKT0CSNn+o+CBU4H5vmOz7XnHGiq68m3LIY6DLUFBMa6Ds28l0FFstJNy6PZvLonZ
         tC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638444; x=1798243244;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2AzL6/XHQ4nY0ziyilpa/7vjNNhE4c6zl3U6aPsNgw=;
        b=X6RDpFy8NJlvTm/ofLR3xxq84aWMMdu/zV6W5SR4WiclR2EErqNl7L9i58ZiWBkJQM
         Ecia7Or4TD3AJq6rumKOV/+oZvgNuZN7JatfL5zGbRSiP1yZM0GKFRlScZT0wrSnoTrM
         6csUk5DhAVHlYQBzT3Gleh8DZl+JDX+yCBjVrBfW7kMswn1PkSKkRFp64RXecsuCHcNg
         y8MxuFs/gHK1uo5WyO9kR9WQBDh/i6l1kttrUtYEgPLxrV1WaY06Q+ahNoElVIiau7i0
         C+0QxwS3TyvmKarGoRC0rNNEl/nxzQmUI88sm09Na8qh+wDE/IG7tcLsCqprsoGLYKhA
         tU5A==
X-Gm-Message-State: AB4q+uGudfdAnNzYGD29mXrXB5rjrDTRghIY8ylSroOmITS2DWkP2BBN
	OQxHL2miqA3sVgDJM+SZcmcI34C2L3abeiBeeI673oiBSiZKrNSNTK7s
X-Gm-Gg: AZFdTZerRbebw0LPawUZTTFdBE6s5bn2UEBZsAeHUyYyoig7iTYzPqfHF1A7k1cW2pC
	QdonsQGrPK53X7rYA8HSR9qhAVtjVPs6k9hvESYxboUdqDyyC+C9g18fw7x6c9rfe/ShY2gotMC
	b+kfYoxqOvF4+D/w0VgC2gQhs3fhngGPQYUB9KnoCYnkC+an8TDd696Z9KeqxHrfMS0cSz6GWbv
	Et4wOkNqTbuUF1Nr/IvAlONAkjDpmuVuY2UggqDMwKxERMbomIFUF1NYnM7UkcRNGYGRlKNL99S
	lFRJoI0G8Av9InofdK2pNBJJu/qc7AqwGrOr1YXVdckOIghvNqCXoirgjC+cOTrmrn5Gk2JDIZC
	S2qwLYqRB+aZ69rAL4oPID8eNRg4BVLr06cwxJViq+1XHy37HwfavlV0nI6sZ6wR1F2ZyBkckih
	hPOwhRiaXM50vw27EsUYqFkOrBJ3qDpkKGCioS3L3mu5mdZsJpMk0cR4Svo+GL6s6Y/K07U8PgR
	KHUR4lehmDNLuP+8v7ZIyGx0YHmeQHN5APqpN8TpXfhN6yDB276M6f5Fz9kNaNLu4s3FZrdAWbX
	onvUVog1l9d4qbOYLlVPpCGdqBvapIcTgvxDzNZR3+9rKcRmP0usY1dzOiEAdE9eLP1kefmsdQM
	B6n03dsP3NCARcUAGtLL3VRa4F8JqJZSZeOAb7mRHhWvnaS7pACncPRYZhXAVIbKOJNS6s60=
X-Received: by 2002:a05:6214:4a81:b0:923:b3b7:4b76 with SMTP id 6a1803df08f44-924699ed280mr27079566d6.7.1797638443912;
        Fri, 18 Dec 2026 16:00:43 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm513586d6.36.2026.12.18.16.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:00:43 -0800 (PST)
Message-ID: <6b25c92b.bce29d3d.30586.b28c@mx.google.com>
Date: Fri, 18 Dec 2026 16:00:43 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: yurade@cisco.com
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH 1/2] docker-moby: Fix
 CVE-2026-135124
In-Reply-To: <20261209051252.1009576-1-yurade@cisco.com>
References: <20261209051252.1009576-1-yurade@cisco.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:00:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10236

On Tue, 08 Dec 2026 21:12:51 -0800, Yogita Urade wrote:
> Backport the Docker Engine 29.10.1 release-branch changes as three
> patches. Part 1 prepares mounts at a daemon-private staging path
> before moving them to the pinned destination [1]. Part 2 carries
> nested mount-target handling [2]. Part 3 preserves rootless remount
> flags on the staged bind [3].

Thanks for these. Before I can take them on wrynose, though, the newer
stable branches need to be covered too .. we can't have an older release
fixed while a newer one is still exposed. Blacksail's docker (29.7.2 plus
fixes) is affected by all three CVEs in this series, and nothing had been
sent for it.

I've done the blacksail backport myself this time (the four
containerfs_linux.go commits from the 29.x branch, and moby/sys/user
v0.5.1 in the vendor tree), and your wrynose pair is merged along
with it.

For future CVE fixes, please check every active stable branch newer than
the one you're targeting (right now blacksail, then wrynose, then
scarthgap) and either send the fix for those as well, or say in the
patch or cover letter that they are already fixed or not affected.

Bruce
