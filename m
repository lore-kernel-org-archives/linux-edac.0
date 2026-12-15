Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376591;
	b=uXr97tZ/QSnO4j4nlbPq5mEQjKG0d1aKgxy9T2r5EY18YerljUHnS/YhtiZXA0n0tNpo
	 /T1EchXtpHtAFTZomGlvQScyMZPe1YY10NAb8LBIxFneNszrSrOV6VWEE31DOcGxdBqQ3
	 35FUOjSvJxeI4Db4Px0iZmnt4kOx1UiDzJ87b/llOOXtSszqG5kbp5rYhk9oG9a4hS4Pz
	 QerOgvHAEHLFMLCV89axMj3D3wYYRCqiu7npPe7qkECfnTPYJHOIaSDwA0tDDU8ssmo1F
	 zjgCz1wrNwfei7RhBXZCKTX777w7chac4f8bJ8AccA6VTYJMUt3JMmmDB1YXpRvIXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
	b=SsEvrAEQv6+aNsjCb5RqS21m8ajVMEMYwbtrNKfaJs0gqav7S2zThg9KBuhzD7vVJzjG
	 Jyxe3vKlLMuL9PVVRgTnCQ/CKEHl1CGhkpX6YqHOajGREO7HPBKsI5CdxJgoKyl5TOzlx
	 8GzK5mLdQHN6Cna3nJ0n44QdzM3eef9cFZrTmkrqXYHK2i+GosSpSmnes+r48GcqJzhNX
	 widKUD3GB6ciLH1oBpjRF8pjnApPgfvuzCC0AjoWj5tEhso+xy9kS1SEeaO8yLO+ar12v
	 T5cWuHHtj8PFN/KJzuVL6vI+mDxmhYDlS6+fxPOD+rP0AlHZivimtB+GTv4p9lV1n5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95674606A31F
	for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 23:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95674606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GuUT7zSN
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71e0362f735so942054eaf.0
        for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 15:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376589; x=1797981389; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=GuUT7zSNhrGr3dW04foYtTRm2ybGGiQYr8TtF+/Isgs1IbChzWy79b91ilexOBNGlW
         L8FYctTJBgWbEChKAF1hku04fy+KF53SwJ3p38d35pncqfBXY4skE0agSOij1d7m+N8f
         sI56YFiG5aEgTaWUk+30xn4osmaPZ7RxB4e2+Ve7YA36MEXjYHnXKc0gEqmcTPSDcPjS
         OF7NjqKKdG6qzMEQOmQ6w3ScWGrIf1y6TsCFLi6IZg7usmA1bnO+KV1uy7wrmRkzCByp
         EB85IduskkhzxVYfgXceWFld8ObVBYfx1qvN/BC1zlmn1uSh4I4oqlEBOqC8GxcLdDr4
         XiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376589; x=1797981389;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oAKnyQeiBUbPTo4V5yTANSd8NeoGycoLq08tKeyJ59s=;
        b=otebtvcxeHmfGKtNhQWHvV6NQ7ReUNhGdOjCXS3jH87iaVs3hedQONrb3oseM+qwV5
         dF5vzoL4zc6FoZz0vnB8gxCUKe5uqsTK3c9Spfrf274R6D4KOg7itKaSD8nkJSqf8+re
         XLBoITFvc9YoM/UCQJwWE4cJZTbK4L1dKi02kYyN++Gn667UiLDeYfxEe/SUDpvlQrgS
         ElueNgVHrZ3RNBmgZRvxQO02zYPPm9uqDD5P5Jp7YTl8C1w0j5qnx2QdDWCnDbeqFMLn
         kTm4tT+1W1LDNMtHqZDMIFVy/kaXInrDlhUqxG11uJQwme8v6H/ew1/mhoXjUTXQfHg6
         4usg==
X-Forwarded-Encrypted: i=1; AL+hErGnmiLmYF14LLyUULRukI6jnmikYNFyqisqjyP5CXJp0xCth5BaDXF1TSzW7oDTyjCn0+W6pBnXMZ5a@vger.kernel.org
X-Gm-Message-State: AB4q+uFVRayD5Q2NsyYkkwS/QI6COnxEsPva9qB6sbm/ue1GEfVVqub3
	SoHEGZxIFMijozij/4IaRpHGBCsrt70TEwReKRfO66e+7NZUraV5aRvK8secxFxiVlsjaNVuLHt
	RPdKkPZ8TWX+enubCrhVJet50X36ZUL/rbQ==
X-Received: from ioo22-n1.prod.google.com ([2002:a05:6602:8656:10b0:9ca:dc6e:2262])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160b:b0:719:1627:6c11 with SMTP id 006d021491bc7-71fe4ebb401mr345626eaf.11.1797376589003;
 Tue, 15 Dec 2026 15:16:29 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:27 +0000
In-Reply-To: <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-6-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231627.142946-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 5/6] PCI/FLIT: Signal Flit Error Counter events with ERR_COR
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

I spotted a few spec and lifecycle edge cases here:

1. RsvdP check in flit_err_cor_usable():
   PCI_ERR_ROOT_COMMAND bits 3 and 5 (ECS_LEGACY_SFW / ECS_SIG_OS_SFW) are
   RsvdP unless RC ECS Handling Capable (PCI_ERR_CAP bit 24) is set on the
   Root Port (PCIe r7.0 Table 7-155). The root_cmd check should be gated on
   that capability bit, with PCI_POSSIBLE_ERROR() checks on ctrl/root_cmd.

2. SIG_SFW_EN / RC ECS fallback on Ports:
   When flit_err_cor_usable() returns false because firmware claimed events
   via SIG_SFW_EN or RC ECS Handling, patch 6 bails out cleanly for
   Endpoints, but Ports fall through to IRQ mode (pci_flit_uses_irq() ==
   true). flit_probe() then toggles EN, programs INTR_EN, drains the FIFO,
   and leaves SIG_SFW_EN set -- hijacking firmware's counter and
   dual-signaling both OS IRQ and SFW.

   Separating "hardware lacks CAP_ERR_COR -> fall back to IRQ" from
   "firmware owns the counter -> leave it alone on both Ports and
   Endpoints" would avoid that.

3. Devices without dev->aer_cap in aer_process_err_devices():
   For !dev->aer_cap, aer_get_device_error_info() unconditionally returns 1
   with status=0. So a Flit-only ERR_COR from an AER-incapable device will
   also print a bogus "Correctable (no details available)" AER log,
   increment dev_total_cor_errs, emit trace_aer_event(status=0), and invoke
   cor_error_detected().

4. Missing teardown & rearm gaps for ERR_COR mode:
   - Because flitdriver never binds in ERR_COR mode, pci_flit_exit() frees
     flit_info without clearing EN / ERR_COR_EN. Safe hotplug / sysfs
     remove, aer_remove(), and kexec leave the hardware armed and emitting
     ERR_COR with no handler.
   - pci_flit_handle_err_cor() checks pci_flit_err_cor_pending() outside
     service_lock, so it can race with pci_flit_rearm() and pause/wipe a
     freshly rearmed counter.
   - Besides aer_root_reset() (which Sashiko noted), DPC/EDR resets and
     aer_fifo overflow also clear PCI_ERR_ROOT_STATUS without rearming.
   - Skipping config reads in pci_flit_err_cor_pending() / pci_flit_rearm()
     when a device is in D3 avoids unnecessary config accesses to low-power
     devices.

5. On Sashiko's is_error_source() / PCI_EXP_AER_FLAGS point: in PCIe r7.0
   sec 6.2.11.2/6.2.11.5, non-error ERR_COR is gated by DEVCTL.CERE unless
   SIG_SFW_EN=1, though once patch 6 includes Endpoints a VFIO guest can
   clear DEVCTL directly. Worth confirming against r7.1 sec 6.2.12.

Thanks,
Priyank
