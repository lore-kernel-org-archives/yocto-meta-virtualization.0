Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7058.1797638449507272828
 for <meta-virtualization@lists.yoctoproject.org>;
 Fri, 18 Dec 2026 16:00:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qi32bU9U;
 spf=pass (domain: gmail.com, ip: 209.85.160.176, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso16990661cf.3
        for <meta-virtualization@lists.yoctoproject.org>; Fri, 18 Dec 2026 16:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638448; x=1798243248; darn=lists.yoctoproject.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LlODq79FzUnGGr07ZEQwekMYkbkJ71EzA8DNHFOgrCk=;
        b=qi32bU9Uo+NO+7OjD36CQ8KgXBCfPHLBhmVdb0vCMJdlWf3mCGry0GuUVF7IH6SQCj
         SPxI9beuCODooy25/lEsDbVVHiEMdcYoiusUdCREzV2Wnj/bNvn9etoxOblH/vUb7T8R
         FnhAupXLYwuOAenXfEcmSkHp6kJ7Q1O5Ys6iFcmm6WYiUcdGH2XL6KqE/Jm3X3Fx2uox
         Oh1W0bUI0c0B05e6DpYz9BpE1FVXqMg/fMbrcpH/j1boELMVVGgXvhQcmPxqyh/XUR1J
         a45ut0sBVzN2JozKVd1xK4kLS5P3zjpN/sfnEl2zlO/WwNV2ZCtL0rd01fH7dwD5Sk6A
         /j1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638448; x=1798243248;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlODq79FzUnGGr07ZEQwekMYkbkJ71EzA8DNHFOgrCk=;
        b=hzpA1/Mqo/na0Hq4Av7ovfvd0VGtWmmbh036ErCJROPOoU3K90p6S1B4u9S03Hdn+L
         sT+HlJ7BUo3lHUc+VtQiXQ1pKnJOcLJroVn0aZxLHMOSMU72UAEqTFuLiu0u035w1cHQ
         syS5ZYQNNLZeVNBHpH47pZQIpwcfDiGp/sz1Kcajl8bxW8y9pP5hKxWvNgwtpoFcWbEA
         shST2fW/a0d07dxqcqUWKYFV0bP14P7czNRC8KzR5/EqOqEjnSJHI+mhTNsykLs7YRvh
         t9lS1p+bhxOFsDpkMH+SDLVN7qloM5Q9IHh6Yabdtskjc/BoFGIbpORgBka9OshR6yd6
         Y/sg==
X-Gm-Message-State: AB4q+uEbrngpUF9KQNIe6tJaMLuFXA9KH/GEuVPjGEeKaC9g9wnLoI1B
	fF16IHrDUXnmaWAzbXnnKNM9nlcSo14qC+uWeXvoS3fmRQ4Gd3/6yENYgsct/o8D
X-Gm-Gg: AZFdTZeekw118OuI2c/KxgOsFnFo/paw21d28d6X9+Huc0pemBCOG6NCyHesWgIAMWN
	XhOsKC/M73nMD/YAv5Cg68PxnHjYtBNInl1xgh4soNNanLV9/rsK7TzOsphR4HDmJwd+g9uEF/d
	2jh34U0cYBtLyliCZzlX4ADdOFQQ8Vt8oxiZyAhZshV97TQ5MSELo+7CTbNO+3DfzcszCTqb3p5
	+6l+jjIk25NJ3yIJN3F38hc7EmT77RPWL4Kkvm4hAe8YAeLtwnC6mXII3TJ3n25zDbAxvBRUPR1
	ntHP4bYs/hafqWmTD7IKtGoA7HglrBtG5nDBlFY5Oxr2rZeGft5QlhQcVqOBzwz0yxHce3PjyCL
	sYh0Xgf+On1lQJOMxVEP1VN9tyTq9+4VJHriT9nTzGCa3BDOldlZDbStdWPXpB6rW+61q8XRj5s
	CR3c8OS+JBDzIDxEyMZKFssZp3OHfrYxLtyj6fIesO3sFTkdavcVks+pgCq7UVUSG3ACXtWG3TI
	FJjZVyFo2ZPALu/Ay687hHX2hqy4zk4f9ebPnI6XOe8BQ+dcJsT/LcaAYsxF0PmxIKpFeajPtL5
	/02tGUA0iXbuGhJ4Mbsze9lc0QnPQ4KoxPun1YoInG4zFSqLQJF1XznLinzfwXR9Cw5X1TtqVU0
	lCLYBPJzdsvUZrlDXgelGDya1x5G5naOpAOmopec6b/r7Kr7m/88VYixQRXEF0BfTOj2K/tc=
X-Received: by 2002:a05:622a:8729:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5606a688d68mr2631091cf.16.1797638448277;
        Fri, 18 Dec 2026 16:00:48 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a698462sm1173461cf.29.2026.12.18.16.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:00:47 -0800 (PST)
Message-ID: <6b25c92f.a56822fe.31734.97fd@mx.google.com>
Date: Fri, 18 Dec 2026 16:00:47 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: nirameka@qti.qualcomm.com
Cc: meta-virtualization@lists.yoctoproject.org
Subject: Re: [meta-virtualization][wrynose][PATCH] libvirt: disable secrets
 encryption for embedded environments
In-Reply-To: <20261211222742.3735586-1-nirameka@qti.qualcomm.com>
References: <20261211222742.3735586-1-nirameka@qti.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <meta-virtualization.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-virtualization@lists.yoctoproject.org>; Sat, 19 Dec 2026 00:00:55 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-virtualization/message/10239

merged

Bruce

On Fri, 11 Dec 2026 14:27:42 -0800, Niranjan Reddy Mekala wrote:
> From: Bruce Ashfield <bruce.ashfield@gmail.com>
>
> Libvirt v12 added encrypted secrets storage using systemd-creds. The
> build-time virt-secret-init-encryption.service generates an encrypted
> credential via 'systemd-creds encrypt' tied to the build host's TPM
> or machine key. At runtime in a QEMU VM (or any different machine),
> the credential cannot be decrypted, causing libvirtd to fail with
> "Invalid encryption key for the secret" and refuse to start.
>
> Set encrypt_data =3D 0 in secret.conf and remove the stale build-time
> encrypted key file. Embedded and QEMU-based environments do not have
> persistent machine credentials needed for this feature.
>
> Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
> (cherry picked from commit beb966e84df011f8039df61f24d941345164a2a3)
> Signed-off-by: Niranjan Reddy Mekala <nirameka@qti.qualcomm.com>
> ---
>  recipes-extended/libvirt/libvirt_git.bb | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/recipes-extended/libvirt/libvirt_git.bb b/recipes-extended/lib=
virt/libvirt_git.bb
> index e42bb400..ca44e9c7 100644
> --- a/recipes-extended/libvirt/libvirt_git.bb
> +++ b/recipes-extended/libvirt/libvirt_git.bb
> @@ -219,6 +219,16 @@ do_install:append() {
>  	install -m 0644 ${UNPACKDIR}/libvirtd.conf ${D}/etc/libvirt/libvirtd.conf
>  	install -m 0644 ${UNPACKDIR}/libvirt-qemu.conf ${D}${nonarch_libdir}/sysu=
sers.d/libvirt-qemu.conf
> =20
> +	# Disable secrets encryption =E2=80=94 requires systemd-creds with TPM or
> +	# persistent host key that embedded/QEMU environments do not have.
> +	# The encrypted credential generated at build time cannot be decrypted
> +	# at runtime on a different machine, causing libvirtd to fail with
> +	# "Invalid encryption key for the secret".
> +	sed -i 's/^#encrypt_data =3D 1/encrypt_data =3D 0/' ${D}${sysconfdir}/lib=
virt/secret.conf
> +	# Remove the stale build-time encrypted key so the init service
> +	# does not skip regeneration on first boot
> +	rm -f ${D}${localstatedir}/lib/libvirt/secrets/secrets-encryption-key
> +
>  	if ${@bb.utils.contains('DISTRO_FEATURES','sysvinit','true','false',d)}; =
then
>  	    # This will wind up in the libvirtd package, but will NOT be invoked =
by default.
>  	    #
> --=20
> 2.43.0
>
