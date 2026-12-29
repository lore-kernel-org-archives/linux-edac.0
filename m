Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528650;
	b=C8JwDOlBHKf/p3Ew/BgFalZ7LTADTUDW4xu/pP4gfhLph3QvchGpeR96jITXHQuzaY4t
	 iYyoANP8nmUOzyDHp4kxbZb3MyRKnmBR2O+UTGxMNxXpAPqzh9Ht56SHfEiWHALJvvyCE
	 uWRwf5eaZ9eEUREujfWXw6EiXcw1NoBr3U9vnA5p2XU9+x6LXD+vOvdHhWKc8rNpF/c3p
	 6IIxUySVO9BSUnBX8AGRmmNX4hVRpjRFUnQYb80lWuqIECTefqUjGww0YweqluNm/Ou7q
	 Z5awV37hhsU9dOPkr7ZiATrX+fWOFELYmAthWeMGlMb3xkCT21xv4rB15aKHR5+sIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528650;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Language:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=0/jZPbEBvyr3UOuml4BskDTy99uRy8YYMxiogUs9O2A=;
	b=LAai5kNCxb8BZqz+Wt+1DqkeccAt3f1v7wjEJFZFuDrIEzv6XXzz8z17IZBKCv1WqZDu
	 KDIs7/0dHDzXJ+cY6ANMz+JrGl+lVxPPpXADh/63YLhxO+2ug2064zKEhe4P750bacjRx
	 c6Saq9CFr1T7NuSZsACZ50A/7WBUu0coGW4Pu4kSZxeroJhITqa8i4Do5ia/FSlDuNuxl
	 dTuijmpt8L5uAgJ3Kbobc+4xAW39P5HfM4L56Z1TZMnATY8CWjQrzDc5BxhHJ3zv0fJ+P
	 AvY1OngRnrRKn8fwWOc6/c0cSCALXpyQ2Q4fzHlb4w3dEDitUew647yQwCEoIv8VVWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AOgV24OF;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24457606A31F
	for <linux-edac@vger.kernel.org>; Tue, 29 Dec 2026 07:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24457606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AOgV24OF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=0/jZPbEBvyr3UOuml4BskDTy99uRy8YYMxiogUs9O2A=;
	b=AOgV24OFXX7u2RHPzIbLCaTwXsWrRIAfur3yOOezhbMwIpE0H372VmLKQDrtweFihLukO0BmW
	01fpQyzQweysC+Ecyja0OXdxIKfH6RaY4lAw83XCvDEa+k64j2ogZCn/QeA+6UcGeYojlrZD2Nf
	Vx2AJ1/PoYNFSiFT82hEzGY=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jz4HM1J2Rz1K9W0;
	Tue, 29 Dec 2026 15:15:43 +0800 (CST)
Received: from whupemk200014.china.huawei.com (unknown [7.152.185.79])
	by mail.maildlp.com (Postfix) with ESMTPS id 7413340561;
	Tue, 29 Dec 2026 15:17:23 +0800 (CST)
Received: from [10.174.179.24] (10.174.179.24) by
 whupemk200014.china.huawei.com (7.152.185.79) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 15:17:22 +0800
Subject: Re: [PATCH] ras: arm: Fix bounds check for CPER context payload
 parsing
To: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>, <tony.luck@intel.com>,
	<bp@alien8.de>
CC: <linux-edac@vger.kernel.org>, <james.morse@arm.com>,
	<mchehab+huawei@kernel.org>, <ardb@kernel.org>, <jic23@kernel.org>,
	<rafael.j.wysocki@intel.com>, "Liuwenliang (Abbott Liu)"
	<liuwenliang@huawei.com>
References: <20261228152525.572163-1-omkar.kulkarni@arm.com>
From: Hanjun Guo <guohanjun@huawei.com>
Message-ID: <c44f180f-4aba-9e01-4f60-1cc8e5fd9106@huawei.com>
Date: Tue, 29 Dec 2026 15:17:21 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261228152525.572163-1-omkar.kulkarni@arm.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Language: en-GB
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemk200014.china.huawei.com (7.152.185.79)

Hi Omkar,

On 2026/12/28 23:25, Omkar Anand Kulkarni wrote:
> log_arm_hw_error() reports the ARM processor error section through the
> arm_event tracepoint. The context-info portion of that section contains a
> variable number of records, each made of a fixed struct cper_arm_ctx_info
> header followed by ctx_info->size bytes of context payload.
> 
> The parser walks those records to compute ctx_len before passing ctx_err
> and ctx_len to trace_arm_event(). Commit 87880af2d24e ("APEI/GHES: ARM
> processor Error: don't go past allocated memory") tried to avoid reading
> ctx_info->size when the fixed header extends beyond err->section_length,
> because malformed firmware records can place the header at the end of the
> mapped data and fault on the size access.
> 
> However, the bounds check was inverted: ctx_info->size was added only when
> the end of the fixed header was outside section_length. Valid records are
> therefore undercounted, so not all context data is exposed to user space
> through the tracepoint, while malformed records can still trigger the
> unsafe size-field access.
> 
> Only read and account ctx_info->size when the fixed context-info header
> fits within err->section_length.
> 
> Fixes: 87880af2d24e ("APEI/GHES: ARM processor Error: don't go past allocated memory")
> Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
> Cc: James Morse <james.morse@arm.com>
> Signed-off-by: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
> ---
>   drivers/ras/ras.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/ras/ras.c b/drivers/ras/ras.c
> index 03df3db62334..2540538a16a8 100644
> --- a/drivers/ras/ras.c
> +++ b/drivers/ras/ras.c
> @@ -74,7 +74,7 @@ void log_arm_hw_error(struct cper_sec_proc_arm *err, const u8 sev)
>   	for (n = 0; n < err->context_info_num; n++) {
>   		sz = sizeof(struct cper_arm_ctx_info);
>   
> -		if (sz + (long)ctx_info - (long)err >= err->section_length)
> +		if (sz + (long)ctx_info - (long)err <= err->section_length)
>   			sz += ctx_info->size;

Abbott Liu already sent a patch for this fix:

https://lkml.iu.edu/2610.1/08580.html

Thanks
Hanjun
