Received: from sonic316-11.consmr.mail.bf2.yahoo.com (sonic316-11.consmr.mail.bf2.yahoo.com [74.6.130.121])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14709.1798636175201973165
 for <meta-virtualization@lists.yoctoproject.org>;
 Wed, 30 Dec 2026 05:09:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yahoo.com header.s=s2048 header.b=GnDk3I2O;
 spf=neutral (domain: yahoo.com, ip: 74.6.130.121, mailfrom: eduardo.f120@yahoo.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798636174; bh=5NFPaRCFndS7ZI+RU/JteTrMH6RGWIwDGVKFRxHEBxM=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=Gn
 Dk3I2ObQAvg5DtL7p7m37odgVN2xErIRpfFDz6qlANtOIVeg5bpQotLPuxCvNBw7Jvy/YEgd7zEhe
 OzDKhAGFKhWe36FrDwMmKlYxqvCIUNur1VniHUSQWU2ElGvrsR5lxj9xoIIycJ1fybPUyXBv5UzYo
 jmu7WpcFT0Nef+4wzVLmn28QQavXDN519XcZ1szk6psqi50La1thmM5wwkmnjXcss3veJlonyWCmw
 yvVtsoGQMu3I4kJChOqVfS4TT7EEUHCzWseVHcOmIXkRETgznOA4kR5tDOs6pqsXEgbA2Ox97smZt
 n2dvmJtfeR/iqsid/rAYYa57dgJ41Ihw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798636174; bh=1wyxpDfjup1M3kUH8sKZeM4rgExB3cxukZRqBiP43/i=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=B7Qh8WlycPRQW79JplghfWAEZSm
 dOUyLxxz5rpv4c/zPxwo1N/CTmGV39xCkHHVFbrBgLoN9lNKzJPMN9qPtg9ZhuLQFUTpTcn5nV1QK
 RkMIX+6B31ov8N/R3Ln9q2oYCddMcqrwmuudEqQsoYvFENt6RhmePUoyScbMytrcX6Ar3B0ccyXf1
 Klc+8WZR0emJEZObROL4iBtx+Dd12igoteKyrPVlvEnHFpbyNV968lRxNRNRkQPWbDdDeeVgn47/y
 kompbP/4K9/8vQy3e0pTOvBCqYkI++Q9eK0JOIDrlinwb7S6GdfomFNM6E5Hti2uwz+e93IQSsNqr
 PEszONg==
X-YMail-OSG: VrRkEhIVM1mWRx6_LEBI3.cYz.yrhuDnEl9d7zLfDr17zQaEyBCSb3p9mmlsvnN
 0AZYmWEECjkRnttZBgYbrZ6D5oIvVFFbLY1_ZorcWfZao9jnrSnihVqsFZIajy5SxwxAikK8TG.L
 7K5RXRhXxgbIBi79MA4dFrPXnMDLPC6edAQnWqtPUFeWuGzTbxe5CxLLDHV0JwcgpksPB.cp8qhY
 3iqEcQ_l2DJ.WHXTa4FFjDRzgS.EvRUBGz3hmgLJ1d503XdJhL7F4HacbXe.VzIAu_YGNU4VltSP
 B0AJOjXRwN0p.H.a3thYEf.yrS2K4zWh3ILZAKS6zrx33A1528W1W0Q5eAKnV5zVCO36eIrMRhmn
 MjSiRt8__erG.PGOCd6Ycq9A83F9X3aq9tD.l4.9IXEvNO5gWOUo1qFAzu8qkkhc8FpKNQ54EAJk
 uRKE.EJA8rN1AXXH6rYgWEZWuV33N0mp6rNPdtaY6qaijIrqHfbpvtPAmJ91Sv59VAtE8kzjbVs9
 ECJ2gmPyOI1qDyw5BSdYxr7KdGngjTPa20h_JSW0lceATuxWnmOPOYu5opYhbffmCpXybHGJetr.
 AcgmjYKxCrbQyEkcixfBC.5c4f6_1DrcLXnlpf.ayo1yYMoaxMLbsLtACoCaxskJwxIEbqfE9Kvp
 1hQwxWOx8TeZEZZBWxCmk1jDjWiMz0pYDZtk06Aj89bKxBkAGxB57uhreKIzhaf4HEeOiGGOv5Tr
 BjMcSi_xXczybvG83GoVuAdTs5wdz5k8567CN3sFy6V8W6he9X9YtqlAwYUxfKLjyadeN1ozCYgi
 SXawiU_lUgbDuSAae8pppghoJ1V2DA_B0qq4_OXxmUGaE7dKU8p7eT44_Da8zrgqVMt0eSuYkMM_
 qosaQGPk9dnIWAt5Jfkd9ajzxQeiIKnq_IJOygadPqEkD1wmSuTCv0W5bfx4XOmBHN78Nqy_CSZ1
 FHhIYWun1964XRg7PH4M.1OAQfY0o8uDDgCw9EPjQQk07w0h70R1IgK88xTUNChSCpJ9bzyA14Xd
 en9IeOFliApsX1.JE6ed0z5mbb5uexd3MqNGbtVDIRu6l6QPtWynvnPTytFsSH_1ym9GJsrtILA3
 zH_Ydw1bOxH3zgkMuM2DhKdkatMzt8ojuPMwYda3DQ0m8NWOEZPL1L.1xsb0bhI6aiY33aajvRLL
 xDzAZvCAIinUXF_BK6LtIvHnKHyiiGUTkBYUK6ydmZSb8LTkgKqLrI4l3KDWYVRMSy87j3ZZBHTe
 BzXe8vw9cNL1n1i8zKwo4vA0z2qOoAfYTPrq3NRngOuvRZEO5rcIUmYPZKv9Qamkbx4jYxfCIHWp
 kM6OYWQLqpYnm5bXGS2Un0DwW.zl6iCVcpPzeqj.H2jwAV0gtbdP5ZGW66QudmyJb64bO3gzKF4h
 vUhmVvMR_EogHhR9S0vvVzz6IQe8t.4dx65lBdPw6GJO5rOYkb5VGNFmnTT0izHOHRdeS4vkXQI3
 UrgWgcodyckzUi4amNKvkeBIhxsRFE5eoytqwI6W9buez9Wh1mMUsxdv_q0VVyi1T3ggaT6ReU7W
 R7rYq9WDLPpXHLVV3wYVZy4DCf5.4T1ub25LVAsrbNrvOBjLgCosFAZf40PHhGVDN78PBYrdxocV
 UrPv4jDPbF5r4rtcO.wg7uM3hQfuwodNKes1A0WebFZfbVHBcLCZXqKuZungOnh78PFIE4tkUiMF
 PBloYGUzqLE6LJROGJSNv4fxAdk3xYikGYNzo1rBCY0GGfyKSnYEMnkuEcqxdM7WZ7Iq4c5s2RYW
 J8b9TMoZ58bHiriq55xUeKO7cRpQJesWuxLeufjaSDLRyHCtd0vpJQKi0PfFDF8GnP2UTN.CEIYF
 9bxR_yyCPZU5XP1PybtcqNe.h3wd3iOkDDsjnSryn30N0R4kWEr0RAR45jNI6C0PauKl14JhEIe5
 d9NIeuUHTjMQ_7_Tozq6iAlAwnOwYnZ.qVObuMcLD3Q04j7DjyQmgAlbaKct4XglRFELU7wNuaPj
 pCHdNZpNtx7DpnaWFqcH8ATdxhllIEOmfF_rneI3YqyTtBmf7ApKqBQ5Rqk4pRDE361LOg5Llczn
 SO7SxbwVLR5VJ_lVtQHX.Movhm1D12TiR0AtEBdIZFsKKO9VMJevGmG73sFgzpHL_6ugsVjTcwsF
 FgjK1YPsHwsxxPjSujXKOgPWC.zgSz_SU5aFpbSEcrtV9orf6t9JtunnS9lhsNKHpUTQ5S98CU0j
 tQi9qBaopkhCDZpl3vlBiFFgyroQGxtHCKU9YiZfN3Or6G89vBEKfZ8V8Hy9PM6iWm1Y2KveQPN0
 yjb2SObjLdbk4jqqt6PE-
X-Sonic-MF: <eduardo.f120@yahoo.com>
X-Sonic-ID: b074d979-f041-45ff-817b-c47f1e462e7e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.bf2.yahoo.com with HTTP; Wed, 30 Dec 2026 13:09:34 +0000
Received: by hermes--production-bf1-8768df57c-4wzwx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 4c3e312ca7f36f62ba992c61b17d8cae;
          Wed, 30 Dec 2026 13:09:32 +0000 (UTC)
From: Eduardo Ferreira <eduardo.f120@yahoo.com>
To: meta-virtualization@lists.yoctoproject.org
Cc: Eduardo Ferreira <eduardo.barbosa@toradex.com>
Subject: [meta-virtualization][PATCH] docker-compose: point the version ldflag at the v5 module
Date: Wed, 30 Dec 2026 10:09:04 -0300
Message-ID: <20261230130904.814228-1-eduardo.f120@yahoo.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
References: <20261230130904.814228-1-eduardo.f120.ref@yahoo.com>
Content-Length: 1114
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Wed, 30 Dec 2026 13:09:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10259
Content-Type: text/plain; charset="utf-8"

From: Eduardo Ferreira <eduardo.barbosa@toradex.com>

Compose moved its Go module to github.com/docker/compose/v5 in 5.0.0,
but COMPOSE_PKG still names /v2. The -X flag then sets a symbol that
does not exist, and 'docker compose version' reports "dev".

Signed-off-by: Eduardo Ferreira <eduardo.barbosa@toradex.com>
---
The wrynose branch has the same problem with compose 5.1.0, so this
would be good to have there too.

 recipes-containers/docker-compose/docker-compose_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/recipes-containers/docker-compose/docker-compose_git.bb b/recipes-containers/docker-compose/docker-compose_git.bb
index 61f4a6d5..4bd4a1a5 100644
--- a/recipes-containers/docker-compose/docker-compose_git.bb
+++ b/recipes-containers/docker-compose/docker-compose_git.bb
@@ -37,7 +37,7 @@ CVE_PRODUCT = "docker:compose"
 
 CVE_STATUS[CVE-2025-62725] = "fixed-version: fixed in 2.40.2"
 
-COMPOSE_PKG = "github.com/docker/compose/v2"
+COMPOSE_PKG = "github.com/docker/compose/v5"
 
 # go-mod-discovery configuration
 GO_MOD_DISCOVERY_BUILD_TARGET = "./cmd"
-- 
2.43.0

