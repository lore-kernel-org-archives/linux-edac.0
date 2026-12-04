Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345840;
	b=sljEO2CxjwFJcwN0ptXsa6UycrSQ+nWH7FH+PJQ46FA/WVJiguW4Oo3D5fnkTPovhZyK
	 rfwAnrDcQlp02I1VWkKnaKdvXAsKn7psLzs8KLQJc7RbqOVp5P6urodWcWeIm6fb0lPnw
	 InBk4bCp8tbvZHR281ACSvfV0QdBxxWwQ5H8wle2LdiCMhwRSh9JHg4xs+O3K5XjWc9op
	 F0i4RETyeWW0Sz21VrMCjSJkSKTXQ4DrwjbkzdG1tbnH1YAArAAluvNsAmvyfJcFOdJ1N
	 QhqJhBChMbo9KcAXIkQ5IksX2wBLvgZBu9VTK2jV85DWHPP1dtevDD12ZTerBSk9yqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
	b=FTPJ+6ZI7C/7dMStLd6WsWbrVBtIGY+Xjo1yXpHcIXG/ZcMDjX+OqKpJpANdqHOr/4Tb
	 Hcl0z1fK3Mm2mq+bJjD/OPRGVTSWLDDCw8pNv1ipnS2ULGlc3gio+IGeAwpWEtVsQPP/y
	 aA9hYAmUep1GI20QFIAoA2CCpP09mOA700GULwDKFADpHSRda8F8so8kgMECXl5kPXfc1
	 zs2Xgk21pGyrELCSO4nB1CKKFqcwSiYjyGSJzySuuIBHYmtYWFUK3SOhxx9cHHw51NWC9
	 20QP4D5/yhGgwKcywBAo9Epthf0wjW+7C41Go2kGpwzXqCyqz0FC3o+Xc2J0NVkQ95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF2j3IUq;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C718606A322
	for <linux-edac@vger.kernel.org>; Fri,  4 Dec 2026 00:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C718606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF2j3IUq
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f07a960666so4329325ad.1
        for <linux-edac@vger.kernel.org>; Thu, 03 Dec 2026 16:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345839; x=1796950639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=CF2j3IUqci8xLkTs8jigPugzvN5TVaqz4MzMUrFsJNSNkpshs2kz+Na0yO9KFYiMfD
         azV+j4+xg/U2PNQe43PKxp8LRLXUdd/SoGN7TXtMSo9OLGFFfTwnK1ZkEkTG7zGztQQl
         /LdgwmpeHjXTMI/0Uy4q98/66F3+DL8if6uP/1wIkfEMk0/L4grFmy5F/s66BGJyd+2O
         eQ4eBQuNEKSxRTZKHjf7ENKEqT0cvIOIB3+16s0MbP5ZHnBah+9eVboRQXuZHc7+YJI1
         3w5uicR03vqD+NI4u7mFiD5HJfeCBoDlJTinnJeptSHuFlV11pfdc6dC8KTKDNuFaXnA
         jWTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345839; x=1796950639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=SLtwkzGXRBzbB9xX9s43UfEvFcT2SrZEdkn/N9hA4MatoLFQ6fX1rQwFUpdebUsy5v
         Egv3nXfcrg8iTcMa3xxbI+CfbI/Q5muPvDQgpgyUkqEGa5wGoQkyUTdipzPlwpvdXc6w
         Gbf2yOEomRJiWj1k0Mk6VT/VJUFKkTZVN1aj2Z7BmCJK2TmE9/gxYSLjdIE2Swd8DK0+
         aXyLDCKvh7LfdVUZlfaHjG3Xr+0vltbrDa5U2niGdA+WPImRPf5Y8iYLjEf/0mzwGLdq
         TvWyDHQm98BRxBKHlrOL0bztZMY57rEpW8K/gftyTztNXWfpsYjDtavnRZHTW0c6Fkuc
         uJyQ==
X-Forwarded-Encrypted: i=1; AL+hErGF0MLcuGZ+7fXR25+MnRnQuSigLZ5mvygYqQl9f6pr8qAarwkc6dOpmhm0SKy6wQLsfwwij06/7DYR@vger.kernel.org
X-Gm-Message-State: APuU4Z+oRR4yLJl1HhUzsEjAAuFtuT0lERWnq/qH0iPpM5X7ljLcPUle
	TiiWkKvIdZtHevUC5sVCtq1FoHscs9MO738AMuxrjeCmUBLtm2HktyZJ
X-Gm-Gg: AZFdTZd9bmupYsu8NA3Dq68XiOPoPvi15Ativ8JELcJl+x/pu/h9XwCIMSFbg5yoaqo
	A8LBsUix//v+yVbZu9mbjxdNKTberj+B54myi7VMWEqOW0iI74EdxtT95RYA8AyhlaRf9nWb0W9
	eBbaD6PYlTy2rKRyfDdvYPFiZ4OBsvJVLJK6n7u5gGQNq/KSHxBdomDTN21ANY1sezTikyPMflv
	ZRtWFBtJu4XL7AzUjUxb7ZpsqpXXoQdi8C4Ocy8BuqcDUQTK3yU7jeveb2Tkpeo2Mqg+n7VdTZA
	ipGjUeY+hMNzFUOFUMFliWPE7cXj6Ckd9tyht1bz4k641JJuTRMe9TqLWSQUBx+qpuewsWQQ2pP
	PCBDZmI8wjY4Oyn92810JqzWVGAb1Ugxjj8rVDfZm2icV7HYk60zL8Dudv037bapLhaBF4wSy4i
	9A5QKSihcl8dB6EgDm6OA1IvyGG8yR6kUEH3LBPs0cxSn+msflTGokWHVkEtWjLe0xgv5rSPaCk
	FbZOcMY1pFFvc7IJVKptQGBSTyF7X9xKueLabLAfOtiYCPwrdWSqE/7YVmcj//bfttY6LJ+Li6C
	oFg4KLj0/+EFkIt5A+aqB75YU4wOxm4pqXgJw9jD0Od2P6pr4vvayef35cKYPxy7sUpLZOoCDqW
	638N/YhvB8ggUxRE=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr2960465ad.16.1796345839243;
        Thu, 03 Dec 2026 16:57:19 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm2114405ad.60.2026.12.03.16.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:57:18 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Fri,  4 Dec 2026 08:56:37 +0800
Message-ID: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Running an AST2600 without DRAM ECC is a normal setup, but
aspeed_probe() returns -EPERM in that case, so every such board logs
"probe with driver aspeed-edac failed with error -1" at boot.

Return -ENODEV, which the driver core does not report as a probe
failure, and lower the message to dev_info.

Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2:
- Shorter changelog; the AI note moved below the --- line (Ryan Chen).
- v1: https://lore.kernel.org/all/20261118151907.3949719-1-ericyunlinchiang@gmail.com/

Tested: on QEMU ast2600-evb, mainline d06ce6f1eb5e prints
"probe with driver aspeed-edac failed with error -1"; with this patch
only the info line "ECC mode is not configured in u-boot" remains.
Both kernels booted to the initramfs, which then stopped because no
flash image was attached. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/edac/aspeed_edac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 6e069b255..e6f8cf78a 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
 	/* bail out if ECC mode is not configured */
 	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
-		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
-		return -EPERM;
+		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
+		return -ENODEV;
 	}
 
 	edac_op_state = EDAC_OPSTATE_INT;
-- 
2.53.0

