Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23870.1797029308208226820
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 14:48:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=PoeXd+yq;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.180.131, mailfrom: nirameka@qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7Scr840519;
	Fri, 11 Dec 2026 22:48:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=42kMesc6YrRUIQpksOwyox
	WneunHEUsu9iydImcOHB0=; b=PoeXd+yqAt+RYhA5XEkzKQpGxxOZ2WGwEcSo0x
	Zc3WrcebXI0HP0ZJP1xnjQlqKSWy6jSl8ffbgla7VWCh/VuXbjin22lxm9yYiibS
	49+xEdBH7HF8s0cgNLRJd6jGHNZ0/FzKpSsyTN30z+/ADET97xHBfx22A/WU5qg6
	oRsrwoSJtvrjCvrQs+xdz2glxoekHU/rZMGKwX6MP4XCMEpoj82c4xmutmhH59pl
	IaYIAWE2h4swVn6gHDgs30gQD8ChaoKR+oQ0r30+6f/e/umpZRhjOEmVLqIEdq2m
	Lk0U+8eEmCLsOXpTee0QGj+F8WYZUvOEwyisVPaR8ugnDCJw==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6bs0f1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 22:48:26 +0000 (GMT)
Received: from pps.filterd (nalasppmta05.qualcomm.com [127.0.0.1])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBMmPpr082602;
	Fri, 11 Dec 2026 22:48:25 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-nirameka-lv.qualcomm.com [10.81.87.106])
	by NALASPPMTA05.qualcomm.com (PPS) with ESMTPS id 6BBMmPdo082591
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 22:48:25 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 4849491)
	id 640CB21C25; Fri, 11 Dec 2026 14:48:25 -0800 (PST)
From: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: bruce.ashfield@gmail.com,
        Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
Subject: [meta-virtualization][wrynose][PATCH] libvirt: disable secrets encryption for embedded environments
Date: Fri, 11 Dec 2026 14:48:21 -0800
Message-ID: <20261211224822.3762016-1-nirameka@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c7dba cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8Ad4tvYqdmIA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Wo9XloTSGQZBf-tOWJgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5MCBTYWx0ZWRfX14o2K3Ojm5S6
 IPpAhNL/9Lwa09JSzcOfKgkOWMAB+3VvuFdvmcT02lVbOA8tbmqkeCYpwIgef7CaibsS/LjwpPL
 q+LbHuotnC4I1ZMJNcKYsMNq3SavOFq9cLtKHy4+mnKQDx7bCFJuf4XduN3AaRN3BpZmRTT8OEs
 9+WnNAFTvN20rwOP3EcFRJatMNpYfZHDqveV+0zgrgVadFaH4XxUkqnl4nwnVlxXcD//hEYn5yK
 HJjC6qaI5oVZQvtvHMoUQDu/Ukz0QO5KyZPrpAF1yhcR9fLMyALBDeis4UL0X+Qz9IF8hy+XnlK
 DhfcDpg8rq3HA7VxiWgYDxXOe+0oUBmbpd0yJRe/xijdH9AWoP6ZP33rhwY4Q9PI0c0Wim8WXiJ
 w3tYKXCsPhg8EX39x+lXGmaB46mIUXJ2fTrOOI76LxluEnuTTeeF/m5VBKcBmnBhDfmX0nriiWO
 5desD4disehwugNhTFA==
X-Proofpoint-GUID: oO8TswkaNzgiuu37MkkSApQPToHdVxVG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5MCBTYWx0ZWRfX2wjnEQ9HM7va
 DVnN5skD4K73ON/lASE7Lsn+Ax20qKLDEAwvJPxuzBjV31tL7BTge9A03pCnb6yUd09lR3D9fnQ
 qNfFVulHFEdLu/rUygdX9YOKpkY23xE=
X-Proofpoint-ORIG-GUID: oO8TswkaNzgiuu37MkkSApQPToHdVxVG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110090
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BBK7Scr840519
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Fri, 11 Dec 2026 22:48:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10223

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Libvirt v12 added encrypted secrets storage using systemd-creds. The
build-time virt-secret-init-encryption.service generates an encrypted
credential via 'systemd-creds encrypt' tied to the build host's TPM
or machine key. At runtime in a QEMU VM (or any different machine),
the credential cannot be decrypted, causing libvirtd to fail with
"Invalid encryption key for the secret" and refuse to start.

Set encrypt_data =3D 0 in secret.conf and remove the stale build-time
encrypted key file. Embedded and QEMU-based environments do not have
persistent machine credentials needed for this feature.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
(cherry picked from commit beb966e84df011f8039df61f24d941345164a2a3)
Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
---
 recipes-extended/libvirt/libvirt_git.bb | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/recipes-extended/libvirt/libvirt_git.bb b/recipes-extended/l=
ibvirt/libvirt_git.bb
index e42bb400..ca44e9c7 100644
--- a/recipes-extended/libvirt/libvirt_git.bb
+++ b/recipes-extended/libvirt/libvirt_git.bb
@@ -219,6 +219,16 @@ do_install:append() {
 	install -m 0644 ${UNPACKDIR}/libvirtd.conf ${D}/etc/libvirt/libvirtd.co=
nf
 	install -m 0644 ${UNPACKDIR}/libvirt-qemu.conf ${D}${nonarch_libdir}/sy=
susers.d/libvirt-qemu.conf
=20
+	# Disable secrets encryption =E2=80=94 requires systemd-creds with TPM =
or
+	# persistent host key that embedded/QEMU environments do not have.
+	# The encrypted credential generated at build time cannot be decrypted
+	# at runtime on a different machine, causing libvirtd to fail with
+	# "Invalid encryption key for the secret".
+	sed -i 's/^#encrypt_data =3D 1/encrypt_data =3D 0/' ${D}${sysconfdir}/l=
ibvirt/secret.conf
+	# Remove the stale build-time encrypted key so the init service
+	# does not skip regeneration on first boot
+	rm -f ${D}${localstatedir}/lib/libvirt/secrets/secrets-encryption-key
+
 	if ${@bb.utils.contains('DISTRO_FEATURES','sysvinit','true','false',d)}=
; then
 	    # This will wind up in the libvirtd package, but will NOT be invoke=
d by default.
 	    #
--=20
2.43.0

