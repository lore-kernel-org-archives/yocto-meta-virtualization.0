Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1844.1797555876663041476
 for <meta-virtualization@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 17:04:37 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wCnwPj7hSRrsjoBAA--.7974S3;
	Fri, 18 Dec 2026 09:01:47 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowAC3nNeghiRrJVsBAA--.2326S2;
	Fri, 18 Dec 2026 09:04:32 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: meta-virtualization@lists.yoctoproject.org
Cc: chen_q07@163.com
Subject: [meta-virtualization][PATCH] layer.conf: update selinux layer name
Date: Fri, 18 Dec 2026 09:04:23 +0800
Message-ID: <20261218010423.571585-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowAC3nNeghiRrJVsBAA--.2326S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYFCmsj4dEEjgAAs6
X-CM-DELIVERINFO: =?B?9TA3m6c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoOBMWB8gdbkZvYzFfxdP34AObovB2gbzuHtEWsVvpamfH9wq+dmu8MIDD5cf7/Z/bKcGf
	Jeh5LAUSj7jBR7/eYDNU1dPDjO2UB5YaQyJvpfBRJ+tH6RFn6JCdsB3Yi8+dLQ==
X-Coremail-Antispam: 1Uk129KBj9xXoWrGF1rWw4ftrykZry3KFWxuFX_yoWxWwc_Zw
	4UGr1vyw4UJF9293Wavw1Fyrs5CFy8CFn7X3yvyFZFqa4UK3ZYq3W8GFyYyw4Fgw1UuF12
	qa4DuF9agw4UWosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjg05I8CrVACY4xI64kE6c02F40Ex7xfMxkIecxEwVAFwVWkYxn0WfASr-VF
	AUDa7-sFnT9fnUUIcSsGvfJTRUUUbxxYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I
	8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41lw4CEc2x0rVAKj4xxMxkIecxEwVAFwVWkMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUXVWUAwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIF
	yTuYvjxUzLvKUUUUU
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 01:04:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10233
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

The selinux layer name has changed from selinux to meta-selinux to
conform to latest layer convention.

Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 conf/layer.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/conf/layer.conf b/conf/layer.conf
index ba4f332f..544c7edb 100644
--- a/conf/layer.conf
+++ b/conf/layer.conf
@@ -15,7 +15,7 @@ LAYERDEPENDS = " \
 # - app-container-nginx requires nginx
 LAYERRECOMMENDS = " \
     meta-oe-webserver \
-    selinux \
+    meta-selinux \
 "
 
 # Enable one of these (or require its conf/distro/include/ shim from
-- 
2.43.0

