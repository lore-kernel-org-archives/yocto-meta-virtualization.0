Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7373.1797639906017141128
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:25:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Y2L0nXoN;
 spf=pass (domain: gmail.com, ip: 209.85.160.176, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560479d5bbfso25057631cf.2
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639905; x=1798244705; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Au0WbTl4eu3XwEAlht28IxneFggypG7aG/ujoOHhNFQ=;
        b=Y2L0nXoNTLThkBYp/0BIEjXCGdlphANkgRdZJqMTrQf9UsmdZiSgphuZKiM2WMui2P
         ALELRlzQBnm/Xbqmw42yMjXZlq/L0SJdaZjoaxriLlDiTMWjVfZKb1eIG0J37l3k2Mqn
         3YFxLj+b9zWmx5nnq7apS9B888UH3YC2hClXhVqMbt186kHHGNryKNFbTTEEYeAOMx56
         hX2lkrI4lvbQ9LKfe8G5/vng8FICGW/TvG3WFtZX8l7NGm7qG14L01RCDb+FrE+xomQZ
         OzJwR9m8gJ7lqpC3IsnsLPpoxzSYvodzt5PaTi+AUNg7qmwA2CxPj1ZqgPFbv1dHtxUo
         K+MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639905; x=1798244705;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Au0WbTl4eu3XwEAlht28IxneFggypG7aG/ujoOHhNFQ=;
        b=Hc+ClboP7HaskosdYrw3/yQ53ZwF0SkV0byhVT2JdpSu1OmZlSvtntSoRd2we/Hebo
         YJOkZUJ1m9DJd6OKZ1vreMkfkdSFNHw2OFvSiVvPt3P8pl4pTRHZI9rkWyS+uI3Z+MLY
         15jpPBBAHYepfqcGGwLtidB6CDqW3SrLBimQ6OpKJVIdOQR/3hF5LSvPCxpdxvPBwHgm
         gJBpBUjIN+8qNjdaa191px0EOp3aLkW8CiBcjkj9UH/dPd1YMy7PXq5/eXpLLxcvQf5G
         DFedmWvS8SF18btqPvSPOUMCzm4JqLkRQa3th5DMk2BdgqpToNm7ytQ0R8jXkxPolwkS
         o0vg==
X-Gm-Message-State: AB4q+uE5oZWVY5ccHv8IL9jGyI7pDugnwn5NjeF7ILVel8cXRv3VTIe8
	OViJqwMZfWVTgRXq787gdiTZ1VTSx4++cB3SWtm70InulKbze2OzWaqYkfmhOLXn
X-Gm-Gg: AZFdTZd7jXTvPYU7WjyeaBPDQYQaVd2OmJKeYFdCXJVwYTJqDcaIbnT0gjPw4jJTpa8
	VjWREQjcrrc2yxeFWuMfJboDq+wcuvriwX001rG0EKSepOfRNbaXSywZnbRHUNpIaOvKlBKLPwL
	YzZoCiwwVK1rqc85CJwqgzf7Lq9YB1gm6zps8ctQHSOxM2vwPaWOckOkUBCjiCcAaCbiijdFLkd
	VHSvhuUh0rny9PSWnTr0FMJhnQ86YY5/NQC/i4441fNsMZwtpfLAB6bSjpEWyJyTN8fxXFwPKpJ
	WlLYTgHXGzucqaPbR7mQx0lm2cAtc2xlgNm41OdIRbJ+dLOc0ncyPeUv2Soz/KXVDYEUBiAIB5g
	M5aPPase7lnMOGyZJWL3TFMje1d5vdliCIvYL6cQFyFezgNwWlqGyUyKFdiKiJze7Hz2PSx2VPT
	DLHZ5dRgm0IGcgbWkANFYYTpiyZhLlzHMhD/N1HmiH1uz2OzzAVIQpEe3z4bOqnhsTKnHntYGS1
	NCoYv97kUUgiHfLHJUaizhIfZJ8d/vg84dktmx16gdZobfinaXmXJTpK/qaU8RapB7vyHKQlxln
	DAP6/+DVBXX0Ci6r7QSU9WWUUwek17IU7+gWLW0lQBks3isGyy7XQl8BfXqe8SVhDZzqMEVtXnP
	4L85vXDVp8fO+vhXZFolNwU4we3ZPSZrAKbe4g+N1MerOhZt0J+ufsqORy87WaqNIva2nOUU=
X-Received: by 2002:a05:622a:390:b0:55d:84aa:4b20 with SMTP id d75a77b69052e-5606a67d6b7mr3785221cf.47.1797639905006;
        Fri, 18 Dec 2026 16:25:05 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm1601291cf.23.2026.12.18.16.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:25:04 -0800 (PST)
Message-ID: <6b25cee0.5da39d67.b57d8.335f@mx.google.com>
Date: Fri, 18 Dec 2026 16:25:04 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: richard.purdie@linuxfoundation.org
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization] [PATCH 2/4] ceph,incus,libvirt: Use
 booleans for boolean variables
In-Reply-To: <20261214231300.48048-2-richard.purdie@linuxfoundation.org>
References: <20261214231300.48048-1-richard.purdie@linuxfoundation.org>
 <20261214231300.48048-2-richard.purdie@linuxfoundation.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:25:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10242

merged

Bruce

On Mon, 14 Dec 2026 23:12:52 +0000, Richard Purdie wrote:
> OE-Core now reads CCACHE_DISABLE and INHIBIT_SYSROOT_STRIP with
> d.getBool() so use boolean values.
>
> Swap vartrue() for d.getBool() for consistency with other usage.
>
> AI-Generated: Uses Claude Opus 5.5
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org
