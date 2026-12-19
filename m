Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7361.1797639875065388188
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:24:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=y6WHLiCk;
 spf=pass (domain: gmail.com, ip: 209.85.222.170, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c3441515fso139856885a.0
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797639874; x=1798244674; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M0HTL/do1ykcKQnGevxQyha+cP/14t3yOEu5vmGPo+o=;
        b=y6WHLiCklRwJVTKY9qiqRfbtsFmczAPaO9bgp/0LZgyE2uhwU1zd2KReTxCLpL2BZB
         LzIAvgXV8jtqSAYmNqoQX938fGYIzYJwlvhsnwSV01BO05g2+cGeHLQUwfcx7uJS9jnc
         48QK7HhnaQf+HnQsHcna2J0I8Kz5bS6Mvt7h/Jo+1HqYCQ0KJIkngFlw6DMSqzYOY2J5
         96N4IdWRX4mhI+oOQwkPiNqBlCqaNUt1X99GQg9JdFg2ty3lw9aCEwLBdBIQrNQZXGtY
         pk3yLEKkTjjN8zOpS1WSoHG3a0OoOMmxpl9so+3KOQxap+uXf1RVfvVIGKJzNI85Fcd1
         JG8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639874; x=1798244674;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0HTL/do1ykcKQnGevxQyha+cP/14t3yOEu5vmGPo+o=;
        b=F7mF5eYReV1oDclYayxNSOF1G5nPA8ZD9WkoHJ1RVtOvUvIH2+xRCcBBtuNg8H69Bo
         pNpjyvvTzV3MTyG0JePaLNmWuHC71MZ7SBNJckMtXaKphl9UX5Kyvvh2iyEb4f2BFMYW
         9rlpT0GaopjP8Do1zeogoI0vbkUPOGCowD0FdQI3R7Nt7eLGMJQz6vAAyUoSypL5sRV/
         7A+rUsxHBBUyw8LHVq/ukeO+yDlqDxitIxb/KNQWMbSvor5JP4ccrGaUaTVgH3/A7Fmr
         ZtLPYFDw88iD6m3SMeggyQj6CLLKvUSjIbwRANPu55VQ59K1nxEPupeqBuuUnpMDoXA3
         TpeA==
X-Gm-Message-State: AB4q+uHbsVhw8Kwt5whoMWB0A3uUhlGAK+x1WD5lexEMA10VndyhODt3
	v2J7ydnGkD5ZRrwn1ymgHu49sfBHkuekIyeMYK3VaGflJ1lMu8dw85Pz
X-Gm-Gg: AZFdTZcG9GOE4DLTzkzLyUyrzyiMqCu872rWPwzOGmJhStA2ahwiePi/8AtNC7TbkaI
	WwbwZIpJm7XqDrsw4CMNpL3yFm7iV8HuEb6akgwN6CP16p6CnzTStOH0zVmrPA+VxG3zJ+F41a7
	ISz8cm96Ov0dOFPR0iEpWACh9WmCTmV1NjldyDrPWIqfNKGAEKlSMmV3uZU9JW8u0fD2e0/t7jF
	GKijfAzyNbnxZg9wmxi8xizVeWxgn304vTjA/zyDYdttCqgIhdjAprOlEDyn4Hw0bCP0H72eSPV
	BTwkKeMmLzrKDYIyUnCSiFJf+GpCd43jt4qHNDVwdi9h4sQ2cs33AYoh/iJETcRFRCQFlR+rXXY
	GA1y8E/fYwoV9KluZHR9qp+KeQcKULz/9MXarJ7ELccXymLElYVbIh8DpY0YnbeyUoYn6QIxcAP
	pZCY3DK1Y2OLsrs7C9IZAmj3Cqs+xyqoduW4ISJfd+vJ/FQoiGzYNuUSbPbXmR9JnyyECoZqZzp
	kgzKN3dHEsK7aSdmbY7MLCqv9reVlvkg0Yp6hsq0bYHTTyjWb67XY8Zn2zacFR1XGLF9OX2qdrH
	Jo7uMZEgd4x1ebLFQLGTSEkfQFADpGhNmzlDsYgg6qxYoWEjmZlCZp4JCiMb+roqxvllmuKD6zY
	DPK/EhIZujxKGu46uuJy4Hkt3TGgQN8+SFdK32QZTZrwcZK+vYBixav6HhjI6eXHri1bA3pY=
X-Received: by 2002:a05:620a:470c:b0:93e:6e6a:b686 with SMTP id af79cd13be357-9515ca08773mr330564085a.29.1797639873918;
        Fri, 18 Dec 2026 16:24:33 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e00d88a4sm12145785a.38.2026.12.18.16.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:24:33 -0800 (PST)
Message-ID: <6b25cec1.6ace130e.7926a.a65d@mx.google.com>
Date: Fri, 18 Dec 2026 16:24:33 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: chenqi_hycx@cetc.com.cn
Cc: meta-virtualization@lists.yoctoproject.org, chen_q07@163.com
Subject: Re: [meta-virtualization][PATCH] layer.conf: update selinux layer name
In-Reply-To: <20261218010423.571585-1-chenqi_hycx@cetc.com.cn>
References: <20261218010423.571585-1-chenqi_hycx@cetc.com.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:24:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10240

On Fri, 18 Dec 2026 09:04:23 +0800, Chen Qi wrote:
> The selinux layer name has changed from selinux to meta-selinux to
> conform to latest layer convention.

Thanks Chen. I've fixed this with my own commit, "layer.conf: recommend
meta-selinux by its new layer name", which will be on master-next
shortly, so I won't be taking this one.

It was flagged when I converted meta-virtualization to the new layer
format .. I just missed that meta-selinux had since been updated.

Bruce
