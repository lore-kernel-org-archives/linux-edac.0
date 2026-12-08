Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728289;
	b=I9WjXQUVAmGF2RuOM8ufCQtarSJUHoLzA4fnHuAIpwi5a4eQ6cMLP2l2l2zJpUnFbmZ4
	 dpqM6X7Hiw63gQgmX1N1e76+0vrUhI0r2RSHiD8a5iOVQ5xml91eEncM/EKBV++P6L8/d
	 wGr4F7hxe6f00kT0HSxmFDUoRFErAf68R9E+TSMRQh9YIbtKkQ3QnY01SmyiAwG9zYkPE
	 dzQhiLVHvmlwGORjB+M1CGSeka1Rc8b2rvsd42eepvlebKYjBQ5dtoUcjV7CGBZsM/wda
	 zZ7ntCP+arghABQsd11yAKk7Sv4EnYLi6yBnZxS62ImpufwnD2kE0/i2xPvhJrJCQfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
	b=hyxlvi7xdVa9gur6S5iasxIa4waV7jUljIGx96sfgBc2/z4CXAnn0XxsdaBz3t9pJsg9
	 eHzp9cI/BHi7ztpqEFGKhWPdMPT28jgDsatBFiRAUDYK7XqT2Rmq9n4W1IUJZqa8SVtTV
	 axX9Asi20TOEM0jBCxjWRdmjOpKOCXMU7zIyuUBwIAPhwt7fGpKryoDChooPHOIMibRqq
	 6hlpUlTkxW7jphgNJ2icGwV8IYfI8rt0JfpEaUSta6kQsQsglBPkLfx15bqZ/7Ue/EGLB
	 Kt4McwIsH2EE044y7L6rVAaWy5JnPGVBCLWY8i0kUeDf1zyqeLwtYum1+i0c+WHmgoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FS0Z33R5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63771606A32D
	for <linux-edac@vger.kernel.org>; Tue,  8 Dec 2026 11:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63771606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FS0Z33R5
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f12565so3039586c88.1
        for <linux-edac@vger.kernel.org>; Tue, 08 Dec 2026 03:11:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728288; cv=none;
        d=google.com; s=arc-20260327;
        b=aFGt1WGPbxgUtc5naFkNSkV4rerA1b+ixGm1XqkfeW4Qet+/98dWsbX6UAbDGwqP7+
         VyzqJuiYSID+Ohlp4V8Fsyj0cEAAguikXr+1nUtgpVqR2dxi9NhNfnTJOQSsO0Rt8rjX
         O+ezE0EUmDDEplANipiGnTE8/b9jA1M9Y4wpAXEwlqbtLkBmJ8CotD/J+adWRSGvKbr2
         WG4PBVrimMX6VrWhCbHYO8jfxdrgPaWEonzIssgxL0Gp8Cr95S3+ZvNQf0kBhXd8QdlN
         YijE2epq33olKye05raBqrTobC66t+48xud4cOYNfuBf1bEC5O7qtuifdMS0sZpJTMQJ
         0lXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        fh=R2XIXj+KYuuZCrfQTa8T4xsNCd20qgEQ8tkokDWLu0o=;
        b=AbEajzXo5u1uDT72pfXjKtHiesLIW1YlAPJ/lgRkvYJ2oaFHn+Ggnkt03KHJZP5PXH
         sUfz6oX9aR0KJ7Ay3Tl6clC3Gf2DMUqjxeRTIs3GfDcqU2om7HYcA5WVXUwV4Un7grPy
         EpBAa0RNnU8lKqui1CtULX0Pa/KVJPxJe+O2XnOAC2QP4CMUWeNEMazzlIxhzLq7GznA
         2TbyNJk1dvIQdr5eShKgpS5tHgTRfAIz2/G6IW48KaKLt9FyNVbstJjvlkrVL985X+Jv
         FULgO+lGM7dZR0gkW3RoaU6VpRHafF4omAmPfUuI/NVZncTMZh6f6iABwI++umFOdAWw
         Otdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728288; x=1797333088; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        b=FS0Z33R52ixvGcurwAipFJWslfGj2OAKxMvdL3ahBxGolKba1lLdpXB1kw5AkrIS7W
         cB4x9aWU3IACehH6KrJII/029+gmnayxEj2WKuYjAbhcjbkNrvvqIjkdlOEM3E9jcma4
         IVcSR4xxQD+7UBY9sOUoHliXiZ/3yO5jO4NQjFEH/v9AnIv8OJhgmDK+xSt1RrZQZVX/
         2s0dpR6E9FrTAzQ3dmRKxLx2hM6no5aRv7C6F8AVvZEkUs3zOkmimXnFa2n92YChM/I7
         nAvTv9YAMnMCI0yBy6gD0e2FuNiBKj7yeP93ENxufduj/bfpE9pHvbwFSPLaRXOQ8qD2
         B6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728288; x=1797333088;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FxkbhMdZYp4xBLd8ltYgpSRbS3ELNP6XP+SSS/wc2fs=;
        b=PFXMoGDm/kPOSOd8MjOXjg6/gY5L1H3xwSehtXNnBowUhO8okPD3MEPb9R/HkfDacN
         1WP29vU6y5BUuzT3bInvbD6Pv25QlbuLL8mUBpMKCRx0BkRuC4+zoGVCwmtWSl4k/ZWE
         UGyeKLC4frxFGQgaqzzrAhrDJF9g4UiphDMuzr6VXWf3cguq5xikFMpxkuJVA6Kf66CL
         itCyoqwuXrDZ9Ia/6pDP5VgE7PLfGz65FU5FXFbKwwHz4bI9Fb31jul7runxqj1cy7dk
         cctKAvO5JjvIsGH52Mo5c8xOJBF8BISdeeT/xC4GUq0SGR5q505ce4MHPQKlRCGvedqD
         tDLA==
X-Forwarded-Encrypted: i=1; AL+hErHqChx3Cx+yC60RlPzfFb04X/NHU/CQzfTcM2l2R4Wf/mcas+2WUZHs9Ge503VuDkNlPVP7bSzpbAUE@vger.kernel.org
X-Gm-Message-State: APuU4Z/xV1Q8L3upJevaJMqN0wZVmyXMbOng8kSdKW8/U1wjVG9w7OkH
	0DvCJkgh+DZIAfbTEC3wk+v8/udPBsnNlLogmJ9SQQvUHJ2JUAwUG2ttNwX4v4ncGvaN/SuiWZh
	GNxCqYtiPs/DgI16tE1goSBdF6kLOXGL6s5l168lmLLXLQoE=
X-Gm-Gg: AZFdTZf07YmzU8HVIKmqg5FLTwiG5uh5i0x4KYxWp63fKErod9NHLpfIeROe1WeGgyL
	s7qZey9ARRmpuaYJQYoFadGHxx4r67henUlWEaiCQyNFYmEfaDhpPv5ZsK+/LvSh4sC3qfZEbG5
	G6azgcsmyQTLZ82cn/oDTicv6ukrsIYn1n4V+vbKj+2tLuY6i+4jsX33xMBWIDSCMJ8R+bBLz1y
	4BvjiVXVcAo6D04aYtSv14t0hKHNCORreIlJ+i8Pqk+p57Rlu0RFgDtUEF2bzLquJqQis+66NIx
	OBmc/xUvq9zapmyAyzrzmWRIOOeSYds4cX+TOUR8F7WfH2q11sSqctyrbK1AI9vKS8ai+hv1aEx
	H4B1xImsqRJOMo4E+T/EZTz/7OFyJyxhhLyk8
X-Received: by 2002:a05:7022:b1d4:10b0:14d:c53a:f6a0 with SMTP id
 a92af1059eb24-1b5d7104ff5mr12812566c88.13.1796728288402; Tue, 08 Dec 2026
 03:11:28 -0800 (PST)
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001171556.57548-1-rounakdas2025@gmail.com>
In-Reply-To: <20261001171556.57548-1-rounakdas2025@gmail.com>
From: Rounak Das <rounakdas2025@gmail.com>
Date: Tue, 8 Dec 2026 15:11:15 +0400
X-Gm-Features: Aa3M54r2PRXd05112FP8h50GfS2kMuYsma1RgdVVfwRx1GlIZWacWXWOTOv2Ncc
Message-ID: <CAPYTKoNj+-Kq17XWWFL84yd8KYzCkYmD5E2aj3=SkGnGyE_Nqw@mail.gmail.com>
Subject: Re: [PATCH] EDAC/altera: Refactor exit paths in altr_portb_setup()
To: Borislav Petkov <bp@alien8.de>
Cc: Dinh Nguyen <dinguyen@kernel.org>, Tony Luck <tony.luck@intel.com>, linux-edac@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Boris,

Just pinging you on this patch, Dinh has acked it.
Any updates?

Thanks,
Rounak
