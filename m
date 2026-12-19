Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7057.1797638447583722315
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:00:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kRu3XvIT;
 spf=pass (domain: gmail.com, ip: 209.85.222.175, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949dcf80821so247334985a.0
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638447; x=1798243247; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eLBmR/jW8eYB0brXs11CHxaRdcXUA/YAY3aNYCz9VjY=;
        b=kRu3XvITsK5XZy+NRYAKSQQ9greh8fHzOUGPlhqFxazi/iKUOIVuwjVNJblu1BSNVz
         oiVuepLIhJqLC/t3wImG7YPVVjNt7MPE4s+Maeas515bfZ3JsYk++10YOUMPqcZeMQkx
         IVXgYBRlgSIdMiC2e1Ps07giUQsRhcAsPe04Lhct33LvGYUr8RwYIgMTmgPgFnGjckoM
         jDpAsMoPUzYPmby2J3B66stPqG8mV8aU2qWD7CgR882iE+L3AK9FCRA42+NxWLn6jCvb
         C80fbY5mIFCrMe6p82qbwkW9XVdfOTskbx576JoiSUpOOSivJ4cfMqVcPus9NNTwc4Et
         ohCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638447; x=1798243247;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eLBmR/jW8eYB0brXs11CHxaRdcXUA/YAY3aNYCz9VjY=;
        b=fRQTjKY2YD6dY2BnMaDbrpCOmny8PYsC5D+ie5urSNCkcf1z7mI9NyXmOpKTrdkbJA
         e3vI6LPkcMOCtbKuriB3iCRruCn8ywHjqtQF2nys3jlsABNY322QCKjmBvnFZ6W97LeO
         H8W4yNRktE7ykpeiZoSZerdWFfv+WvGLBzcDeKPUnhCstQixuyvFPQfEue/TcnUMGrS8
         BHfUbg87QJqKq1h8wc48qZuU7dbK6fvxjlEEWRpV0PYhOvQmNyl9aENqgzs5M57fVMPG
         LxU1Hp4COLKMVPsMk40L3hG1GOg5oynzh/ALl7jvYkdcZV46gLtK67Fi8Fk0x9V7Uf1w
         DM1w==
X-Gm-Message-State: AB4q+uGjxUlB9zc3vX9a+LPBuVlbinRxbZzIOKB6FlW9pM15AhVH+Hti
	zC54pAF5OxGhSBj0VR5JOlexxat+RfdpCwf94d4TUg5b1G5y+imwVMJ5
X-Gm-Gg: AZFdTZeWaVe02Im4Db05A7oAELo2GjZC1rkwUwLGcKbKhqQISE+/NA7LHk1Iyf1zXIq
	Leln9h7vbEvxihw8cd+jNRVsWfNEKeM93d0W7E2iUzUOWeU+aiDWNDb8tjF8qfTQddFyqNDIgyc
	CoWpvcUyuApjN/PIq4U8dWDtLlvT5QJMqb1yn7d45mxfvuD9+qxO6cCGVmTVYyy4SuwlMH9vTH2
	i+YGOPX1XGIiCe0fSG60pYTyfoTcPP5vpQBfHMfN/Mq+PLNqyvikD2sAORvtEkFw6R/oE+ciPBv
	/23kYJFErCfnTcBaS6GmxMXL5lqYmUa4Os8uiQV0STGyEBFlxFYTotZ5CjGjQ1px/6QEtF1MSxZ
	fmpXs3FkyK6GvN4MoGZzUgfKovR3WfaD3EPUCTRULemmjg6j9usq4wcA55QmQ47DUBLoElNhkhw
	Sv0j96mVKYVogssiDUhF+LTqJ6inkbNnTEZ4774ZS8ijEw6bGy/IqOyKkzIDkSMLOr3S+b0EEMj
	Yv7X2+zbyPwPtS2oqVYkC2QzxdtNagi6DfEkFonHVYxComhx2CYGuqaDHwVDfgGGdf9SBxgj5jU
	rdp95k/mZfqCMlNA13rCMKfomWcpYKKQZjG576XwT+CKpkVSlXLE1pIV4e5BdLcURyZk7p93he6
	Pke2OgLtSi3qvljQvjpiCfBNI68rqwXDF/eAHl917ADveLYtRkT+PeQFNo7AW9TxKt4gRg7A=
X-Received: by 2002:a05:620a:4005:b0:94c:b159:dd2c with SMTP id af79cd13be357-951df239c05mr28677385a.81.1797638446319;
        Fri, 18 Dec 2026 16:00:46 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4ca00sm9193985a.12.2026.12.18.16.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:00:45 -0800 (PST)
Message-ID: <6b25c92d.ced8aaa0.227d74.3dab@mx.google.com>
Date: Fri, 18 Dec 2026 16:00:45 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: daiane.angolini@oss.qualcomm.com
Cc: meta-virtualization@lists.yoctoproject.org, aleksey.vasilenko@gmail.com
Subject: Re: [meta-virtualization][wrynose][PATCH] containerd: add -modcacherw
 to GO_BUILD_FLAGS
In-Reply-To: <20261209192508.9789-1-daiane.angolini@oss.qualcomm.com>
References: <20261209192508.9789-1-daiane.angolini@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:00:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10238

merged

Bruce

On Wed, 09 Dec 2026 16:25:07 -0300, Daiane Angolini wrote:
> From: Aleksey Vasilenko <aleksey.vasilenko@gmail.com>
>
> Because containerd overrides do_compile, it misses the standard
> -modcacherw flag from go-mod.bbclass. This leaves read-only files
> in the build directory, causing permission errors during cleanup
> tasks like rm_work.
>
> Explicitly add the flag to GO_BUILD_FLAGS to fix this.
>
> Signed-off-by: krant <aleksey.vasilenko@gmail.com>
> Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
> (cherry picked from commit 44bd102560b829a91fb1d0223ce3cf5200d5f44a)
> Signed-off-by: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
> ---
>  recipes-containers/containerd/containerd_git.bb | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/recipes-containers/containerd/containerd_git.bb b/recipes-cont=
ainers/containerd/containerd_git.bb
> index 7bee0584..43177c2e 100644
> --- a/recipes-containers/containerd/containerd_git.bb
> +++ b/recipes-containers/containerd/containerd_git.bb
> @@ -58,7 +58,7 @@ do_compile() {
>      # cannot find package runtime/cgo (using -importcfg)
>      #        ... recipe-sysroot-native/usr/lib/aarch64-poky-linux/go/pkg/t=
ool/linux_amd64/link:
>      #        cannot open file : open : no such file or directory
> -    export GO_BUILD_FLAGS=3D"-trimpath -a -pkgdir dontusecurrentpkgs"
> +    export GO_BUILD_FLAGS=3D"-trimpath -a -pkgdir dontusecurrentpkgs -modc=
acherw"
>      # As of v2.2.0+ the GO11MODULE setting breaks the build (linking error=
s). It doesn't
>      # seem necessary anymore. Leaving it here for now as a breakcrumb if o=
ther errors pop
>      # up
> --=20
> 2.53.0
>
