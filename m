Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674481;
	b=P8jfM343oxh4Nz2jLOlM6uDH1Z/9rc65+6bhjx6xbvpHwhprzHV52+am/cwQEuOM+jxE
	 Rfh40Wmj/1zUNUEqfRmCctFe6kbYKLf5+/LzdCEtw3STvtjPeAXx7xGSFa4wOzji5YVJW
	 +JaB4mc10gSG+RLjHkSrQT4/05u0s8trydJtplfdbt6f597lpUwH13CF1kHBNq+/ygVm8
	 hgnL0GmjeQxzI023aMNSxGROjZZoEJol3e0V+n/QpksYPLyaPH4GgriMw+i6mZR6K6dbJ
	 0McRcbB/WLicsLkDKvRGVhq34kK4d/V7tyk7Oy971FrsIIf47hCO+pmUFBTb9T38B5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674481;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=f3e9AWnBPgM7hmMILVMQ2+oCQ36L6MMMmets3GbjGVM=;
	b=W+HxOLS68q3gyRuvjB5or69bqBuo1QrhQjoVnNvo5i3q97MD2ogajL/kns8aLI1qw7WT
	 whFaRj8+42y8L5jR3zMrPL7kfAk3AvJ7zyNnHv2Ee7fDXW/4Y9/0NYIo0v7PTStYjoS6N
	 yOQfd4B84Q279zvSuntUFApacqNDgZqQHqYmIi6Tml8GjQFuK4Qh1tMtaPiSZ/LrU5H7R
	 rK3+o9uy4XSmw+bJPkLPp6Te11bMujeksrO1JW5oMq5YQ3KLtQWn8xWe1qyjZgNNR37SQ
	 csimjrBz9in/QQHNBH6gsExOiGTsEyj75+2VQtktc1XGTsXUhtGuv/wLrS8uuOp7WAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airkyi.com;
	spf=pass smtp.mailfrom=airkyi.com;
	dkim=pass header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=pXS7ImRn;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A05D606A32F
	for <linux-edac@vger.kernel.org>; Sat, 19 Dec 2026 10:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A05D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=airkyi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airkyi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=pXS7ImRn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1797674442;
	bh=f3e9AWnBPgM7hmMILVMQ2+oCQ36L6MMMmets3GbjGVM=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=pXS7ImRn9FvSR6ClHpWOdJ50wpKD3wAMeFqa6ILQZIaKtVcawO9COwSwFf35gLHCd
	 WoqSHDLAGAoZ7kXX0DOz0idMyZzFvLD5L8pVqQZiZ//MOd6Cdvp1Z5ARu0jK7gWwIK
	 fHRabXRNlOGJOhKBovgZ/1T5XNdzmD5aMclUhvHc=
X-QQ-mid: esmtpsz16t1797674440t85194e72
X-QQ-Originating-IP: DSYO+L7xn+gQF6RNsuv5jQKkz2wvH9iz0yb3vPiuheg=
Received: from [172.16.12.90] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 17:59:26 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17016281428553446580
Message-ID: <B0D5822E361B17D4+0a609c9f-87ed-4c4c-bdce-e5a46ace75a2@airkyi.com>
Date: Sat, 19 Dec 2026 17:59:25 +0800
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: EDAC support for Arrow Lake-HX (8086:7d1c) - working out-of-tree
 driver, test hardware available
To: Emba Consulting <hello@emba.au>, "Zhuo, Qiuxu" <qiuxu.zhuo@intel.com>,
 "linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
 "Luck, Tony" <tony.luck@intel.com>
References: <SY9PR01MB108527BA385DE411FE1B69FB0A9FD2@SY9PR01MB10852.ausprd01.prod.outlook.com>
 <CY8PR11MB71345DC82A8AFE8146DFCE2D89FA2@CY8PR11MB7134.namprd11.prod.outlook.com>
 <SY9PR01MB10852E9F6484A7DDBF3E8D898A9FA2@SY9PR01MB10852.ausprd01.prod.outlook.com>
Content-Language: en-US
From: Chaoyi Chen <kernel@airkyi.com>
In-Reply-To: <SY9PR01MB10852E9F6484A7DDBF3E8D898A9FA2@SY9PR01MB10852.ausprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MLQK/Qc97rZTKkeKdscXFCo10KCNAfwzq3kFx82s81isDxuG0i8vfxnN
	s6y3JwNR/kOQXYvibo+7PBZfeY1t21XTCzZaW2bLF1BN3Nnoim6kyfpNFXGCKoS23paXWUU
	uc2EMiQMrJkarrHODJifawLW8GaZcM6ji2Kc+f0ulyWOKAWuQkIDDv0aiis0DMJCnFVLiV4
	o6l3ABHJzlYmEe7kekcwVR+tzn80wkENa3bP7jNLOWwkg2jxrnU1C6bbfuVLDnnL7uHv3gI
	p73WDcLomuYpNaE0NF01sQ50CDbya97hcJRlmPZVEd6NmI6Pb6n69LXldugY5sOuMQg4xdw
	81lglSDvYaSfdUkA7x0fZuvdgoKvvPKezKy6Pj1sFidCruXqSlAaauNknHCaVE/5UfyJatt
	VG/k933iF3sRCQvKzC/+lBAQ9nW7OrgaRva0INfoTAqOZhXISdGfG68SG634KQJsiNHx7qU
	N8tDAQSrzF6haoAdivrebJVcZFCICBLXLGktbDj8iWZquwzbxp8nGhOEZ61zPspR3L/qVUO
	cE+cvH4lSqSAbvS5qlSnG5Q5e+sWOqiHWs9IYQt8Hxmlfk/y9v1UBy6OKrlow7fjBwHlu6M
	ANAHshhBiCMl6/UQnoAeLPEu/cuTje91cJ1qqrquai+Lp05SihLGhLj8ocveCBQ2dI8Stui
	9tzEN5O7Wx+2+u5W98EBNqpPALRyDXOWddiWVHrTPrdL11pl800osJr3WkP5UkZTsGL+Dzj
	+BcbpsA8gQ5BwaNL35neqaCAGcQ770E4KP1rPu4TSsQ83byfvB59K12Ss3AhDSu7BLgq4D7
	11AYvaqMpxQKWANemoEsiUqpwrMNt/7xdNJDH+q7YBivYHE9W0CWHreq1lXPiFXAk80Zyae
	7h0uAm2mi8rNKdGI1txjXRA7GxpPU7ZV8yg1IkNHeQaMOxPfdBnhy+1fp6r0UlvCd4wKwxb
	v4zM1Np4lnikjrnS7+wCNHpnb/nbgfrz7MsBL865Yzh3UGJgo2wRHdol9lvJORAVcBfg=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Hi Qiuxu,

On 7/13/2026 11:52 AM, Emba Consulting wrote:
>> What does your BIOS tell you about the ECC type: In-Band ECC or
>> Out-of-Band ECC?
> 
> Out-of-Band. The populated DIMMs are physical 80-bit modules and the
> BIOS reports ECC present (SMBIOS; consistent with out-of-band):
> 
>   dmidecode type 16: Error Correction Type: Single-bit ECC
>   dmidecode type 17: Total Width: 80 bits / Data Width: 64 bits
>                      (both DIMMs: SK hynix HMCG88AGBAA095N,
>                       32 GiB DDR5-5600 ECC SODIMM, 2Rx8)
> 
> Register-level behaviour is consistent with the out-of-band /
> ie31200-style design: on this die the rpl_s_cfg-family registers are
> implemented and decode correctly against the physical population -
> ECCERRLOG0/1 at MCHBAR+0xE048/0xE848 read as zero (no CE/UE observed
> yet), MAD_DIMM_CH0/CH1 at 0xD80C/0xD810 decode to 16 GiB / 2-rank per
> DDR5 subchannel (one 32 GiB 2Rx8 DIMM per controller), and the CAPID0
> ECC bit reads ECC-capable. igen6_edac (in-band) has no 7d1c ID and
> correctly never binds on this system.
> 
> Given that, would you take a patch adding 7d1c to ie31200_edac? The
> open question from my first mail is whether rpl_s_cfg can be reused
> as-is: its error-status clear is wrmsr_safe(0x791), while the public
> EDC register documentation for this family (doc 835538) describes
> clearing via PCI ERRSTS - if 0x791 isn't valid on this die it would
> need a dedicated cfg. Happy to build and test either variant on this
> machine and report back.
> 
> Thanks.

Just checking in on this. Are there any updates? Thank you.

-- 
Best, 
Chaoyi

