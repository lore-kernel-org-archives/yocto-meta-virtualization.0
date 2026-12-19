Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7856.1797641774066597185
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NeSRs+ul;
 spf=pass (domain: gmail.com, ip: 209.85.160.179, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-53644b28706so29493091cf.3
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641773; x=1798246573; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rYmPpV1GNhsFGm2R2ZPsx6rDT+DE+294UkQ3laUM2R0=;
        b=NeSRs+ulv39TqV6FgDzpf8DHsd8PVVIFahHZshtCWZyh2hO/JiLoWBh5EEZ5XlWnsL
         TBc86ti5/siQ7qSAxdkdecX//JzrQsmCqnrDMIarSGmeTl639lKZME7IHoXzOhv+B2FA
         VG5d4KG2DI+R+UX5UrTkLX8kKbSq3smVrp9mG8lO/hUcQAmBhIrbVoevmrigcrsuJmpL
         tgzh185nNQwfO83GBsPaauoSJSPOFniWdVcEanHHmAx35KeLgiUWQR8iw+CUr5g/pgYd
         7fn9kWlawBxM+L4ziNovaCBIVY9OGAjVKxskYnZ/kM7sWBeRsIfuq/qGhKNlZJ1uqfQW
         eKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641773; x=1798246573;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYmPpV1GNhsFGm2R2ZPsx6rDT+DE+294UkQ3laUM2R0=;
        b=T5UOfpwfl7ode/9SsyzAX9N3m4pdw4iEK93pmZ9TdDfRLDIC1SWjuEFBQkZmxrD3mn
         OeXUvLAs8kVrJx3hmfHRQZoE2DPtqVqC0qio3NI8D18AFHkQAkc/72e18cRRwznLGHz9
         U2T+2xBCy7k8m5FNbLQHJu7g5IsI+TCpypFYb9KbaThIyEEkLTZUaStyLLNFcLpMEi9O
         ZnYYFJmuSkgxcktTSTIg9hQmhMaOVsD81YlcnUb2QTXgm2H9h5GuA+LH9DnFlKD1aH1S
         ZbmsbxKUUACGpF3Kc00BLCrz21PWAVSiulc3dW28NtGd775zp+9CRxFVtkZwD8Ot8XAo
         nygA==
X-Gm-Message-State: AB4q+uH/dIJblTZxV7nVyFKrm12zidMlhUl9zBRC8UdMT/j7lUVKbvK0
	8gTUDb69VXk8TEGdi1j9CQ8pFH8phVXfpPDeoikcq5Guijgr/NQL3As8
X-Gm-Gg: AZFdTZeJrQVUna4Y7/pwz/POGER6WqKwYOgt4t/3XY5OHLcM4Zdkby7HvCZ0ZzlHO9c
	WWwj0aYQsawkdR132h95IoAb5OkybjhzGRGCCKPCJvPyHktjPgxgae8dKisCq6vNCrEJcNfGxx8
	h7ljGV+RJXuf6ezQeVuR9JBJ8bcCDXPtga8ttFvD36/VnMckDkeytZWRGvRX3dM2WOGtSuo4LG3
	4nl/uWvE2yaCxwAdvnV/cn4ReG0/l4GFwpi2dNnalNWQouMA93qHzeX/sh8+PD4Hj91kn1+VxQm
	rZelQZaPfkVpvb+BNuqfY30KSHCf1akDNHLqrdPBH7OYuaXqqeSEgMrhKGp/BXueiYWgON6USx3
	VEUDBW91qsnSU0rr8Jh2GdQxGnwd7EWp9M+ss9eqBE8VxF7sxW7Ww5c9pS/YOt0Pq8g8eLQ9YtX
	Au0VsRiJzvtNKIA2DhaY/Te/Bow5v3v9hscz2dFvXT/BmgadkAbk/z1b4tQ1xI4mRSGWjtWlQWM
	eEhGMtSULpCkl7Ing/YeHYugJanimeBxuz30DG2OM+SAPIyRJxIJ0OZ0R3ykOSD9VwVsm004/YY
	8qneLF+cGCQt9PyRbfH0SdxX2kFP3RPW2nOu1g897h/dR8MlnpoXWJi2UP3DkRoidShAwWEEPJx
	rWMprYHQBl8Jfq8ZNbNZhFbI9fsFUMtoFhsJbdFFg/NgdHIae4kdgwFfqzMeeRvaBMovALI8=
X-Received: by 2002:ac8:444d:0:b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5606a6420a2mr3985731cf.70.1797641772937;
        Fri, 18 Dec 2026 16:56:12 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6988fasm2222501cf.28.2026.12.18.16.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:56:12 -0800 (PST)
Message-ID: <6b25d62c.d49f74f3.399fc.092d@mx.google.com>
Date: Fri, 18 Dec 2026 16:56:12 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: hfranco@baylibre.com
Cc: meta-virtualization@lists.yoctoproject.org, rnunez@baylibre.com
Subject: Re: [meta-virtualization][PATCH v2] xen: add initial riscv64 support
In-Reply-To: <20261130151413.976786-1-hfranco@baylibre.com>
References: <20261130151413.976786-1-hfranco@baylibre.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:56:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10246

merged

Bruce

On Mon, 30 Nov 2026 12:12:28 -0300, Hiago De Franco wrote:
> Add riscv64 to the Xen architecture mapping and allow the Xen hypervisor
> recipe to build for it.
>
> Xen sets its own -march and -mabi flags for RISC-V, so clear TUNE_CCARGS
> for riscv64 in the same way as is already done for aarch64.
>
> The Xen tools do not support riscv64 yet, so skip the xen-tools deploy
> dependencies on that architecture.
>
> Add a qemuriscv64 section to the Xen build and boot documentation.
>
> Tested-by: Ronaldo Nunez <rnunez@baylibre.com>
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
