Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604876;
	b=a3JnFhs7cvgGABTpwzDU3jlPPB8LP1vSr6q3AX5NR6YHhKEZIfB6zO2JBR3DNGSf+Mnm
	 UvV4C3uSDx6XnWavZtz1BLeLlRmj0nCxFhRVhdqqMzyTMTefEQeZW2xquLYB9K54lCD69
	 CLkEe8X7PzI2yUbeW7Qsfngy5ceR4LmS4K++I6m+kzr5N8lwobwaeQ95/VNsjAryw9NVv
	 wYwJpuIdrY/owKht/BXJJmYIRxUTEprec4mL68JV/8ec3q+IX7QzB6KEZxD+EV5uR3nKA
	 7XsdVJjxvMjIyYIwEo2TuQ1F0CzLyeTwMTKCwuwGHrtmadvp3vpsmIHMKKYSs1Ba3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
	b=dzsoPrGU0r3SefxaqhLpifazPHLr1I+U4lqD/tibUJsGPym3ZUudhtWBj9QPwjamYbw5
	 bPgP+Zhn+NatU1DveMG/wwh9gDCuKTOXkchPaWO9oz+y2KYh6zbWgSqEKouNcfI3IzBrV
	 3ZscEmih/El0d2ubts4xdE1/crNNDeBXFTShcdiTOw12mKcQmfBHaEzuETqB8/R+EYLQk
	 6dGZfzWGXBhzKoN+ZmjY+1gtF7XWoZeGwvvgGhkEyo33GCZCfoKMaFyOmcj4WzItbP1fz
	 /jxVZcwhvIlbXEBQ+upiD1RiBi+5QB6ZBsjZpNsFK8jgx7WTj/jlwIpjR40537tTTlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvbjVju7;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B23606A31F
	for <linux-edac@vger.kernel.org>; Mon,  7 Dec 2026 00:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvbjVju7
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1782682a91.3
        for <linux-edac@vger.kernel.org>; Sun, 06 Dec 2026 16:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604876; x=1797209676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=XvbjVju7TaHZISqY6u63Vs+A2iVKADx+j7dG0pZtJ95cbbpVKCWvLBh+jKx+cv8ITd
         0EiMSL9PWNIp8naamDkTY241rzx7csruWbIG7mDg+OCPCrhYBwKo8UBa5/aIFqQ1zTG7
         AOHTS7GaRNEnw4peBjcSnYpa1Jtx7ySJZmr9jC07R+Rf99vRk6EXso3ed6njIm/NkD6K
         co3nswpyXMunGUaCqXoe3XAwtB7pWLLfvUnDCiRdcvAKzhNHbbOvx6nOymN6l24uMd12
         RYfuRgobubvz7gIe9PDdIhZ6y/zyKMQ2c/MQHK0aORiocgDpoHgowbwp15h2bXv34LVs
         L8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604876; x=1797209676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PluSXD6pfmAK2MlNTEqI+/6EnvPeUzLJwWTm7yRpfhs=;
        b=ZLQ1qsq66Ue2TBUH+opAJTllXT+dwqbZXQbA0UzCc0j4rNoOENZ2eqR0L9adJU3Y/s
         t0iWosxQUNaPbq9keyn3hE0VRZcrYpy5liN2XpN5af853LgO0NulqdWM/DMt3xcy2Ae3
         Ro5IkvrtB+P0HS9UwADcHNkCNBiIsm+qyUFIE7YS6SBGapj9KREMWQJqQBgORz60yOrs
         r1nliZQkrXRCj/4L+qWgdVVRxBBWpbgGYtUd92IRcCj1/wjzKE4E3xNpeg1yZnnG+92o
         sL20hz31f20jyl8/CwKZn2axdzqZt/TOM4wPkxekDLAGrw78ma9U8KHjd6fu9+NB27W2
         NpeQ==
X-Forwarded-Encrypted: i=1; AL+hErFn1W77CBmIQH8kejuBgWiq0Auknm0OAiCG5ZEFDOYAmN2Vn1gurVhOv90NZwZEZ8SwWEbdaikZS88X@vger.kernel.org
X-Gm-Message-State: AB4q+uHw1HZjV7Li2JMhugf6stgmm6Q0JMdWblAO/q3TZoDdULxHDbOU
	Np/OZlYrl4Ulo5OhBLksJQPdkwt+Jkz/NjTSpPmEogMUuhm4RvO9GBu3
X-Gm-Gg: AZFdTZe6QglMA/f7mIDB6taeUB89OKkBGRukcAvfTSsLS7yefGZCihCm6TPQDbxMEdO
	ltwcxdGWW7SPkiuuHX+a+cEa6GgFyfkzKjtmNeAm9FKz3sn8spI83kGWzgWet/4636KgheFZtRT
	4we7tTPU8+kN375SfX2lWtzvTuH6+/MjfNVRuV9Jz5ooMLw6N26mR/eNhPpztjkZ/+zsBFedw6w
	rHd2pIkvJKyU5b6O8uG5VgQ86acc3adr6HN0D+1+kqZwwp7FDH2J8EB/pIBdKFqruYu4QLy428h
	vCkW3QWKX9de5BCOI1FvyRvd3pvxBOVOBrbApaxrx2kXpCxS6h8bUf9gyrz5/CA30j7GbTb85qu
	2PLXUPJ/ILGECK7VVakCsTC0J3nmkot7NS2UnlfxBb+ni42q+Wd31qQKQEK5t54iYpTHvl3xrfh
	+xZJARjYjvfRmUHUYsk2dx9kgKBi7n7w3xZytgdxNGw3HkHEOl4G3NP+diGAFKt04iZfp2SaqkG
	abdXK6uUHhN6Cz9W6r9JYKG+Cs+E476Metz3jD+xQxO4o6228F2z5kbDiCAzPRgRb13sCy7BWhx
	8tN0U0Mbwxm6jTgslxMjucCalacG0XnXhCo9w1nAK+z7fjpIFosfCbK8TdQZ0vN4zt9vDQqxcUV
	yLmvvGDyKdsvEPMg=
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr7344693a91.28.1796604875553;
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm13721434a91.9.2026.12.06.16.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:35 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: "Luck, Tony" <tony.luck@intel.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Mon,  7 Dec 2026 08:53:54 +0800
Message-ID: <20261207005355.2257138-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com> <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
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

On Fri, Dec 04, 2026 at 04:05:36PM +0000, Luck, Tony wrote:
> What's the use of an EDAC driver on a system that doesn't have ECC enabled?

None, and the v2 changelog should have said that this patch keeps it
so: without ECC the driver still does not bind, and it still logs why
("ECC mode is not configured in u-boot"), at info level instead of
error. What changes is the return code. The driver core reports -EPERM
as "probe with driver aspeed-edac failed with error -1"; -ENODEV only
gets a dev_dbg (drivers/base/dd.c, really_probe()). Returning -ENODEV
with an info message is what i5100_edac and synopsys_edac do when ECC
is off ("ECC not enabled", KERN_INFO). altera_edac returns -ENODEV too
but logs at KERN_ERR, so the message can stay at dev_err if you prefer
the check to stay loud.

The driver is probed at all because the sdram node in aspeed-g6.dtsi
has no status property, and no AST2600 dts in mainline overrides it,
while aspeed_g5_defconfig (which also builds AST2600, MACH_ASPEED_G6=y)
has EDAC_ASPEED=y. The AST2500 node is status = "disabled".

The other way would be to disable the node in aspeed-g6.dtsi and let
ECC boards enable it. That leaves the driver alone, but ECC boards
would need a dts change to keep EDAC, and an old dtb would still probe
it.

Which would you take: this patch, this patch with the message kept at
dev_err, or the dtsi change? I'll do that in v3, with the reason in the
changelog.
