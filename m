Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7845.1797641716486312366
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Hjfk5Edm;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91f0274f88cso27785576d6.0
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641715; x=1798246515; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OGiiPvPJx4dtr5xQ/332x+qBuLqGue0sOMQyphA3oi0=;
        b=Hjfk5EdmPKhUOxVqq9ffyA5IZ4IiCGpwa5tvp0ZKB+rjbyMX9BB1Imv5wObZ8ZO6KJ
         sI0jbG7Y39zL5F+WyjMokBvt6QqI5Sx1336zOs9y9oubE8sc+y6hA7DOosdSJRmrTD2n
         R9KxpXo6/Z1jwL0wP2dacXSfME5kJHTIiTve1ttUPYEk1RYTfMcMpUrCKchrfD5QL5jZ
         ZkQIGswkzYRk+rlpk9+K9ue0Z5iAN1n2KobleBZMnShcjvgMd15xNsG7D2wOcXZ3+U01
         aUV1lW388//ipIrkG5/ogqzai0O7Uc+dTfRp97fVKkmS9DqwglPCWKwMBLXi/ZchL9dx
         +jDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641715; x=1798246515;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGiiPvPJx4dtr5xQ/332x+qBuLqGue0sOMQyphA3oi0=;
        b=fmnfGi9UGCi075pqi4e9tsXF/PXr138ZAbmlViyBZ6x3RrHyC90ZStJnvnlQnVVWxu
         IYzGOUl+LqpGjy2HCcFIbNbO8/hg3U3Z6xe2xErNHDIkgCuvEltNugCgneqGFaiPGw6U
         5Wf2h9OhCcTBNA62Jcy9p/xBa6l78v1pq/tz26XrCjP6iTqIiK32dGiMqkUl+8iA5TF7
         QJmYs9IaWEoVl95DiJO0y1DvG3x1crT7GVKmuDIGJE9XZZVvRkSyIIrNnKdjDF+JVNWz
         uxzJt2e7K+qrEaOo/YR8osy521Nj6bl3DZxVlGU8IODGr7evgGK7jrSqEurT2BGkAOYL
         m+rA==
X-Gm-Message-State: AB4q+uGCSufOu62t37jmniP/OOuep8gx5aQqHJrdrbbDVEKQ+Hzv88Q0
	PJwc55vqHmQPT2UF+jgsQu8lByMqw29ub6jByIke6TWcVzaDEe3EEH3y
X-Gm-Gg: AZFdTZf6K2VWVXN8L24W0jjh0m1/k2fs0mNwl4MPmWTczncSUI/9GQanzBvhk3dy2Y7
	uP03+7KnwhziMNCO5DjLcj/KKnuv9Du7JS94YniPXYO34BXzZmlD/qVIYdC+Yaq4B9o6/CoTFvp
	u/PLcyQp1Dl+V7R3XvpGxKJdPep/+vvYhnenYanV+burwO2GJ3wcmqf8gj1AwCnJIjGLsgiyvM7
	8MtHcSNIh9G/EFfsDtPW9jwe7e8OsLHxFVG/G+DRBkkIk7EgQR0kRYhLtED5ta1M5gjFokVqtrc
	xWjSotSOSA+ycXuLsjCyrIcuWHrU8UbpojIF7JLc00l2j84+JjHJMNQUcwCMxNlKoAHYZJMAN7T
	XckySPL5pnPGJRf6X4sANB/4ixDpGMg3v8NFi7zlcp1HSmvdaoGpShNGpC5OFItbZeeiuMW/a9v
	S4MtPQ+WrtYI87KxLQ3iePscqt7cd/asSmlii+TuuNqZIPAewKemjzn0DbPCoU6ygb7cAeHd9vk
	hoCe73+8oCKIW5ElFP0hIb4fP4Ls865i7izvo4zGXyxjuuiqN5POcxXQAIC7867Y0Jj3XMlJ/Xn
	g+Vl7gWL3mR3pPFl//hBIn5h09RmslPoebBvYSTMOASj1Q9fAyB/4ZLhnr3AG5XpEg2o6cGlTlU
	mgciDQaeGZSS9k2tcPF3ukTRfvlXV34jKNhHHF1+H6rmJxaDeKy2R/CVEzJGmvldxN5rLvow=
X-Received: by 2002:a05:6214:448e:b0:924:3054:ed3e with SMTP id 6a1803df08f44-924715f72aamr2290396d6.1.1797641715358;
        Fri, 18 Dec 2026 16:55:15 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4057fsm1348036d6.35.2026.12.18.16.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:55:14 -0800 (PST)
Message-ID: <6b25d5f2.738847b4.370ad4.d8ee@mx.google.com>
Date: Fri, 18 Dec 2026 16:55:14 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: sven.reschke@web.de
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization] Thanks and possible bug in go-mod-vcs.bbclass
In-Reply-To: <3a6ffa40-5a87-4845-8dc5-d721ebb5c912@web.de>
References: <3a6ffa40-5a87-4845-8dc5-d721ebb5c912@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:55:25 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10245

On Fri, 11 Dec 2026 20:42:26 +0100, Sven Reschke wrote:
> First of all I want to thank you for your great scripts for generating
> recipes for go language software.
> Before I was using your old oe-go-mod-autogen way, which was a bit
> cumbersome and required manual work. Now I wanted to switch to the new
> oe-go-mod-vcs way and it worked much better :-)

Thanks .. good to hear it's working better for you than the old way.

> I found one issue during the compile step, after the do_discover_modules
> step. I've received the following error message:
> ../../pkg/mod/cloud.google.com/go/storage@v1.71.1/grpc_metrics.go:24:2:
> github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric@=
v0.63.0:
> parsing go.mod: | module declares its path as:
> github.com/GoogleCloudPlatform/opentelemetry-operations-go | but was
> required as:
> github.com/GoogleCloudPlatform/opentelemetry-operations-go/exporter/metric
> After some back and forth with the AI (sorry for that), it seems that
> the problem is, that the .mod file contains a comment as the first line.

No need to apologize, the diagnosis is right. That go.mod starts with a
"// Deprecated:" line, which is how Go marks deprecated modules, so it
won't be the last one we see. When the class couldn't find the module
line it fell back to the root of the repository, and picked up the
wrong module.

> The following is the patch I've applied to my local environment. It's
> not beautiful, but it seems to work at least on my end:

I've fixed it with "go-mod-vcs: find the module directive past go.mod
comments", which will be on master-next shortly. It's along the same
lines as your patch: both places that
read go.mod now skip comments and blank lines until they find the module
directive. It also fixes the subdirectory search for quoted module paths
and ones with a trailing comment, which had the same problem.

If you get a chance to try it with ntfy and drop your local patch, let me
know if anything else turns up.

Bruce
