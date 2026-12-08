Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688127;
	b=LyPYR9Gfl0YpPUcOh+1Y8yNNRcwpaVWwwp5efIcKoddrTL5PNkgJUN23ueBdRl4TLzB/
	 GkRNt05bXJuBJsaQZBX+B8xq3QWUpUyNDuPHDo7hCCvMIYlnG85bO8o9NtAfF6DOY8kAG
	 Eszfm7wppN3D0CzgRft9oFPEQnBuzCk2kddkCGCpBOhpwPxJ+mm0gcMqSB3fP71fhlPeK
	 h6Kix29uRj0BNBoxSglnpw9glO0ALmXudGykjTxPZ5vlBMyRLf7otuypuLhGVrn3eqt1q
	 dkubXsHLkOmHu6ZvGVtKXkCt0VjnSrHd+RyjkTzsmJPBhDd0vn7VDkGKFLo3DT9DbVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K3jQ9R4axn9Q3pdL9blcih3iRgkvw8TZc8gDmq4Yv50=;
	b=rHpoeAxtMTOzL3KUyh8g7kYotgQ71jR/rw50w8K762j+lSs+3V1GyJZjl9U2AqxdFxXU
	 DbCERALjnGKpQCy2OzHTvxOsVD234Q3keJZOCb8i0ECyQz/krLyoNAdxIchWOGXRDLiv2
	 dvI1EYy3wY3NoI7emMYQf4OeMYh3mysGqHkYSMttwGr1Ar0/YWDB0V9iz3i415Wnl6Kez
	 v5v3233ALKybXZofE7CYZxsyFCqFHWZKclysGX69IIKoRB/Qrf7jf5iChZxAcbXXA0+ng
	 M7DIYEjxDMkSwdPUoaIm5mT9TX9+OnWxTDSeYQZlDEmtZi8Mt1LwsmfhC6fMQuePXXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3FV3IbO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371F9606A32D
	for <linux-edac@vger.kernel.org>; Tue,  8 Dec 2026 00:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3FV3IbO
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4b563403c7eso829963fac.1
        for <linux-edac@vger.kernel.org>; Mon, 07 Dec 2026 16:02:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796688126; cv=none;
        d=google.com; s=arc-20260327;
        b=FVJkWHgpPPcBGyUmvUPXQCjahTmkdo9ZBVSCLkzQdMfzd/vOCQfk/14ZTzgAxHFMng
         vay9C0JCppr7M+q3h7aS2NPahMQFZEFxNKBjP7EeGjv/HWWXym0jetis4Ad/7FIG9h6H
         AdVZfeIu07A3a3SMn4xVbnomQmGtATn+1ijCF7BhVtNjUkLZ5uqe959wZiLviEoETY49
         PlqwV81fJRuVl6c8uwuSf5vtXIBaPs3oDLCt2587wIgpfnLzrqTo2YZrWCESoMp5BRLM
         MLM9CG2lwWggNfTWpcnfsdM89EddVNgsvAtesTz5De4LV/ZLsSiwZxOHdmJCUv1VOfGm
         zm+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K3jQ9R4axn9Q3pdL9blcih3iRgkvw8TZc8gDmq4Yv50=;
        fh=boDN9/P3w88KQ49dc4hEzpApoVdWs5Sp8n78CYSgG/M=;
        b=cSYYKdZDrevYBmEgarZvTZjUiljWx7Y5K4JslyG1F0PSiDb/hLGJoKe519o+JArzks
         lIVjZbX2M/OWwOL8qOgZ4tzNV/YNhU3oLeYlZ/iaNxUngllyigE89Txe8+8zRow3eKCf
         GIanvgoBkraGepuCPlqD3vNp84nsdzB/lg2Bu8fmF428Ixlh4Qz785r/mApOaiyn5HML
         cyGvEE+IX2f2LhnE7nQX7hGq44VBWkMQ5NcsmE4f7S2ce4w26OwzfljvgEH+Zw5P1f1M
         +UHv4uMr/ENPxdovgc3J6cSIfIS4PPLiSKCBIy2sbPRBFozBcCrWQbviL1r8UEWTIaVO
         p2cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688126; x=1797292926; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3jQ9R4axn9Q3pdL9blcih3iRgkvw8TZc8gDmq4Yv50=;
        b=T3FV3IbOakjeVAMHc9WA3Fr/8MibBVH++JPupxZx76Zp83JI88kG7dPMqPY2Q4mDDg
         JxIMSGYChSucgxGoajv6KDEzvgoX9elatjINBP8Oe4WvmFKHwVGUXQh8giPVx7P7Do3B
         VOgVygQfnTQaV6ChbZhV2wAXeWd+tq3GBg8PnmbEbpjfsiLX1uAlaEKt4/hiIOGe2Jx0
         mZppCBX3u4AVmR1JLxnt725ItNR5ATaBrTeV1mcncEvkOR2ncODzWioZ+ilYWYmraIiW
         pkz0gKmYR7vFqq6XxVqDHYp8o4Fjsrj6j5igcHDbQJltrCnp1hz5bjadrdfA54p01nyn
         uXTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688126; x=1797292926;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K3jQ9R4axn9Q3pdL9blcih3iRgkvw8TZc8gDmq4Yv50=;
        b=Or9OB131HKDB76okSSr0djKoJLKDrXcbicR2NPgPQz9aOLulkYiwiUiSM1igJgiDqq
         bBtOGNkTG72iQdhhb+SmeQYmy7PuZ4VIDYSb0+Ld4bJJwPAxcC5+tD5SiwsJhDUoIP2R
         HrW/S3hzipAPCfCajGtJSQaFbIucKCdorUH6uuc1Vns+fD46sdwV4JWufbsbPXsFmphH
         tWSsqSCUjwvs0WOdt3RuBSmlHqROV1nlZUG0C2kZXiXBdfYLil9ctuzGJP43UPV2zWqX
         ktphzCO85XXmdRNNFYkg6HfbeE1r7akaHB6Z0Iw6YfZfQAZ0PCdFbJVENblYFiNJROC+
         1mFA==
X-Forwarded-Encrypted: i=1; AL+hErEzfoPITxHZ6ZUEOANyBTFootnfOa1xu5khoRGLig9r7AbpjA8KkRp3gDD8biQs0MN1nB/A5oM5Rrer@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rby/CWLgU7MuZBLDd0RJ5svRAD4YFQiGGFwyrntwELwklEWFS
	2gLbqPUO2SI5rTHaEmVOsXV7SvIf2LPlM7LQEvxukqDmBVd9HV2Q63VmcUGVFLqFgKx1vIlQ48P
	YpPPqx4cDCELeHR+P4YwymfwNFXiVbA4=
X-Gm-Gg: AZFdTZcBKWc/iJZm8bwiCA2ANL6a/V+HMnVP0ItMYvMMH11ar/8Pg9px0ale6GKNQGB
	4rr71f4DsKRGDzFLxyDHlTwjZchAQIum1djwWxImJfDgPAk7H8rIaDgw+2InY7SnRtfT6KI7pON
	xKUJlxWeneHR6ohmIfW90YG0QcJJB7WUBtIk42SZpQ0pUKF0ofZlSlVgyI8CvgrRFQKbVqQXnj0
	YwFdu2Qu8NBI0+WOf4gY+kW/tABc97qLxZbLG3RSwKZZJiu+xJXIswAO239ZYG/5opWdjMXmlR1
	9pYC0LZzgO4TSyAAG/5glWYbOGR/wjQuYVhHCaiNsAuls8MVx/RRqcAgkmwNWcQ+D6o98lRpXem
	qev/65vfZiag7juAJr9s4Ox+QmpHnNWsvDw+DRrrTiDu46b98STJTCKw=
X-Received: by 2002:a05:6808:3023:b0:571:76cb:b4d2 with SMTP id
 5614622812f47-57f20785577mr11024405b6e.38.1796688125939; Mon, 07 Dec 2026
 16:02:05 -0800 (PST)
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117003700.4155635-1-zakbrightonknight@gmail.com>
In-Reply-To: <20261117003700.4155635-1-zakbrightonknight@gmail.com>
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
Date: Tue, 8 Dec 2026 00:01:54 +0000
X-Gm-Features: Aa3M54oPXDeWxRinpGtIDck223qXJ8n3Hgc2z6q8eDZdENGYmQ27vbrZtgN-0ow
Message-ID: <CAJsH6h9t_iPXEBuvi793G2sFCmRwos5Q6xj30b81r9HN1nFh9A@mail.gmail.com>
Subject: Re: [PATCH v2] x86/mce/amd: Don't poll unpopulated SMCA banks
To: tony.luck@intel.com, bp@alien8.de, linux-edac@vger.kernel.org
Cc: yazen.ghannam@amd.com, tglx@kernel.org, mingo@redhat.com, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Boris and Tony,

Gentle ping on this one. It has Yazen's Reviewed-by and still applies
to tip/master and mainline. Is there anything you'd like me to change?

Cheers,
Zak

On Tue, Nov 17, 2026 12:37 AM, Zak Brighton Knight
<zakbrightonknight@gmail.com> wrote:
>
> By default, the MCE init code will attempt to set MCi_CTL for all MCA
> banks on a CPU. This includes unused MCA banks which are read-as-zero
> (RAZ) and writes-ignored (WI). The init code will check for this by
> reading back the MCi_CTL register. If no bits are set, then the bank is
> marked as "not initialized".
>
> However, "not initialized" only affects the MCE sysfs interface and
> later writes to MCi_CTL. The bank's "ctl" value is still set, and this
> is checked in the MCE polling functions.
>
> Normally this is benign, since an unused bank would return '0' for
> MCi_STATUS. But in some cases, the MCi_STATUS register will have a value
> with the "Valid" bit set. And this results in logging bogus errors.
> They're determined to be bogus based on the combination of status bits
> set. Also, they are logged from MCA banks that have an MCA_IPID value of
> '0', i.e. reserved/unused.
>
> Clear a bank's "ctl" value during SMCA init for unused banks. This will
> save an unnecessary MSR read during normal operation, and it will avoid
> logging bogus error values that may be present on some systems.
>
> Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
> Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
> Cc: stable@vger.kernel.org
> ---
> v2:
> - Changed commit message based on feedback
> - Shorten the code comment to Yazen's wording.
> - Move the background and the test results below the cut.
> - Add Yazen's Reviewed-by.
> - Rebase on today's tip master. The code itself is the same as in v1.
>
> v1: https://lore.kernel.org/all/20261107111211.578991-1-zakbrightonknight@gmail.com/
>
> Thanks to Yazen for the review and the new commit message.
>
> The background from v1. On a Ryzen 9 5900X (family 19h model 21h) the
> kernel logs a bogus "System Fatal error" every week or two. It always
> comes from CPU 1 and from a bank that CPU doesn't have.
>
>   mce: [Hardware Error]: Machine check events logged
>   [Hardware Error]: System Fatal error.
>   [Hardware Error]: CPU:1 (19:21:2) MC14_STATUS[Over|UE|MiscV|AddrV|PCC|SyndV|UECC|Deferred|Poison|Scrub]: 0xffffffff8b416928
>   [Hardware Error]: Error Addr: 0x0000000000000000
>   [Hardware Error]: IPID: 0x0000000000000000, Syndrome: 0x0000000000000000
>   [Hardware Error]: Bank 14 is reserved.
>   [Hardware Error]: cache level: RESV, tx: GEN
>
> Only CPU 0 has the shared banks like L3, UMC and PSP. On the other CPUs
> banks 4 and 7-27 are unused. On CPU 1 their MCA_STATUS and MCA_DESTAT
> now and then return a non-zero value. The values look like memory
> contents rather than error status. They include page table entries,
> instruction bytes and kernel pointers. If bit 63 happens to be set the
> value gets logged. This machine logged 39 of them between July 2025 and
> October 2026. Owners of other Zen3 desktop parts (5800X, 5800X3D and
> 5950X) report the same thing, also always from CPU 1. Commit
> 0422b07bc4c2 ("x86/mce/amd: Filter bogus hardware errors on Zen3
> clients") filters a related signature but only on Cezanne A0.
>
> The junk can reach more than the log. On 24 Oct 2025 one of these
> records came out as a deferred error with AddrV set. The kernel then
> tried to take page 0 out of use.
>
>   Memory failure: 0x0: unhandlable page.
>   Memory failure: 0x0: recovery action for get hwpoison page: Ignored
>   [Hardware Error]: Deferred error, no action required.
>   [Hardware Error]: CPU:1 (19:21:2) MC9_STATUS[-|-|-|AddrV|-|-|UECC|Deferred|Poison|-]: 0x84453c75c085c589
>   [Hardware Error]: Error Addr: 0x0000000000000000
>   [Hardware Error]: IPID: 0x0000000000000000
>   [Hardware Error]: Bank 9 is reserved.
>
> It did no harm only because the address read as zero.
>
> The testing is the same as for v1 because the code hasn't changed. With
> check_interval set to 1 second, stock 7.2.11 logged 34 bogus records in
> 22 hours. The same change on 7.2.13 logged none in 8 hours 10 minutes,
> where about 12.5 were expected. Reading the unused banks directly
> through /dev/cpu/*/msr shows that CPU 1 still returns junk under the
> patch. So the clean run is down to the patch. Updating the BIOS to 1.D3
> doesn't fix it. The full test notes and links to the other reports are
> in v1. This version builds without warnings with W=1 on tip master.
>
> There is no Fixes: tag. Every bank up to MCG_CAP[Count] has been
> polled since long before SMCA. The v1 notes list the two closest
> commits.
>
> mce_no_way_out() reads every bank whatever its ctl. So junk there
> during a real #MC on CPU 1 could turn it into a panic. CPU 1 here still
> returns junk from these banks about once every few million reads. I can
> test a change there if that helps.
>
> Claude Code (Anthropic) did the log analysis and wrote the code change,
> the v1 changelog and the test scripts. I ran the test kernels and the
> probe on this machine.
>
>  arch/x86/kernel/cpu/mce/amd.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/arch/x86/kernel/cpu/mce/amd.c b/arch/x86/kernel/cpu/mce/amd.c
> index 1cc20b855b7e..9e6fe5798181 100644
> --- a/arch/x86/kernel/cpu/mce/amd.c
> +++ b/arch/x86/kernel/cpu/mce/amd.c
> @@ -345,6 +345,10 @@ static void smca_configure(unsigned int bank, unsigned int cpu)
>         hwid_mcatype = HWID_MCATYPE(val.h & MCI_IPID_HWID,
>                                     (val.h & MCI_IPID_MCATYPE) >> 16);
>
> +       /* Skip init for unused banks */
> +       if (!hwid_mcatype)
> +               this_cpu_ptr(mce_banks_array)[bank].ctl = 0;
> +
>         for (i = 0; i < ARRAY_SIZE(smca_hwid_mcatypes); i++) {
>                 s_hwid = &smca_hwid_mcatypes[i];
>
>
> base-commit: be3c65835ade4d487ccbeb08c827662db09ee7e2
> --
> 2.56.0
>
