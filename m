Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3757.1796844330340536717
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 11:25:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=i/IJIdQf;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=kcjm5Y/8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: daiane.angolini@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FsvPg2119027
	for <meta-virtualization@lists.yoctoproject.org>; Wed, 9 Dec 2026 19:25:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=m6XrVg8Gi4x9vGBl/BU9bUw/UtkjsYet6CK
	Htltm9c0=; b=i/IJIdQfL8ihyIcEPyeURmIiGJfYB0somXXcBqkaWYd2yP0qttL
	BNKK6XtfFdtDqIjkpfIzJ4L0I9oli1jN6L9Orm2DGHrf4/zQ5ET9tGwdI6hm9fJn
	HUof1M5vZEU4p2shlkaCIUqi4Jouxfob98mOklSTB+yBDM1S1mzOwNGh1bKQujDW
	44Hl67BZX0lVg2kebrlp1mZ/GW3MXvk1odEhYJ0p2EY7sSVaryrtG8nAm22ckc/z
	+8GWD17fJZ+fr3/h5LrZxSXqUdPp4oZ/Dom0YG4QN56qH5fLXs0jrOqypeo9jvz4
	Wo2OLpUQdPWw80dtleDBvQ4XG+8/45uTchw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muhd2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:25:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2282980eec.0
        for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844329; x=1797449129; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6XrVg8Gi4x9vGBl/BU9bUw/UtkjsYet6CKHtltm9c0=;
        b=kcjm5Y/8o0BK3VV8rbX/Ko1GUJ4Ncmj1YGSD2QmXJ7UD+9xVSA+O+vKd7ZXizo7zPI
         65Zp3ibR2EgCPiPWmcq8Jutgni5HwvRvypyGq4pAlHPmwAb6sKQsDpqlwJj45WxafkS0
         arpZR499PNBI/NZrW+VJIEu26OrwI+R7vWtZDu9aTp5TS5ZPQlVvSrdj6X3mgRhIRDWr
         BY3qSuRZMzCrjhfpsW5rnQviEneZVShrbNz5pp9k0/1JeZFXfNo94XGrbJSQOjZDz62y
         6LTWlw+gEf/6mzCKs4rh3+lOIu13SACY9jpyv2qqOM5HNiKMWPRroW8qkPgyJD7ZVDBp
         aLUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844329; x=1797449129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6XrVg8Gi4x9vGBl/BU9bUw/UtkjsYet6CKHtltm9c0=;
        b=oDHrG6zCdiMUE11wAgW84p/ik0I4ZpOZ5T2H5osN2jGTmnmP+VJwDLQI7d7pEZwXed
         cYlTWlkh67Vij75p7lmrc2X1pqtaF/ew/jLyDh6BnsigfJpaSW5a3+o3txAvuaobtGQu
         myzrz9op4dayOQfO70D0UzUNkoyak68nhk8Ek3IzXS2OLsEmDhO5o40yKcMRDZvzj5zm
         whrcifR9GXk+aWaFTMX/PCahUlkzGTMpyHiA4S0FxSBEjHoRcmlIPGzzpmoyqDK2bq2W
         6mah+wAhOFTRZwsfGdTEUKJCUJIWBoUJKAhH/Pswo7VRafpLwZXv4ZTqifraSL2Ey2dU
         xG9g==
X-Gm-Message-State: AB4q+uHn3FmQb5mMgwKVRrWrwqd0WssuAvA+vv97zqLXYDkkqgmr0NIo
	REbpEgYmYOP56db1X2bGSuyiwaK5Zxx4xC8EW+P/yWjrrHKbqy0Ydxfq10KIa23egyBq6MDm7Ot
	eV1rUnQ3EsZp02C7H9501nx8JL+mfU04GBkX/odpxmr7j0eoMJNqD6lNTNfs5Q3T9q5dsF9tibF
	scHbO/1QKfDWmm1OCmd8wI
X-Gm-Gg: AZFdTZeXBWlouX43AKrAsxejTYefbT//OrptD+WVKPUUJwqkFnCDU5ekx2Qb51GQ1JS
	MNKE3ZaHAf5Crm9bKY1bfKQZoRwMOvlXRYksujrOdoaxiGmYNqbhn+0msTtY+/wsLleNCi1ksbh
	rRMrWcZE6tP2usBwSGav0dI1AEKlz0XWJlUqeXGFeN6quxG6pf9Zp37DP//W49Lfr6obzn5cwzK
	048xTs/wAnWswqIqSbamdRpit9t/PwD6UHLIDGVhVOICAxiPuYRYdyP0ioR0UQuRIE2Is8niFIO
	KSCtnjspPxcupk68UV26B11wkUxd4eJE+74zOX5hdG2LwbFLH5mRuUnTsaJg6BshacXm1fo7obY
	z+R8AWKyo6JABYFHPvGZ8KurQk4Axc0s5hbB/1SYDlax2Nt8bayXemhdsGLENNTHGnb+cexLZF1
	+wsQmz8uZylUaJwQALOpaVo9I=
X-Received: by 2002:a05:7300:828a:b0:386:b526:251e with SMTP id 5a478bee46e88-389bc3606d3mr2783560eec.10.1796844328685;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a05:7300:828a:b0:386:b526:251e with SMTP id 5a478bee46e88-389bc3606d3mr2783515eec.10.1796844327893;
        Wed, 09 Dec 2026 11:25:27 -0800 (PST)
Received: from nina.lan ([187.183.48.203])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm10954927eec.6.2026.12.09.11.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:27 -0800 (PST)
From: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: Aleksey Vasilenko <aleksey.vasilenko@gmail.com>,
        Bruce Ashfield <bruce.ashfield@gmail.com>,
        Daiane Angolini <daiane.angolini@oss.qualcomm.com>
Subject: [meta-virtualization][wrynose][PATCH] containerd: add -modcacherw to GO_BUILD_FLAGS
Date: Wed,  9 Dec 2026 16:25:07 -0300
Message-ID: <20261209192508.9789-1-daiane.angolini@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19ab29 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=XAuqcxNhqWdpT/c4fHa+Hw==:17
 a=8Ad4tvYqdmIA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=jEGJNhphPl8fhbe-4l0A:9
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: J0OTnyi_xP8S5zc_bnjeUcHRjEECMPJU
X-Proofpoint-ORIG-GUID: J0OTnyi_xP8S5zc_bnjeUcHRjEECMPJU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX5TFN7aaQCRkw
 r9HjeGFjLiJhgCrQF6BYVMlro9IO2YcgGhBws8/T3pWgVZ5jiVv2XOacT2zvAvgsTZL7MDpVw/1
 1Gga9MPVrJt/GIijbvvGxu77upDWt+0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXxZH2XceCZUuS
 EDPTjfEZc3U/XC/V6E8EFBN4G7yzHNfdCIBWbeu9ZeLPr9MAIXTGruNvqCkYg+psPUjKekEyONJ
 dD9SdizFRFAKE3xP4PsaezEW6BRO/Cl1JCVdEdFcjSO2W972QoUt9LdaEPfxfnIvGds1z0dDkgr
 zGBe1d37SGp22Kl0mCDgi1+fMn3x/41ZRMlo/SMNl5GjHoZh1FFbEmwKkt1VgFP2LdcjCvmauJz
 JyjZrXARN422J9HIqjEcG2gxEq58yzfbDmSMrINjJ6Xm24s4jYSljRoP1wRHq/qP3XIlhOzkxoE
 QMrZd40OSbGX82R0GPYzd+MwLJV7yJ6hLb34IerlRmoZJC6vn4ThXRS3/wRUH/fYEHCbOntEQ1t
 lNQOEVSfl8hZ0a5j8E+RFPrGbtaB6aZxXjKk2qpvjq2b4cdAzpM5u+aJqfz4IGPfy4YrP0tTky5
 754IcqYCCP/Z/F6nmNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 19:25:35 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10221
Content-Type: text/plain; charset="utf-8"

From: Aleksey Vasilenko <aleksey.vasilenko@gmail.com>

Because containerd overrides do_compile, it misses the standard
-modcacherw flag from go-mod.bbclass. This leaves read-only files
in the build directory, causing permission errors during cleanup
tasks like rm_work.

Explicitly add the flag to GO_BUILD_FLAGS to fix this.

Signed-off-by: krant <aleksey.vasilenko@gmail.com>
Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
(cherry picked from commit 44bd102560b829a91fb1d0223ce3cf5200d5f44a)
Signed-off-by: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
---
 recipes-containers/containerd/containerd_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-containers/containerd/containerd_git.bb b/recipes-containers/containerd/containerd_git.bb
index 7bee0584..43177c2e 100644
--- a/recipes-containers/containerd/containerd_git.bb
+++ b/recipes-containers/containerd/containerd_git.bb
@@ -58,7 +58,7 @@ do_compile() {
     # cannot find package runtime/cgo (using -importcfg)
     #        ... recipe-sysroot-native/usr/lib/aarch64-poky-linux/go/pkg/tool/linux_amd64/link:
     #        cannot open file : open : no such file or directory
-    export GO_BUILD_FLAGS="-trimpath -a -pkgdir dontusecurrentpkgs"
+    export GO_BUILD_FLAGS="-trimpath -a -pkgdir dontusecurrentpkgs -modcacherw"
     # As of v2.2.0+ the GO11MODULE setting breaks the build (linking errors). It doesn't
     # seem necessary anymore. Leaving it here for now as a breakcrumb if other errors pop
     # up
-- 
2.53.0

