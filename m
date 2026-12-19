Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7410.1797639908667141712
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:25:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X6CfoL+X;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123971d1bso24386666d6.1
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639908; x=1798244708; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qkMtJ4HbUogSYowprjriMnqDvd3fPQGdTSsaM+x1VA=;
        b=X6CfoL+Xb7IEYioxdAtMu1j1LQLdKJL0Y87x4xhhZIOIclnHoXGWO0VxXlCvVlVEUm
         VSNT0a66cXFZZhdjHKfl1ZbIBpPyEx1shlE8hwWjOKKol79aBlJ8RXpDhMPN0YnZUheS
         Pbs2CDhnmWmCiEBldBCClmkyYC0YGjxILgwrdU4CSybB1ce/Up4+a3l6Dmo5Yr0Csv9l
         C2B0/fS+O8qT6vZABp0vGSr6ohF9GQYAG49GI4O4yttQsCBHk9fScI+q5Zdxbb0/X+O6
         mV7XTUuUQoZkXh0ZESyNRX+Q4nqpzhd5ag7XOzlXtBedEAF17CrkhWVjSH48VBEhMIdv
         0S0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639908; x=1798244708;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qkMtJ4HbUogSYowprjriMnqDvd3fPQGdTSsaM+x1VA=;
        b=ER/QF4A+LKN9mV9XQgtqblAHJR+9iXPsrmPdHEc/u+Zca0SFVIVktQyQMLxyvtvsDz
         tcwlWb4CK5f958ZqLoOcKN2uGAt2aHK9i9PmJQHVXsaP72CnqxqHR0ZI9AqVb2EB19Rj
         dqo5MT6qo4yO9FxeYDn0jcrxGkZCfnvJDncgNyJIl8oqNnFzzpa+G8WWB1twPMJQ5H8P
         ocEDha4kysN4q0VnFYBYW9obolePXydihSi7ZvD4Eea9Pj+yuas25hCxRZBXtkco/BwL
         lwmRRS01S1hbLmJGTbgjxeUZKnUs01XbjiS3PoDzr7vpYdmXdBY0TLHgn/gbuNw/24+v
         YWvQ==
X-Gm-Message-State: AB4q+uGhLeQr7LXwryLjJse90++/nEl68kDdzwz/xaC/guOoNM+QltzX
	uSnISGUUrHaGICamQmy+brnzhqwy9ie/d2eKnFb8YAR8JqyFWehcVb3f
X-Gm-Gg: AZFdTZdwCzt1ykuj0weMhY4xIa7hznxvlrTeuDNFVqF/6ryz7Td8jgi+mr0uYBc2J3g
	XI3LhFSeXzb+95eM9mNiFB52dmmGAZHxyFpupEmp+ML0j7AW+DEXZOIFvWdgEwClr4jsFafMB1k
	TgYcUP4xnMbPH3xfXDNZrTbIU/yugmq27L90266ZAf3FSCDTLI3ruRLi0S7E4Ne8Dp2wyXXyfVL
	ustKcKscfPGrbQHiqgyjSw/FWcRtxbAetju/fmHRy9/J9n+f+IyeDUg+mL2jBgivYEi74EEQUwo
	+MTltYxLw6H+38SAyHD0bN5AME5oDHGH6arNqjt0yuMqtXXSpIKpDsUQ4IpJmg+f6GddXsGV1sW
	3osj3nkNkRsHryggtZae+WWPragbrlnPsg55JejslFQ4xCK6lLWaMqRUwchHpSFKyw7Htk2gE+m
	KKZUTTOadTQKSToyOAVbXUgstPayCU6KWhD3O6/RXX9SVqGoNbMtgvsDbqxX6FowDlWjx0WrruO
	qxtMCif+fw/2sX3LptJI681Mwez2AiwgwTlukq9P66q0H7BrSEvmIIhiBJq7c6KSdT2yAywTMbf
	kYYyhiRuathw0foUapFEaBa4X6YMcYDcfAsePvzxQMrv8Y/xs4VQe1Ic2zENSHQCRJ0U69J/9Dg
	0cFANciHHjT4otJRFmi+49c4Q6qD8DPi7it6tDoppXshVIezRWggfWr+bpiTQd6ca83JmnTSGga
	+AYftb8k/PwvxPUbOS
X-Received: by 2002:a05:6214:2429:b0:91c:73c6:2d68 with SMTP id 6a1803df08f44-9246eaf2c6cmr4413296d6.5.1797639907510;
        Fri, 18 Dec 2026 16:25:07 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm1269306d6.0.2026.12.18.16.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:25:06 -0800 (PST)
Message-ID: <6b25cee2.2a8138a3.328424.b88d@mx.google.com>
Date: Fri, 18 Dec 2026 16:25:06 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: richard.purdie@linuxfoundation.org
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization] [PATCH 4/4] bootimg_efixen: Check
 INITRAMFS_IMAGE_BUNDLE for True
In-Reply-To: <20261214231300.48048-4-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
 <20261214231300.48048-4-richard.purdie@linuxfoundation.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:25:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10244

merged

Bruce

On Mon, 14 Dec 2026 23:12:54 +0000, Richard Purdie wrote:
> INITRAMFS_IMAGE_BUNDLE is now a boolean in OE-Core so use the correct
> string value that get_bitbake_var would return.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org
