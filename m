Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784297;
	b=h8ABaSn1uS23ianYIsrQljGhWefkyk21hG2b+kJA4O79zNZCUIkGvl5/EeNdjioB9NX7
	 1LBgP7Y+ZF8V0241iJClVU1MA+EbZE0D+KAeUcK/xXZrTPKokpSrys54oWdge+MTKdTwr
	 NgsXYxn9xoboKTqk/lNDAWxV5bcFiElvbBafptAo7G6u+qCg1X/t/BVELKA3KMApe+InO
	 MkE0w37tVlf2uNnFChYLb4xPdzNgRxHNXuhjMfrZ6WF1IlG1m13bXtJ4IaKjLGoSEUb83
	 GIEhcy4r3VJAMddbpHxvFWooCupK2v1ul19erapjgEx3tildvWhQuc37DE7OATMo4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
	b=LnJvxL4cSQmyzJQ64RW2ZiUmN4SRu/cU3/DhmDXBsDTZOHEns+g5dcFFZvhyeldnn85g
	 ZzY9tWj0HdaT6qhWZvfPitAXCdL+XoUjqSejTUhtQQIlx0ESRAzKDXpAZxBp+gqcoT4iy
	 ecJ/5ZX/K0fbMT4ivXj9+8HXt6swoLM/+Mq7lv2hFo5gXG/pBEQwQuLms+MY3SPHzg0Et
	 Lqs/YPPzQUNTkbcwlsCLvmIQgyRtMHOONn7zbjerbB0wqrgES6TGlx4OybdL4XTG73qKD
	 7zLNaToPBM/zAywK26pRLHJ0zbfIXBvFSMLkMIMhwtgSR3abfXB+I8LZOameG5SvhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj4YBANR;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02AB606A31D
	for <linux-edac@vger.kernel.org>; Wed,  9 Dec 2026 02:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj4YBANR
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso226421a91.2
        for <linux-edac@vger.kernel.org>; Tue, 08 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784296; x=1797389096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=nj4YBANR0QLRUsGwDOFaH8ttkzb1Ck2hAmdvygQ+9xFb/d+zB/HjMVaFs0D239GSiT
         JdtKdWBXM7ten2HQkdGW8ARAjK95od+hhu2q8c99rfnSCyULXk5WumFfRH0DbKYidZTw
         hCBSyzXoFY2fdMSeVori0joZxzdEQ1Zf5GKDJIzasuKyV8bbFRj70hOnW2icZWcpbYzz
         7JlOsNYmhb6psnVMH1jBKGc8VuUY3+qbvJ1mLuguEEHW7KTiJBsfZdxx9nnAabrr3gYB
         4zYSiwGhz1rJ7CcVZwZrO9pl8yGi/oCSutOzOO4cZ2vaU24AixIu3/YQnOc4YAIHnyIw
         6LFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784296; x=1797389096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvT3rir7z9r+9v4/zaOX4uduBmAyfOvLA4E8TYGDqYo=;
        b=Ob1rUwAmar2WXhca/4pQAwJV8SB8b1w4QOxxMEQQtAbtBtmo4MFnn/5WUTM4iUJOxZ
         pKZRwKTBoTigMWzJgOnXwVnGl6ELWO9i3Gd2g2sYdLsZ65v/kKPyaoHvEiUIKJ5tsUrP
         H/HvEDZ9fl0sJdiJHblXEJOar5L+NXnVS8Z8q3xEsSCuB+YaIc5quXEyOXGAPykL5dup
         CkwT7mr9ksLtVoF4NpMgwlu/mr457GxumvP2Ln3NMSX1T+7opcpFrd9V8aOxq23o0Glu
         usrB/+LUWiVSg51b+49cosxdkU9Yy2F5LCBmy43P2l5rVbtpbkEOueVWFkJl1dwicijt
         Jp4g==
X-Forwarded-Encrypted: i=1; AL+hErFX7TK9AG0OAiT3SXsqvri8gAnDLgDSuQXLp/Y0wXYKOq0Tg2H6ePXo/tyYAX/JhNA8HaMcrI9Tr1Bt@vger.kernel.org
X-Gm-Message-State: AB4q+uHrLZjePjBlQ3p6uKuliNeuU6IMxlDVZbUYyur6QKsz1wWyEU8x
	brMU9rczSI963eA0JwIJIapb0i4vrzvlCgZ25cBInhpo38ae5MmapDUr
X-Gm-Gg: AZFdTZfBI0uf3sIDVYkontHZ9cJb729+z8t5MixynWq210VEr+EWsNX7AAiabzsBKvb
	l5uNMcdfJF+izQyTSnkX31wQMEAwTCAVJSiKxSop6nm5MganvNAgNDUiW3vmnERUvwCr44/p4WE
	OGfQnYhY4vO/zFS3x7uzMcsGTDxDwk/GqJYdu79COzaJNIV67hmxwl6lcjy9PWXCQYpjvQ2QE9i
	L5yxjyqdyJoNGVxndsAZEglgvyE29zDgzxAx9zJ6ZQYierGn7n4NR/41NAVshL5KdDrEWPePTp0
	6lrCkwcGoKc8i77dVFbLDtBxAj1EkWO31IypdUoVu+LG+2Jhqm/SU5+yqoNBacPzpQbbWiNiNpT
	IdGlQ0S3Z9kus+Ah7dtJCQgiY0yZm6C7gSvK3oE9TAWHTmZEqMWm4K8yn2MStkeZRm2voqSLnHT
	MudxeK0fWyrMq0xiOeO55C8cKXg8Y67YCyvsmhcDtJe86xLnNZQLPM+clqaQBCH0DArI0SH5Gov
	gPuW7vuXfdm1okNbA3/64J5ZrPCxfMEV56ZHtbuS3LHZmpHFaqaPa8lWEZ3FW3M8VPvgimX0JBw
	7qsbJik9A+okWjVvaQBcCuGParRIdHHuWleoJovvkZg2w7H5MN/ykTOqyhP31RQjIzgs6Q==
X-Received: by 2002:a17:90b:384c:b0:3b5:7782:10fe with SMTP id 98e67ed59e1d1-3b86f7471e7mr1711782a91.48.1796784296092;
        Tue, 08 Dec 2026 18:44:56 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm6587690a91.11.2026.12.08.18.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:44:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Borislav Petkov <bp@alien8.de>,
	"Luck, Tony" <tony.luck@intel.com>,
	Stefan Schaeckeler <sschaeck@cisco.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Wed,  9 Dec 2026 10:44:16 +0800
Message-ID: <20261209024416.1551970-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com> <20261207005355.2257138-1-ericyunlinchiang@gmail.com> <20261207011509.GDaxYInVKeePRqcpkU@fat_crate.local> <TYZPR06MB7920E0F8FBC963EE914CD211F2562@TYZPR06MB7920.apcprd06.prod.outlook.com>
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

Understood, I'll drop this patch. On a board without ECC the message
does what it is there for.

Eric Yun Lin Chiang
