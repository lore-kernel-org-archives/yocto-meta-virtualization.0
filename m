Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25474.1796010484692869000
 for <meta-virtualization@lists.yoctoproject.org>;
 Sun, 29 Nov 2026 19:48:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Dq+hQvLI;
 spf=pass (domain: gmail.com, ip: 209.85.222.169, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so1060001785a.1
        for <meta-virtualization@lists.yoctoproject.org>; Sun, 29 Nov 2026 19:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796010483; x=1796615283; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=57bKg9697cDL+M6/JWLoNJr0WbjCYp6Ex4/c2MBOseM=;
        b=Dq+hQvLIZsOTBXK28AM6Aj0SJGH8rBDWt2y3WqQC1N5pjxHrniHUwpShvDrWwvf+/A
         J+GOmKuPLeGIHWQOjPyPCh+8ZSKG4AM46QoPVvF9Vs42avhCsOium1OI+ehmPaK3O98v
         AD6luvEU4ikXcf862rXKyrBMVdwKhH7loFLq7jcNNcXEQTLj0QvtqH3l4A4OAqoCAfSC
         1cpYjNpi/VAS59gCoaht2S2qD1LWNZgvUDcySyUX51mAYiVNqKQRlLk5JhYYMqgLTinM
         6T4yMV2nw5PrwSf3gNN3Q3rtAbICoFitnYXL0MYT/XpKXpcBMd1sf1Q4zaKrHmrijLgH
         oLhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010483; x=1796615283;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57bKg9697cDL+M6/JWLoNJr0WbjCYp6Ex4/c2MBOseM=;
        b=1EfWsbgisbaqId+PSiojFiXykwTrP5Il36Ht1UngyjHZE8UqmCxj7hiXsGDp/1ChBi
         2qG66vKM7fy0kwfB47h84sGHK4Kv82B3BJp74hL82F7SayFyzyfujZrw+FdqL3/ofzH/
         urre1Qsc7nnFIcSoku5USUEwmRs4XTa4dKEvRbxNYu2L70153Qy9BN1g78Gh7F4z7tc3
         wpHOqPOfw5FA16p6f3iElOUbh23zqmcPsi/QuBekVPnihXsalunTbeaU+fWS1pdngCj8
         DeYplEyQJx1nb5MEbvaESq7g3enBHa+lFxwDlDbnnKiEe1VMcWc4a9cYm640/C2XZLKI
         8sLg==
X-Gm-Message-State: APuU4Z9iqHotyGo0L7rNHMFpGE+V0N1KtvcWis449/g4i/zB6rhwhrkp
	6IN2tnR0hLuA2nRcRIuD9e0okDr4W6LjTMmgC/ChtLc4KxaJjAWV92lm
X-Gm-Gg: AZFdTZfuIisEMKSiLmVHE2fG9eqgJhpXBr+mJhjhalzIoSx9axJbGZ9M3MD+7hQCZEE
	G4Dxh8j7/EiI8erh4/eXnG7d6OrHtoMe+QRG1kbfk/Vpto5v9BMKG+USZbdqQiFjjlHZNvfoEsc
	6G9ijvW7QkhVCt5TyUUt/lJsofvbLx47CcNJPizrdlk65jr5q6NQIZApRtIEvmVyFHUOH7/WEBS
	D5B/KPmUq160WNhbItqZOA5Xx6qVc8aCQwvDYXfyMoP791WXEUnFvWMwLAf80GsVzZ/MzC7SmmY
	TjGoUkFTORZMfJ25djyqnGm1GNgJTn/Ng3hvURH/hTFckQ4tIIhK16V9ZKIOUn5ljt+PY89EdMh
	M+f4ZT8PQEg52uU2qCVzPi9UjZa6qbcjvT0KAoNBOPoANHh+nAmbCCj7dJ/EO9O7jAfjPRq2L1W
	nxhCxOMbg6UOUU+ZqTgtsXHBbG2SBqwf882DFzNeSNfW3Yc2ABqbybtkhBt+kKhKX1YnCuXytmh
	zoDT+9MrArUdzYBWoCUmBHfnnqA8tPz4uveaEVvV1FEtNqQ+5LbdbbgoN6kdkeZqFqYpbBmPmJP
	lI9nIM/a0XZbkCT0Dg+wOSqCtT6ul9t/81aprHuSj7RQ52kP4KVX7C28bjY1nGb7MgXVAKwje9I
	qfeNjJB+SRPigdgulCcccdvHOV/ue9qpEsvxckIaiySCpOR9w9g==
X-Received: by 2002:a05:620a:628b:b0:948:e2fb:8ffd with SMTP id af79cd13be357-949bac7fb13mr5258763985a.75.1796010483412;
        Sun, 29 Nov 2026 19:48:03 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2463005385a.22.2026.11.29.19.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:48:02 -0800 (PST)
Message-ID: <6b0cf1f2.0f39aca5.1aaa61.41f0@mx.google.com>
Date: Sun, 29 Nov 2026 19:48:02 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][PATCH v2 2/3] container-volatile-fixup: run
 after empty_var_volatile
In-Reply-To: <20261126004756.89781-3-tim.orling@konsulko.com>
References: <20261126004756.89781-1-tim.orling@konsulko.com>
 <20261126004756.89781-3-tim.orling@konsulko.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:48:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10207

merged

Bruce

> image.bbclass inherits rootfs-postcommands with inherit_defer, so its
> "ROOTFS_POSTPROCESS_COMMAND += 'empty_var_volatile'" is added after the
> recipe's own "+= rootfs_fixup_var_volatile". base-files' fstab mounts
> tmpfs on /var/volatile, so empty_var_volatile then deletes the
> volatile/tmp and volatile/log directories the fixup just created,
> leaving /var/log and /var/tmp as dangling symlinks. Multi-layer
> directories: layers then warn:
>
>   OCI: Directory not found in IMAGE_ROOTFS: /var/volatile/log
>   OCI: Directory not found in IMAGE_ROOTFS: /var/volatile/tmp
>
> Use :append so the fixup runs after empty_var_volatile.
>
> To reproduce, build app-container-nginx (OCI_LAYER_MODE = "multi",
> inherits container-volatile-fixup) and check log.do_image_oci for the
> warnings above; ${IMAGE_ROOTFS}/var/volatile is empty.
>
> Tested with the containers-library autobuilder target (aarch64 and
> x86-64).
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  classes/container-volatile-fixup.bbclass | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
