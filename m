Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23396.1797720574015114514
 for <meta-virtualization@lists.yoctoproject.org>;
 Sat, 19 Dec 2026 14:49:34 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=TszJVyvu;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=NiXBEwDF;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJaCN32565882
	for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 22:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=F/4TAQC4TpdL66j9tAVsW/
	1d02h1S6CJu9A5heqVLHE=; b=TszJVyvubHyVN1IavQbGgLakB0ocjcWvEf/s1K
	UUI1JpWVBAxLJMreG7vyeVSjra38OOMrBlIv4dO7U6PX4IbY1xb09hh8wq3/zi0d
	Lytov42xei5Pvm0r7gN2Epg++GrqrUDNxqypK9x0FkHyWBoGwWpfU2kGPm62ivde
	XgQVjtealouqKBUkQZ7/xBF1dBtmDHd+DxXv1LktSueNa6HffGXwVkDlQibaoVyS
	IXQgiZw2hlDZMUv0zJe4cczpjIrvkSzJPoe5c89r3AfAIydq5aiwrgkS+FCUOqVI
	S44d+pse0xC9LlQuQVpX9kJYyitcWp+M3+mLdKAzmvhDNZ/Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8ht27m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 22:49:32 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso2188995a12.2
        for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 14:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797720572; x=1798325372; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/4TAQC4TpdL66j9tAVsW/1d02h1S6CJu9A5heqVLHE=;
        b=NiXBEwDFAIcfJ8RG9g2q0rxe7Le/Mb/nOZFFIVqEuCipiCYy5XpzptAOdX7fyLSKwh
         wJ8qYsCFatQMvsNMNC0kEANcmLmvmKdPoJm+KNtBG4QkahYoDncHbswOZE7v/liOLSYv
         yG3rCtxsAPipxs6G97xwiNaEmzaPC06/24wgynLzoTGYGffhB7wjuz6gSrG3iAbTMM7B
         j6XfvFyXPaSFOHyhELPsydWB1nvWhuXrSYLJ/lwpWw+jezTgqqaiQpatY6CS+G0wqYlf
         gjC3yHs+8RKrh+Kbg5bgjcw8tZ7FSfBia9FSTug/RKiWBV6NmaGbWDQo7PUEbNh5UXN2
         3Z+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720572; x=1798325372;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/4TAQC4TpdL66j9tAVsW/1d02h1S6CJu9A5heqVLHE=;
        b=qmm8XdHXe26+laL99CWpNvlEBtqhG3F/V30AF0894664VUm1xT6bTWSvhNimZixwdj
         SBBHJ3Ne/HbVuz8NdGCKFYGrFcXoNz7mE6IGwG5cvdVmqOxgeeOTwZ3MGuzdZHc234r8
         CQ1fZtLI/2BEHAtevG0YLVlICjTRLlJSP7pkj9Gag/w5JP+48+30YdnC1HEzm81B71pS
         5xS4sc53ZtvR4DgWvMotuj19teRvPIThql/5y7QcgAHtecuMudrhlyLmDBZQN1tbm71d
         UCbUTVuXy4rwVmBLsRMdJHViBj+QzHfDgGoVBvCWaJkZo4pxAkJSVZVKB8ro5gWSkQpt
         7AFA==
X-Gm-Message-State: AB4q+uEJlHYGB8ZBwQVn24L54rW3yVVW/f8YiMVegnWVFYo+2+yzgQ0v
	rQ6CYna4hmDIbOCRBxfjJcYwQUo5tLGDZ7tI6Tcj0/j3qYsp4NYJUWIGkLcjboXaR80f5SmX/0I
	Jjdor/8KAtSB2uu/6fEdyBy6ivIMyLJ+faYbmDbHimsnYEQaMZkLTxCKa3nG8Ei2uTlNVYiACpD
	nIStjA333Og0sEogXjqtW2
X-Gm-Gg: AZFdTZdLODvkUE54dcpYuycBhUu2kVguA4q4ewgGPcaLWFpotJ7jq8DkPSpb3Ttz9vk
	LhoByLTMOUKCB6K6iOLBZknuoKVZDBV2dU2KicCP3YKEiG6Apy0ewHxt8m0ok9dzipgSm18rAYm
	TxyPoRCSteRa1Zyxgwn6x5Xf37SCl2L1M8hxTxZjj5eC7uIYMt9yyHijJT/j+RynZmRBo8hcrfg
	LfzQVwGFc9MURtfwR05s4WV4eztM1eVGNypEPlm1aPY4cLpnwdef0lC22E00UtlW4zw//JEDliZ
	1kryRYzm7hO+KXd7yiwLAumXtwF27wWlNePrOv9AN87t1j0MLmL4b1+hG0nFzWsXE2mqPBjYRuS
	oEiaRIWQ8y69mNeMxIT4UxXjI1GxIoNU3BPJrTCz8k2HdyyjqHFcBZVgvH6Ll0ZcsUlQ7cAM0JC
	a7PymG2ENrdPGPBgid9W8bWqMBEoi5ZtS7drKuhJcSvGe59bt9Hfuv9t+fakJ2jK8tkbZWEiEUp
	XiDEiNZ2MMuR0+gFtVwYK85Qg==
X-Received: by 2002:a05:6a00:1489:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f246d27849mr2052287b3a.18.1797720571536;
        Sat, 19 Dec 2026 14:49:31 -0800 (PST)
X-Received: by 2002:a05:6a00:1489:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f246d27849mr2052275b3a.18.1797720570590;
        Sat, 19 Dec 2026 14:49:30 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm1956337b3a.20.2026.12.19.14.49.30
        for <meta-virtualization@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:49:30 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization][PATCH] libvirt: fix the build with libcap-ng 1.0
Date: Sat, 19 Dec 2026 22:49:23 +0000
Message-ID: <20261219224923.27895-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Proofpoint-GUID: pN0jP_26UtuHwgWUPIVmE0pJz21cor08
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfX83AyI7s6k8wc
 cOC9yx1KzNOgXm3N3AbAyX9r6G9AMXpueFNhpa0ecS+KXxd+rP2BKTHO0SJSObYPipYGXESir8z
 JlSWvnW4izncsqzmH9Pe2lZcuA5L1ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA5MCBTYWx0ZWRfX0nd11shk0EBH
 Nge4tTpZqZ+wU03fDCD9X0vInQLqwRMG4qn4SBodfl279SO5gbmiYg+USUYXFcdHpZDz8m0mHK8
 d37Xskl7Lvs5GhOlyNp6pnlFpG50n3D3zNnxnSfePvf7Ca8P8cgRFaGRsUihsXwIFLKl5tdg8eU
 y4ZRwabxaX6bFk5khYjM9B0zGLGPbUozTUAsoz56QiRi+P3JaDIHqN7GLGbNzvQ6d/ppJy1b78b
 7F5poZTY8OmgWARlGKGCp8L24G801todtSj7ggCdIy91jaV1t3LR69hqCwL3UgyCI581JIdGBtT
 bxtoTVGP/BeazRxWHE0VKw7BBepW8A65MMQIgR5lgbrU1R+fZrvoCMMBHeLcDxJZSVwQ2ToYq+0
 eFvC4dBYJkMbpFxNkvIrC4axV9eoBKkssSyCVuT/yPaxh4N51T47udTgl63bZmaV88WqGYMZ5bt
 97faUtoxFKQeaTP9qdQ==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2709fc cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8
 a=DlBvZOd5Ovoc3NRVf3cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: pN0jP_26UtuHwgWUPIVmE0pJz21cor08
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190090
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6BJJaCN32565882
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 22:49:44 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10248

libcap-ng 1.0 marks capng_update() with warn_unused_result, and libvirt
ignores its return value in virutil.c, so with the libcap-ng
PACKAGECONFIG (enabled by the selinux distro feature) the build fails
with -Werror=3Dunused-result since OE-Core 5702c7b805
("libcap-ng,libcap-ng-python: upgrade 0.9.6 -> 1.0").

Backport the upstream fix that checks the return value. It is 8 commits
past the current SRCREV, so the next libvirt update can drop it.

Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 ...l-Check-return-value-of-capng_update.patch | 126 ++++++++++++++++++
 recipes-extended/libvirt/libvirt_git.bb       |   1 +
 2 files changed, 127 insertions(+)
 create mode 100644 recipes-extended/libvirt/libvirt/0001-virutil-Check-r=
eturn-value-of-capng_update.patch

diff --git a/recipes-extended/libvirt/libvirt/0001-virutil-Check-return-v=
alue-of-capng_update.patch b/recipes-extended/libvirt/libvirt/0001-viruti=
l-Check-return-value-of-capng_update.patch
new file mode 100644
index 00000000..ef36d02b
--- /dev/null
+++ b/recipes-extended/libvirt/libvirt/0001-virutil-Check-return-value-of=
-capng_update.patch
@@ -0,0 +1,126 @@
+From ad9cc99441a63cbddfc2c2ea25e48b868ade88fd Mon Sep 17 00:00:00 2001
+From: Peter Krempa <pipo@pipo.sk>
+Date: Sat, 12 Dec 2026 09:58:29 +0100
+Subject: [PATCH] virutil: Check return value of 'capng_update'
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Since 'libcap-ng' commit e076a6b [1] the 'capng_update' function is
+marked with compiler attribute forcing return value check, which our
+code didn't do.
+
+While there isn't really a failure mode which would impact our usage add
+the check as it's recommended upstream.
+
+[1]: https://github.com/stevegrubb/libcap-ng/commit/e076a6b5d0b655555bd0=
a346fbc78deb7142d67b
+Signed-off-by: Peter Krempa <pipo@pipo.sk>
+Reviewed-by: J=C3=A1n Tomko <jtomko@redhat.com>
+
+Upstream-Status: Backport [https://gitlab.com/libvirt/libvirt/-/commit/a=
d9cc99441a63cbddfc2c2ea25e48b868ade88fd]
+Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
+---
+ src/util/virutil.c | 57 ++++++++++++++++++++++++++++++++++++++--------
+ 1 file changed, 47 insertions(+), 10 deletions(-)
+
+diff --git a/src/util/virutil.c b/src/util/virutil.c
+index 2be9a460ac5..7f092f852c4 100644
+--- a/src/util/virutil.c
++++ b/src/util/virutil.c
+@@ -1295,6 +1295,43 @@ virGetSubIDs(virSubID **retval, const char *file)
+ }
+=20
+ #if WITH_CAPNG
++
++/* virCapngUpdate:
++ *
++ * Call capng_update and set error if it fails.
++ */
++static int
++virCapngUpdate(capng_act_t action,
++               capng_type_t type,
++               unsigned int capability)
++{
++    /* At point of writing 'capng_update' can fail if internal state wa=
s not
++     * initialized (doens't set errno) or if capability is invalid (doe=
s set
++     * errno). */
++    if (capng_update(action, type, capability) < 0) {
++        const char *capstr =3D capng_capability_to_name(capability);
++
++        switch (action) {
++        case CAPNG_DROP:
++            virReportError(VIR_ERR_INTERNAL_ERROR,
++                           _("capng_update(): failed to drop capability=
 '%1$s'"),
++                           NULLSTR(capstr));
++            break;
++
++        case CAPNG_ADD:
++            virReportError(VIR_ERR_INTERNAL_ERROR,
++                           _("capng_update(): failed to add capability =
'%1$s'"),
++                           NULLSTR(capstr));
++            break;
++        }
++
++        return -1;
++    }
++
++    return 0;
++}
++
++
+ /* Set the real and effective uid and gid to the given values, while
+  * maintaining the capabilities indicated by bits in @capBits. Return
+  * 0 on success, -1 on failure (the original system error remains in
+@@ -1324,10 +1361,10 @@ virSetUIDGIDWithCaps(uid_t uid, gid_t gid, gid_t=
 *groups, int ngroups,
+         capstr =3D capng_capability_to_name(i);
+=20
+         if (capBits & (1ULL << i)) {
+-            capng_update(CAPNG_ADD,
+-                         CAPNG_EFFECTIVE|CAPNG_INHERITABLE|
+-                         CAPNG_PERMITTED|CAPNG_BOUNDING_SET,
+-                         i);
++            virCapngUpdate(CAPNG_ADD,
++                           CAPNG_EFFECTIVE|CAPNG_INHERITABLE|
++                           CAPNG_PERMITTED|CAPNG_BOUNDING_SET,
++                           i);
+=20
+             VIR_DEBUG("Added '%s' to child capabilities' set", capstr);
+         }
+@@ -1336,18 +1373,18 @@ virSetUIDGIDWithCaps(uid_t uid, gid_t gid, gid_t=
 *groups, int ngroups,
+     if (gid !=3D (gid_t)-1 &&
+         !capng_have_capability(CAPNG_EFFECTIVE, CAP_SETGID)) {
+         need_setgid =3D true;
+-        capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SE=
TGID);
++        virCapngUpdate(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_=
SETGID);
+     }
+     if (uid !=3D (uid_t)-1 &&
+         !capng_have_capability(CAPNG_EFFECTIVE, CAP_SETUID)) {
+         need_setuid =3D true;
+-        capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SE=
TUID);
++        virCapngUpdate(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_=
SETUID);
+     }
+=20
+     /* We need also need setpcap to change the bounding set */
+     if (!capng_have_capability(CAPNG_EFFECTIVE, CAP_SETPCAP)) {
+         need_setpcap =3D true;
+-        capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SE=
TPCAP);
++        virCapngUpdate(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_=
SETPCAP);
+     }
+=20
+     /* Tell system we want to keep caps across uid change */
+@@ -1419,12 +1456,12 @@ virSetUIDGIDWithCaps(uid_t uid, gid_t gid, gid_t=
 *groups, int ngroups,
+=20
+     /* Drop the caps that allow setuid/gid (unless they were requested)=
 */
+     if (need_setgid)
+-        capng_update(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_S=
ETGID);
++        virCapngUpdate(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP=
_SETGID);
+     if (need_setuid)
+-        capng_update(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_S=
ETUID);
++        virCapngUpdate(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP=
_SETUID);
+     /* Throw away CAP_SETPCAP so no more changes */
+     if (need_setpcap)
+-        capng_update(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_S=
ETPCAP);
++        virCapngUpdate(CAPNG_DROP, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP=
_SETPCAP);
+=20
+     if ((capng_ret =3D capng_apply(CAPNG_SELECT_CAPS)) < 0) {
+         virReportError(VIR_ERR_INTERNAL_ERROR,
diff --git a/recipes-extended/libvirt/libvirt_git.bb b/recipes-extended/l=
ibvirt/libvirt_git.bb
index ccc6b0f3..951a0b7d 100644
--- a/recipes-extended/libvirt/libvirt_git.bb
+++ b/recipes-extended/libvirt/libvirt_git.bb
@@ -40,6 +40,7 @@ SRC_URI =3D "gitsm://github.com/libvirt/libvirt.git;nam=
e=3Dlibvirt;protocol=3Dhttps;br
            file://gnutls-helper.py;subdir=3D${BP} \
            file://libvirt-qemu.conf \
            file://0001-prevent-gendispatch.pl-generating-build-path-in-c=
ode.patch \
+           file://0001-virutil-Check-return-value-of-capng_update.patch =
\
           "
=20
 inherit meson gettext update-rc.d pkgconfig systemd useradd perlnative p=
test
--=20
2.43.0

