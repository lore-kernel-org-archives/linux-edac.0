Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289709;
	b=bv86tySAd4beaNub/i1Ah22MCVsFMaVXX9Hqb1JeckNSYgEFb8qrP7DcEE6GeSzp4eir
	 Z1w25KYGKFvQaNFsaKxYz5+idwMs186IakIJGUYZaAETD3gzhgtbpdQebCEQunuclWfNK
	 PxfzIqm4atCeBwrRXt+IPeQNlCJeAJEWs7zz/KT8gPTCSdH34HcY/cW2OClSyFrcM0kuG
	 REfWw1xy4x0S3i0MhuGIaus2RvTLYoR7CUWqj15oJTHuwXn1Qu6JW8ESQUgmp0M0EEWHp
	 WDRp7P24FRF8q1RHg1b56llcXtXL6sy5ry4AdgX0RrDWEZBpQ08uinI+jPO2QQgCPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
	b=eSQ71iroC70UchtvOoIQwuqHtNHy3wnqWTBVGA1/7f6jf8o1lnAqgtv5IM4DUhhIpmRE
	 asSAogaSzreS1H3CIEfeSH3abErSzCqjhGLBVnxCdlVdteqGn1sFmP5YMwRABSHrK1vL2
	 M5WYdlUhCN4mb7YBxO6WVFeVZnrtbeVQrJTFvGMVJAKFY42d50JPQVEH10wXAL52toOtV
	 fGWcNgCTghSGNnIk3PILKRO+qx/n/CSBNP6J3UvnTeZ1xq6qSxyXdNmefdnTZ0NEwUnaD
	 t0t7ih28uQBnyJu+jPagWPd0kmfOJG6xnj6bv+bB69p5WVjDhy/vTDjGB6XmEKQvMEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBCA606A31D
	for <linux-edac@vger.kernel.org>; Mon, 14 Dec 2026 23:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS9CzUl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MU6wd0uB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6veA1319634
	for <linux-edac@vger.kernel.org>; Mon, 14 Dec 2026 23:08:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LfMYZXKbZaxvQi2eDJJThuPg
	NxcH3N2dR0SRZObyz98=; b=HS9CzUl95XDEFpe1yx9TxQkiPqwna5gG7fSom5JG
	MukpPxW5MNat+WgqdJI+DJQYsZ/le+8zn8NCQHYWN1zJLTc7hYqC6W2NBQFr5Yuz
	EYLefy/44OVS3YRJ4ogzN6+Vd4PHnYPjpMFfwZrooX3lKKjw5It6HY34qnxSBUnm
	2gSp8Ats3U+/KngpKbWFaWZy0wcWb8ipJrgSgJkB6rk98xpawWRx3DA0LuWIT4uh
	NEH5Khf/SoeDQEZvrmgRbDIiYXegoq4GpDa8EAws2Uu1fxBg+Im9tGR4+EP5qwSL
	0fp8ygZNvSHYaFZurrLEpEIpsY11uxE0r+M27XhmRjn9Ng==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjxea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-edac@vger.kernel.org>; Mon, 14 Dec 2026 23:08:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso199424eec.1
        for <linux-edac@vger.kernel.org>; Mon, 14 Dec 2026 15:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797289707; x=1797894507; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=MU6wd0uBue0aUpcjKEoxjvVeqzo46fzMBpaPxM60devOaJhE/gNSkAo//qmLZgCyM/
         Bi2vke3b2ICeXJLqYDrTy7InsKqmTXDk7Mr8py3Yj83+AEDauV8e1r44YPcFjqhCJKGJ
         pcx0flNAhC2uYpGpBO7Sws8Kr+gj3ElJBXG5Qrexz+3Wl2fA/e720BCUv90TrjoeCMc0
         B6g6mjZnI0iLA+FKFu9XzBr6CkYo7B+HjH5CZHJGMiF6CHtC1/fYmIWQ5Ae8FjHJRskm
         8RcoU2YOxPSZ4iixOh3hrF03qagdoWmBHx5AZKwL4DBw3NUs3jtkC+XUpN11MxiAF3ug
         LOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289707; x=1797894507;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfMYZXKbZaxvQi2eDJJThuPgNxcH3N2dR0SRZObyz98=;
        b=B88OMr46P/uybUWb3YqNqPpTAqY5ZjJaF48GkGCLuXJ3Q98UhlEMH0v6IWHgR2e7gC
         ddA1coGyrLGueqIHra4D8+qxMHgEGR3YavCPa0dN2ATElO96NYBD+/QOCjMDTX2U1s1/
         wzB3QmHTk3iExLk0Z7Iy+YiycV7NDVEBwJzxdSbZ0yAeqnBsc9fsHBoPONirNIyTd2d8
         dyO2DWbJFvdGvGxTTBOy8Cz9XHNo3au2Ilp1zD0dIC3oqFMDoIYesOAfrq09nP/xatCU
         XzYIHkuEqV/2p7rN2zAnQ+m/LtqHwp4rmY9AF+c0GVcNeI/qMmFosFmhMdREIBLrbG+b
         TLjg==
X-Forwarded-Encrypted: i=1; AL+hErEXgvOX8BXyt29k0mHUEiC8e8lUHZqXEVhTPP5jpKnBSUThSkLlcztrpnGxGPD5kjt7HMYI1IXIzMj2@vger.kernel.org
X-Gm-Message-State: AB4q+uEn0ugTljfopp14VJgMvxOibXO756GpU6Efvk28lCL4Cuz7uN9W
	rJMcheyqorQUVddyYSKSUkAVCnB6QtmECGOyX0oFXRL8pXCaPkEfmHh/IRrXtfMJjrcHIrSfzzQ
	i0yoN2nXw/dV05dw9ETNlFFEkHk+rYuTDMSiWKkv+AuieBAPJPHU4CA4iSV4IR4IM
X-Gm-Gg: AZFdTZf8/G4oguOimFD/Y44IkO+aUixn0qA/hRJEdjrPdDNI0vYkoXgsd0kTlA/B1IS
	t3KC4bmlf/1BLHTL/SCcbh4T10AnGr/RDpRKxWdlJQoY8ZDas+Ih4/boASP3oezrloKQGO3G1Fz
	tp664H3munmH2OKqw0R9dv/itVYmXu/y58uySHfAOH1kBV4WQUq6fJNw3cmI3WQPDi+KbCtqB3t
	jbOhNTTTeh+FalB/6UVKULPogmDtR9WIziv5KCpZFw+Lakpb8z+taLVpG3Eg5jXqDraDr8ILdXe
	mjnJTEqsK/sk5ulmUe7KzsFUfKKFLooCDkLDRXwu6VP16vtZit86Iwh83A+nFGpJkSaUoZ6NFxi
	Rm+M+1WWEr1XYJvgsyeBbNeDnQK4yIdz4ILi0P2JE/LGKRrbOzDgpYr9+IYqVsEbAKmHOJnLt5j
	uFUEOc6nCLzWBqnVF/j5TChA==
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289696eec.20.1797289707024;
        Mon, 14 Dec 2026 15:08:27 -0800 (PST)
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-38a40ad6d11mr289668eec.20.1797289706545;
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm177009eec.9.2026.12.14.15.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:08:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:08:23 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Borislav Petkov <bp@alien8.de>
Cc: Shiju Jose <shijujose2008@gmail.com>, rafael@kernel.org,
        akpm@linux-foundation.org, rppt@kernel.org,
        dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
        Yazen.Ghannam@amd.com, mchehab@kernel.org, jic23@kernel.org,
        linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com,
        Jon.Grimm@amd.com, dave.hansen@linux.intel.com,
        naoya.horiguchi@nec.com, james.morse@arm.com, jthoughton@google.com,
        somasundaram.a@hpe.com, erdemaktas@google.com, pgonda@google.com,
        duenwen@google.com, gthelen@google.com, wschwartz@amperecomputing.com,
        wbs@os.amperecomputing.com, nifan.cxl@gmail.com, tanxiaofei@huawei.com,
        prime.zeng@hisilicon.com, roberto.sassu@huawei.com,
        kangkang.shen@futurewei.com, wanghuiqiang@huawei.com,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <ayB259sZuh1Jpho8@hu-ashoraj-lv.qualcomm.com>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
 <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
 <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
 <20261204220446.GBaxM4_pbBnrQGJM5N@fat_crate.local>
 <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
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
In-Reply-To: <20261214190721.GBayA-aZFdxZeTvuRi@fat_crate.local>
X-Proofpoint-GUID: KJZT_wqEUvf1UsaAohNVIIvbYu1cAmBx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX+sQ7WWgAoXpc
 yvyZHHheuYrgM3iqE2GlqJ8moPcLjUsZ5LZRCo31F4td5xZEmLsfJtaXYoW1yNXvLiyyApPgCwl
 OYcuiSfPjhLFJoSXJJzD893UGUZqB74m9A/B5tz0LJ4fuui0cMaXkbgF//0/LYkRPY3SvA6n/1k
 4xv8Q3VIfOPYFnpMj2ZoZbQtHbd77eZLBSXonkqnZYQjmptOsvoy1VnpCg5j74u6V/FoLEhcxc1
 qNyD8vk9qwPiYu1xfE7BHvTzZI3PKaW8emCOTDNkGKw88EBCwt41SLpa4qW5U3uBw7FR6WnBPnM
 QJYvSfrvHAo0pbUnQGsLCkbPk60D+S9xX3x4sO8C0XdXl2r91R1RFt2fRB38ubqePbKVfaw9sOu
 1Bh/0QUms73xqBtrJPdQreh3QWdWsYY46YchvTsl7TRvy+DKijqpfWqW6lozCkRYS46AITf9iCc
 lvMLQ6XK70R8bYQ1mjg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2076eb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uuYq4WzTRrhTXX7AyMUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: KJZT_wqEUvf1UsaAohNVIIvbYu1cAmBx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfXwYRKBuMELzpj
 jWk6Eoa1Pne+4oLxIIv1Ps9GO35jvijwIHi2fV9lUBFl2MAvLZUpSi+onAjHV/JxzwNpEYhW1m3
 N+8OiHzG2pZ0xOfHIksyH3oRXPpC8VM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140092

On Mon, Dec 14, 2026 at 11:07:21AM -0800, Borislav Petkov wrote:
> On Fri, Dec 04, 2026 at 02:04:46PM -0800, Borislav Petkov wrote:
> > Sounds overengineered and not really necessary. Lemme take a stab at
> > simplifying it.
> 
> Ok, first question:
> 
> both background and demand scrubbing are initiated from userspace, AFAICT,
> either manually or with tools writing into the respective sysfs nodes.
> 
> So, how about I rip out that scrubbing monitor thread and all that silly logic
> around it and let userspace handle that? Userspace can poll the sysfs nodes,
> it will know when demand scrubbing is done and when that is the case, it can
> restart background scrubbing. The kernel driver is simply executing commands
> and reports status - nothing else.
> 
> Any arguments against that but for keeping the ugly logic in the kernel?

Thanks Boris!

I think it makes sense to simplify as you propose, if something pops up
we can address them later once we have cleaner code. 


-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc
