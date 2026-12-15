Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376585;
	b=vFeHYLs82+lLtD+Dr/oVLMANJJEDW2O99qDrw/5CmTs+OEP6OMOjU0MX+5gDdAnS9dek
	 VbkhtW7Coh+CXhCqPQcjGM9ddMeLeNRZSd0164Y+PY3+O/HZS1+mxNbFDj05wrF6rht5u
	 dzA+fuIToWgyo09qanWuFD7CHHsbF8QsZ0ABWxFFVb5UkisAtprdKBEYijqVxDVTQpFvN
	 mzGpo7QCRkl0DfYXW5SWktciHNDL6BwRS+aWsEUr5TyJoEV/PqtD85X3OZK0gdEq4jsOo
	 +gheTpRUclhQgpeAGAqY2cEgeQGKeBi3HVBvFBSTYFDXudKBhY4krlXOCZjF0a2hp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
	b=jHr2pCroTx4EnTb3s6b5bugV2OkzmzAX1lR67u0Da9DYhBU7BjEpqHp2hL+KWn9KMe1a
	 IU1jUqjeSn/dDVAp6NPWXj7p9SqC/4bKq7ZFjraobao4tGpDxEi+VmJOEu3nuHj77338D
	 YEQynfNUh4OVS/TgRQYBh3SDyc62J+n+49PY2/RoPZULrPgC5vEW6/P+PYn+mRIPaEByu
	 QA2E1XKITRhH9qi/JI/EsaZM4B7V/qo0KNbOLOei7rIPPO/Gaoy5nwmWSA3geWGrTFONO
	 pGl0tOY4QO9w529C0wFLHPbkg69x7sbRoMhjT+amiFIA9PXCAibGdIQfuNo+stjXqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C2E606A33C
	for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 23:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C2E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4sKbKGS
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1655b89d2so827063a12.0
        for <linux-edac@vger.kernel.org>; Tue, 15 Dec 2026 15:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376584; x=1797981384; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=h4sKbKGSD8Fodr+8XNHDZnCBb5ZELZx+TCL5jaqI0UCoeUjPqV2USFkBo0gydNedIH
         CUskYClnwrQaTw/Hz0acM2EtKi7NndmD9PkFHZgHR41rOAzUWp4/aXHmLiu9tt0cy2TS
         p9iyrEBx313RZ9sU1pLy1imeWpH1MMw77/rplUWIzCAUfZeJY8VapS/yrgUAldZUBiLq
         LIw8XZZNkTdbMlGzjW8DtKn5FJngUT92GlTxUkVELJbmiF6s/exfF7PcbGUI4LlizDiY
         PdsAhNKOAqQ7TSkVF7Fqy0LuYgojBP5Xu968KniRdiA5pfXWBekeNhLod+MpcYYR55x9
         BzBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376584; x=1797981384;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMZ19uTR1GEt4kgOhCkZV3LFTGYrLTESO2iq4fxAw+w=;
        b=qSsh2+wPQSRK39h5c1lmIJa966zv/+5aMDnncn9xFpQl0G/4pJoV7PjLiJaTUSgbuK
         L45Ko3qfKCWE4dedPyh3sKS4AhGL4+GGfwDFm0jv8vi/4H0K0T938Blgcnv2YY6lknMM
         C0eW6cHETzg+9wrZ5ntGcFG93nJHrKNo/+nlQ327BDl6VZTGg11OrBHyNAnAMq8vjtgW
         GHfR6Q/IvdLoxnrHi9sxhLQRIVHGarttNCPisHaYrWEoU5wvqLHjGFkb4EBLOENl/9i9
         DSOZV6sZubVVNV1/Hr/95XpV/TXKDBpO8nACwNBz+6MTYiH61FaCgP/ZfBbfuvCnJNo8
         E+mQ==
X-Forwarded-Encrypted: i=1; AL+hErE6a9YfU02VCuL8YFuB7N16V4jkrB2836UnRhemSCLI0J3FpzEQm3Q33Lf95U3wRF9Mvub1o7cqOHO0@vger.kernel.org
X-Gm-Message-State: AB4q+uGluInc4AM1PIwAlRLnJfPUFt/cv/q/DHvXSPot5m1TgeGEjZJT
	lq6h5nnBStbw0i2F3bP9+3I3yp6apL3yqw41x7xT7HOgmMiAM03bHzQiMRIBiOzqg+Nb5LS9tPl
	Yeokx0qurSba2wNtI1PYELFUmb0BlmB53fQ==
X-Received: from pgam5.prod.google.com ([2002:a05:6a02:2b45:b0:ce1:59ea:157e])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:10c3:b0:3e1:885f:b4ab with SMTP id adf61e73a8af0-4282da30b48mr658760637.8.1797376583760;
 Tue, 15 Dec 2026 15:16:23 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:22 +0000
In-Reply-To: <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com> <20261204181556.1418843-5-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231622.142816-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 4/6] PCI/FLIT: Add support for the Extended Flit Error Counter
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

A couple of quick points I noticed on patch 4:

- Seconding Sashiko's catch on flit_read_cntr_cap(): without checking
  PCI_POSSIBLE_ERROR() on hdr/cap, a 0xffffffff read looks like cap v2h
  with CAP_EXT set and leads to writes at +0x40..+0x48 past a v1h cap.

- One small clarification on Sashiko's counter-clearing note: for the base
  counter, Flit Error Counter[15:8] is ROS and cleared on the 0->1
  transition of EN (PCIe r7.0 Table 7-102), not by writing CNTR_STA. Still
  worth double-checking r7.1 sec 7.7.9.18-20 on whether the Extended
  Counter requires pulsing EXT_CNTR_CTRL1_CLEAR on resume/rearm and whether
  EXT_CNTR_CTRL2 reset defaults are safe to leave untouched.

- In flit_select_cntr(), when disabling the base counter to switch to the
  extended one, any firmware-latched base INTR_GEN (RW1CS) should also be
  cleared; otherwise flit_isr() only checks EXT_CNTR_STA and a shared INTx
  stays stuck.

- In pci_save_flit_state(), checking PCI_POSSIBLE_ERROR() on
  EXT_CNTR_CTRL1/2 prevents a bad save from restoring both base and
  extended counters enabled at the same time.

Thanks,
Priyank
