Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876695;
	b=VggtLVvUO4sd4pg3ATJVTMXPlyizKDqHBc/tnsRfLE4VGnPpExPvefeBmki2L87fZC/y
	 V14GGIWdNYm19uYM4nsil1XxcrKwQcX+QacTavVEp0FfaS9JGGaFD17eHcf/RTx4g90IP
	 NRHIevm5kh/qCp0aQ/zI8dmnYJOxqEr1D9Z7LNVS8t1S647LyyOxok0PwP5pfGWLaJTHG
	 +vsuk29kjzcaT2rqoNUeuPM0WlXkGI+AIx5MePvxCk1hnmaeDo0g00QNz/WJVNj6ipSNN
	 NRjZNF0dTJef2n0L8Au+0q1C6JzWxAuGfsHOT3rrKn0J7IaXKL+AybCXknMbFgkz95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876695;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i+mm81nfCuGYr3nd9UeP5iO8OTsCMRzwTYo2ng0KzLo=;
	b=pUrUvd3H4Er4vJ/FBkJBs4cEQ4DExXliL67wdwyMcIdZ0PrkwYz8HuFVH60RE15zKq3T
	 O7slbNCvJTe3fbmv5BpxIc7JLw8dUW3xEjnTMN2NXUcnnOT4DEGo4QLkpHvzAUCuBOTsx
	 XlRZBt8QnQN4E/8INOWakycfAUyN1caGiL6QVEjpe6TJoN/YxjPfCqifJYzezrNal/5Qk
	 uJsV5MxbHut+J5hmfBYHpAbC958zM5iLnLnFwCTY3Yrf3A+WTL9zfgd7X1/3d1bDNGYi1
	 ieSLYIunPduRuwkteKIDIcD+chOP+cEQW3z9/by8G4g9o9vg9QLWLBFaR4GGiKWnN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=EslAfljy;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B77606A323
	for <linux-edac@vger.kernel.org>; Thu, 10 Dec 2026 04:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B77606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=EslAfljy
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1C0A040E0279;
	Thu, 10 Dec 2026 04:24:52 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id AB6Jf7Vk3Id8; Thu, 10 Dec 2026 04:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796876688; bh=i+mm81nfCuGYr3nd9UeP5iO8OTsCMRzwTYo2ng0KzLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EslAfljylT5v4iK5ARnS6dHCPnJrjLZ3ra9RdQ+EaMagsrj0KLCQRiHLMG3jr93gh
	 /5utSM9k7RshdIOGxOJcKPx6pgorzkVl11PSwbsocMI6VQnZ2vBSK3cxXrPQzcQuEY
	 A/OhZaJxDbK3r1omAxvztumrG8DdXchVxIvKuAHzdst3sTi6jwRfYXVKKpWSHi5dWv
	 Sx9mdTEQngZdA69vDk6o2o/UBXdt0KVmxa7O8vjSwXhRP2dY1hWz4ILnJeizZcjZ3A
	 EIEL1Hhx7R3xnjfpdZi1MHkrFJaJiGb+AFBlOZvTuY5eB4cuj3TyuUX4T6J2cOyUnt
	 jlvMK4Gr8EhhDVfG/WYiCtxeR08AJyEqR3kLx7tJTgZlnhpJv+MYVWNmIjwQmNKtjq
	 XEIM/xJcktpPLprKHQI2BRkF2CuqrlYM+C5W1P3HfW+mVUWObvTA4rJEcHKZVFG80s
	 NXQOyyN+sv1o0CeO8iF4ThyMjRJ1OBJJInnf5Oi9YeDxcPaKMxm4HMFwe1kPkytcbh
	 +uZ72oY0g2qTFP1xebisyn7GlRFVBS3SRB26tvVGwfMmML9Y1niIjHFKWJ+D0fA4/o
	 6OF6BF+4luZn9c4Tx7N7hBa1vfXHQ7NY3+1Zq1k1tQ6LuuLFNLsrL02l0/fOfwKsx5
	 Rp+57amDppRE5af1D5Iv6QgU=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id F3FDD40E0277;
	Thu, 10 Dec 2026 04:24:44 +0000 (UTC)
Date: Wed, 9 Dec 2026 20:24:41 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-edac@vger.kernel.org, Tony Luck <tony.luck@intel.com>
Subject: Re: [PATCH] EDAC: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <20261210042441.GIaxopibvJhcA0IsMt@fat_crate.local>
References: <20261206215439.240375-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261206215439.240375-1-enelsonmoore@gmail.com>

On Sun, Dec 06, 2026 at 01:54:38PM -0800, Ethan Nelson-Moore wrote:
> A few EDAC-related files contain GPLv2 boilerplate text in their header
> comments. Replace this text with SPDX-License-Identifier comments. Also
> take the opportunity to fix a few formatting issues noticed while
> reviewing these changes, and remove the file path from the header of
> one file, which is bad form.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/edac/edac_module.c     | 9 ++-------
>  drivers/edac/layerscape_edac.c | 6 ++----
>  drivers/edac/mpc85xx_edac.c    | 8 +++-----
>  include/linux/edac.h           | 8 +++-----
>  4 files changed, 10 insertions(+), 21 deletions(-)

Applied, thanks.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
