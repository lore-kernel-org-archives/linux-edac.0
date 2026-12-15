Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376580;
	b=OPN3jTDtqK9UDDf/AxiiMmXiJWImyIf4xmjpB2IS0y8DaI52d51/DfheK8Y+RBwWGudn
	 djird9H58ySyhgbEzBxhW0r8tHYWMEG3P8QPrf9JYrSHVaB9oXR1m815MPmmPp5WjPKB3
	 hpOK9W24QbvySEqGdlKLyzwvO+NZHgjHGDr8US0zm3VLmsKCEBtD4EHWgnIa3xRf61f/C
	 K7C4rgC8/ftEBRjTZO/bJkroJ/STweQsxpD73KF11ZRaEK0xZ4wHmMgGm9LSmIoDoZcCy
	 Cm9YRjDkpzdFpCerVTDio698zXKlUc/0uw9XC/WBXzRjcRO42nAFQKc78jPJvhusojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
	b=gYamX+6a54eykfZeVUxB2nSWhNyP3x/pTMHjgfEzoLaoHtXGwvy1uSBXtj5xWWnvgc1N
	 dG5weVv3lrDRm+rMqGlr5jZayqp+f4a2mrUwJU025fn8r/4PV2aTcXDkWUL9odO727SVg
	 jraszroKwL2tzXbsXNBwpBvp6D8kKT7eoxFCaTZ8WKXbFdCDlrqeMF02gLkrCQcOr587g
	 qziQ6NixnVPwjKju0bA58hTig5fBP6C0rgmgBj99UP7wuIEUO2JlrrRwlXxMLTxf6j6vW
	 AukTjrGgQSY7R85w2usiuG4nF5vCkiPyUfyr/nJmWjMQELbjfHmpk2uKpIaC3IFlz1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D16606A324
	for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 23:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D16606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1320936a91.0
        for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 15:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376579; x=1797981379; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=NeJ3HOx8E78yerwFGBZXxS3fakBNV3yz/lVJzFbPk26t4QdK74OMyM5DX9NLbxoAfN
         M/7G5RqgKGdfEYVRGkn7JpFpymE5ERQLOSEZ0VWqFDGv7VmdQWmdccguPd9Obf3JsPVs
         8tqT9ApTSU01eR1nMZmW8V6OCF2FZp33mNZPqP7Niloyr2Te6DGu9ak+6GxwgT5Jh8jt
         zXnbCp2ljQQYLI4SUOoI1zwR81umwegEZlhv3l7B49viBrVIp3yYcMdJQ/K3S/4n24iK
         mgUFLCJHUBzrzvZqvMRguKIeDBKFU2J3CxRq2MxlLxNIByOCVpSkfKw78n8zFkhEja4Q
         GmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376579; x=1797981379;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=cXmta3tFVB/4U4KcLPEBf9ficG5t8E7i4J/Swp0tNGGR1a86ZIn262uKobm22LEJPN
         ivxghq2DA2Hgns+H8HKFuuA5WbXrEZch1TlImkSTlaiu78OZHh75hBjpSTqBwoEUPyb9
         nvzuKC1VatESwJGmJkqYqTIj2d/N9hUfLOLeH23XGNqaa5pDcKHa3aAsXyrHZErKz8xd
         Xyhqhxctxfao9yLXzqWT/+hL92b3ql5edLjOM285n0PxtH8w7mAfjfiYseSL7OAlBPzH
         voCqB2UDYxocFGvS9s+ro4KQHktPihIFxp8c7SFH/YxTE/D8ll2Z6ujAW+fsnYfUtBUI
         U4qA==
X-Forwarded-Encrypted: i=1; AL+hErERk8DDellaDU503vrT3zfCkflbMA+qHe7vYmvZ+Gu0zTNzbw+6kWIQH+ICHA9pQTqh0laf0mYgvECx@vger.kernel.org
X-Gm-Message-State: AB4q+uFzJRqwmu/v02nEyvWM5bmOmZ9Lz61ZRe+BEhReswXwo0Qy7ZuL
	+eAjQCwAZKUm+IojtdC4S4EUf5r5DMbQRKtE7e7NEOv59nDYxksoofeu6wBqXOLroQIvAerSQYl
	ZuuzP4OqOY7Mnbgx9kCyUur9en+S9zaXf2g==
X-Received: from pjff13.prod.google.com ([2002:a17:90b:562d:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b83:b0:3b9:47d2:ebc5 with SMTP id 98e67ed59e1d1-3b94c958b7bmr127477a91.19.1797376578856;
 Tue, 15 Dec 2026 15:16:18 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:17 +0000
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231617.142360-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

Thanks for working on this. I went through v3 and left a few comments on
patches 3-6, trying not to repeat what Sashiko already flagged.

One general suggestion: consider caching pdev->flit_cap unconditionally
in pci_flit_init() (like pci_aer_init() does for dev->aer_cap) while
keeping flit_info allocation and counter setup gated on flit_is_native()
and info->err_cor. Right now skipping pci_find_ext_capability() when
!flit_is_native() and clearing pdev->flit_cap in pci_flit_exit() leaves
flit_cap unset on Cap v1h Endpoints and on systems without _OSC bit 11.

Minor note: on pci/next, vmd_copy_host_bridge_flags() shifted down in
drivers/pci/controller/vmd.c, so patch 3 will need a small rebase.

Thanks,
Priyank
