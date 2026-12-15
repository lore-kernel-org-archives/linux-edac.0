Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376593;
	b=5PoYMDsIHKr9TnS9f8nWKEhmr/fD+ZJOUopoS4F1s82rSUW7Ll65K0NEgzY2yVDaxWh+
	 HgA/LiP0xqWf0QGW9WZL+taZz+et+gxAzkGlgHDi1q0EqTDji9A1vTFIkWbx+kmFgJdjc
	 o3WzT55hdGVBkCKoyD/i/jpv+qIeDmXvB242W2Dq6l4aMs1xXCXyZe2ySZeuoBq5MIxiq
	 wck5KdibLZipAEVo52UEhP+4IM+vD86vgHiEjckuNZNYvsZWVcRSc2c1xta/9fbZhm21b
	 no1gZutQeUgcUBgBaXsMXZZCfMJavciHQ4JLJopCzTCxD7BDFfqEJdZVhoSmOP3g8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
	b=knnbJO4BhXRQy7Ka2p3wjPOh85imtmrXXHFZkA15O/xC1RVvwngk+D3Bcm2jXZk0Fw9b
	 yvzmyUh1E8isNBZFtLBNN361sN0oNN82708YUxs1nJRrcBEiWs5yTv4ng1pKu9J9msPb5
	 rck8jA4j7CrPpRS2mfz5ODn1j7X7X0qjS3nKNBTUnbtyknj4X/On451k/+neOeJ9TkCSa
	 miFFIN9xUL1y+RxZhnmqygTExVXsC8YKZSmgXFrSVCVKop9I6VfWo7a2CXFv5+0+XiNk/
	 zuzNoKNWjk17J0X4ZZI8Fbx+JWYCtGyMvEcnJsP2QKp8lLhsE+OHseriHEaQiHNPcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AED3606A331
	for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 23:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AED3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZ5I1E92
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71c802b53deso1064931eaf.0
        for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 15:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376592; x=1797981392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=KZ5I1E92Vrvsqt1aPjKHCVUKIyV0bBYy5ErwAuelro19AWe7nvAH/oenBdYseg5UKt
         ERLg1kkO4+i5cAjFmgJVVDFc28b5A4g2y0EbKInF9gromMlOBv2evsJSsDFINrmh9Wdf
         eHvSDvzLTXOvBsASrqSJK1woA+bcwoMPL0uNYX0+FuQl3BdwbftLkE0vE2iUnuWRDc+4
         9loxEREAEnth427VK8CJAIrZvEP5tyWj7PZtwHMNIlXRUG+8GwPgsIiEXv1z8xO/mT/A
         zr/xPGose6RuyhgwZekD3CCLhzEpIX462JZsMTgTVdewa5zmfXNbGy+rxfFJR8Iw3f4h
         MceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376592; x=1797981392;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9mZvxQE3IUvNDpNqsj0szLehSiuZkobv/P7AbCJE8w=;
        b=jAI2h36ocuKe0K1pDzDJNThlIjX39g8TsSCPnhuryUfx9wWTupDj4fErlE14i1q12l
         i/+cxEd0XGeueu9Q2lgI92WLXdNbaMbDM0F/WST22nQenz1zoudLkxyI55ZzQTIgg5bh
         0cLWwLT8SaTPScgFCunDW19lkhp3yMgKAN+WzYNHZsLVLV2EpTz9rTdMm1EjB9B11p6c
         Kx6X1GKQWxqRfRNxg4I4CSVTCxNMp7Jg16t+q+C8LUQ77swzSB8JnN9GIMQVmImn3xUC
         rohVb9d7FQrn0FcdKrinSJnptYo9OFaKOc+Qe+zA3Ro6pOeGXhL2tULAYWlt1wArPc9y
         CTxA==
X-Forwarded-Encrypted: i=1; AL+hErHFWiGpHjyaS2zf6neuYWM63jCm0PRA4dfIBKbeOizinBH5LYVrJz0y5QIqBmm6ba7aNvYNOigGeGrt@vger.kernel.org
X-Gm-Message-State: AB4q+uFXKkdD3k0JHEom/5gB4hhgMlfr/bLAisKCo4ajHnD6HruEyjtq
	sx1pNHF5eQdFqHrew5jWRIu05IK33JMKupYUE7Nsi9l7QXwtGv43zahRnLd/l2Ie1vYlPeA8Qpr
	149s7QC3dw4GgRBzxxjaHf1RVB+bFuRd53g==
X-Received: from jabfs7.prod.google.com ([2002:a05:6638:65c7:b0:622:e2ef:b207])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4104:b0:716:d5d7:6104 with SMTP id 006d021491bc7-71ff1f2598emr234846eaf.15.1797376591877;
 Tue, 15 Dec 2026 15:16:31 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:30 +0000
In-Reply-To: <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-7-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231630.143220-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 6/6] PCI/FLIT: Manage Flit Logging on Endpoint Upstream Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A few things I noticed on Endpoint support:

- Strongly seconding Sashiko's vfio-pci catch: PCI_EXT_CAP_ID_FLIT isn't in
  pci_ext_cap_length[], so unassigned_perms leaves the capability raw RW
  for guests. An untrusted guest could set trigger=1 to spam host AER or
  flip SIG_SFW_EN.

- Non-FLR resets: the commit message notes FLR doesn't disturb Flit
  Logging, which is true, but pci_reset_function() also falls back to PM
  reset, SBR, and ACPI reset (and DPC / bus resets do SBR), all of which
  reset Flit Error Counter Control to 0. Because flit_service() doesn't take
  pci_cfg_access_lock(), AER servicing can also race with endpoint resets
  (including guest-triggered VFIO resets).

- Defensive check in flit_is_endpoint(): per PCIe r7.0 sec 7.7.9 / 9.3.7,
  the capability is only valid on Function 0 and never on VFs, so guarding
  !pdev->is_virtfn && PCI_FUNC(pdev->devfn) == 0 is cheap insurance.

- Same pci_flit_exit() / kexec teardown gap from patch 5 applies when an
  Endpoint is removed or unbound.

Thanks,
Priyank
