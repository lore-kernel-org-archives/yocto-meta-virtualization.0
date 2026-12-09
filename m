Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6895.1796810804735627998
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 02:06:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=EKPFgOaw;
 spf=pass (domain: cisco.com, ip: 173.38.203.51, mailfrom: csonagar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=1661; q=dns/txt;
  s=iport01; t=1796810804; x=1798020404;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KnQn4MyBDGUk33xRcjCtQ4CSjLXLhoLMLC0ijM0S9y8=;
  b=EKPFgOawn6iHd2HZ3BRYaiblpSQTOqYGlLx/I1UYz1aNi28nAKDEet7c
   H1Zgce93w4JE/BdtDhKOZbpcYyalfyI2G4y+gSzAsPWrSqyqLBYyUfJ97
   D9j/+5B+siLWd9DN8mSj1E23buXi4whEfphFpbeUDQHMWUROVVacO/0F2
   e1DnyszgLBJpSjUxNQR2bjeFVlFvWBBYcdJWn8k4d2q29nR7FVFnSUqQF
   +sBnHrCAvO0ua3mqeQlFnvgfyDYNqqF6g4smI+qyit+Xgsg92u5cK3dzx
   RKJeKFCwUPWLUWyf7op2Xb/iW0eahViTw8tIBZOOT8dhUR8lGF/pUHt2E
   Q==;
X-CSE-ConnectionGUID: OSO0a7q4SAGzDlCUCftVng==
X-CSE-MsgGUID: 0spbksBrRx+Fbe3zg0WI8w==
X-IPAS-Result: =?us-ascii?q?A0BXAgBDJxlr/9BK/pBaglmCV3VhQkmULIIhi3mSMxSBa?=
 =?us-ascii?q?g8BAQEPNxoEAQGTKwImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGXJBLARgBgTlEgwIBgnQCAbsOgiyBAYMpAYFU2UuBaAELFAGBOI1pd?=
 =?us-ascii?q?oR+JxuBSUSECXaEDgESAW6FeQSDLoFymD1IgR4DWSwBVRMNCgsHBYFoAzUSK?=
 =?us-ascii?q?hVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZeIYEGgXYCglCCAAIBRkEOB0VTC?=
 =?us-ascii?q?SVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaBWEIAg0McjkQMBwkLwUXJjwbB?=
 =?us-ascii?q?4EMJx0bFw4CKAYVIQuBCxoFB20HExgNSBEsNxUZBD5uB5UsgyB0GioBgX4Hp?=
 =?us-ascii?q?h2hEYQtjCWVOxozqnOZCKQPUIRrgWg8aXBNIxWDIglKGQ+OYNIfJDUCOwIHA?=
 =?us-ascii?q?gcOAwuTaAEB?=
IronPort-Data: A9a23:78ZvXq41uHd4MoGFb2o6egxRtG7GchMFZxGqfqrLsTDasY5as4F+v
 jQfWGiDM/bYZWKjKN8iaoSz/E0F7Z6Bz98yTQc5rHo8Zn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhMuvrawP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eGrY/ou8oGD113
 NMKBDQmUzuNm9ywz+fuIgVsrpxLwMjDNY4F/3UlxjbDALN+HtbIQr7B4plT2zJYasJmRKqCI
 ZBENXwwMFKaO00n1lQ/UPrSmM+jnX75ejJRsnqepLE85C7YywkZPL3FboeJJ4LRFZg9ckCw/
 nne9WfiKAsgJJ+xwzfe4H30uc6fgnauMG4VPPjinhJwu3WWy3AaTQMXT0emqP24mEeiWtVZA
 0gV4TY167k1/1CsVsP6XRCzvDiDpBF0ZjZLO+Q38kSJj6HT+QvcXjdCRT9aY9tgv8gzLdA36
 mK0cxrSLWQHmNWopbi1r994cRva1fApEFI/
IronPort-HdrOrdr: A9a23:+JgPh66rpH21jDXXSwPXwPjXdLJyesId70hD6qkXc202TiX2ra
 6TdZgguCMc6wxhO03I5+rgBEDoexq1nvRICOIqUotKMjOLhILRFuFfxLqn5SH8ECvj8eMY/6
 Jhf69iTODUNzFB/KPHCM3SKadG/DFBm5rY4dvj8w==
X-Talos-CUID: =?us-ascii?q?9a23=3Aou9lS2u/BMT9JhQg69Xhe5wX6IsCSVqFxSjJf3S?=
 =?us-ascii?q?RJnRFTJaoYlGMxqVrxp8=3D?=
X-Talos-MUID: 9a23:MAUG4AoadQLV92/WaNsez2l5LM1r+I60MlBOv58L4NuLbRNRayjI2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="65456385"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 10:06:41 +0000
Received: from sjc-ads-12225.cisco.com (sjc-ads-12225.cisco.com [171.70.97.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id D3B0C18000449
	for <meta-virtualization@lists.yoctoproject.org>; Wed,  9 Dec 2026 10:06:40 +0000 (GMT)
Received: by sjc-ads-12225.cisco.com (Postfix, from userid 1845820)
	id 8569CCC1055; Wed,  9 Dec 2026 02:06:39 -0800 (PST)
From: Chaitanyakumar Sonagara <csonagar@cisco.com>
To: meta-virtualization@lists.yoctoproject.org
Subject: [meta-virtualization][PATCH] python3-webob: remove unnecessary sphinx runtime dependency
Date: Wed,  9 Dec 2026 02:06:37 -0800
Message-Id: <20261209100637.130500-1-csonagar@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-12225.cisco.com [171.70.97.225];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.97.225, sjc-ads-12225.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 09 Dec 2026 10:06:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10219
Content-Type: text/plain; charset="utf-8"

webob declares sphinx as an optional dependency for documentation
generation. It is not required for HTTP request and response handling.
However, the unconditional runtime dependency on python3-sphinx pulls
unnecessary documentation-related packages into target images.

Remove the python3-sphinx runtime dependency. This avoids installing
unnecessary documentation packages, reduces maintenance overhead and
decreases compressed rootfs (.tar.zst) size by approximately 21.5 MB
in the tested images.

Declare python3-datetime, python3-email, python3-html, python3-json,
python3-legacy-cgi, python3-netclient and python3-threading as explicit
runtime dependencies to ensure that the Python modules required by
webob remain available independently of the sphinx dependency chain.
legacy-cgi supplies the cgi module required on Python 3.13 and later.

Signed-off-by: Chaitanyakumar Sonagara <csonagar@cisco.com>
---
 recipes-devtools/python/python3-webob_1.8.11.bb | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/recipes-devtools/python/python3-webob_1.8.11.bb b/recipes-devtools/python/python3-webob_1.8.11.bb
index 352737d..09f5204 100644
--- a/recipes-devtools/python/python3-webob_1.8.11.bb
+++ b/recipes-devtools/python/python3-webob_1.8.11.bb
@@ -12,7 +12,13 @@ CVE_PRODUCT = "pylons:webob pylonsproject:webob"
 
 inherit setuptools3 pypi
 
+# Python modules required by WebOb at runtime.
 RDEPENDS:${PN} += " \
-	python3-sphinx \
+	python3-datetime \
+	python3-email \
+	python3-html \
+	python3-json \
+	python3-legacy-cgi \
+	python3-netclient \
+	python3-threading \
 	"
-
-- 
2.35.6

