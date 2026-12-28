Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471539;
	b=xm7Cz/psXvwIoSb41EQuMAbyxK/bFt2AuJo4DX1lsSbWV7nyGtf9na4UWZJplofkAHk3
	 6NuJWnBpOJlm/JJjPG1dzMUylwE9Y9Uqowqp1s1w0lUUDIrQsIgT7DietILEs3ElBEBZe
	 qQfbnafHMc6wNVf6kDheHsjaQv6eIKV2PRAaOlSyHhpzGSuZRfR89KykAta0xpfMN1DJ4
	 OS35VjnZlpZ5XUoYaB9gnAZ1kBzUWtkSXd3PaNxSGKQcy+6BTqjev13oBqB+CKqezdk8x
	 Rz2+N64P5R/+mm92YJURjbQmYnUM/ygT055ec+0bAeG8gZauPd6u8aZVa2nzHMrSD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471539;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c0tIRSPBC/QdN+cHxCV8KzyDXSZlYQhHyvDSDLTlI5o=;
	b=aacYzzxLUx+xICIf94vvlQPnLa6x7hj0KdL7BS44yZIs2R0RiP81i3COOGixsRS83esv
	 TS460/RQfNLkUoxK+2b2RaZE2fr7eDnzYfWBm94lfzE6mLQomYVfZBqJDtzd+G9sVBDGJ
	 O4zK3a7v7AlTV1q0nibU0Lc3+GzlJA3x2pt0of11cK69t9l4H5uaweZVXZnoXcvNBvuy2
	 QdghMLW8mHqsJldR7PUxiAYNY/dXsWzxq2Vt++/hJLqhI1C+pODVF5nh3vXIiOss45Nak
	 2b2ly6O7yoEO8Yk+6z+wzq2yxr0aGRFknmX6MlVnsvettz9XY1IxJDmLkfRK7rUpdtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=foqG8Ws1;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D59E3606A31F
	for <linux-edac@vger.kernel.org>; Mon, 28 Dec 2026 15:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=foqG8Ws1
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2B784497;
	Mon, 28 Dec 2026 07:25:35 -0800 (PST)
Received: from cesw-lenovo-m90-1s-i9-03.blr.arm.com (cesw-lenovo-m90-1s-i9-03.blr.arm.com [10.164.19.7])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DAAF43F632;
	Mon, 28 Dec 2026 07:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798471537; bh=UtOX9cw88Zb52Ip3iNF/ah7CevRRFL4A+7PBw2jSxbg=;
	h=From:To:Cc:Subject:Date:From;
	b=foqG8Ws1dOPhqP3tOQRqmZ6hdgJHeuDXxRrMSWlv9laB8XXDLDWa7QN19F6ktnLwv
	 dswFrNHT41btl1eBhEas2lcise35P26BiKl0uOdKFGW3jg2Liqu/vErbJMi4c6A46m
	 nHUw9rzal5H5Eo5u9l+qCQgFtoK11VehqkNykae8=
From: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
To: tony.luck@intel.com,
	bp@alien8.de
Cc: linux-edac@vger.kernel.org,
	james.morse@arm.com,
	mchehab+huawei@kernel.org,
	guohanjun@huawei.com,
	ardb@kernel.org,
	jic23@kernel.org,
	rafael.j.wysocki@intel.com,
	Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
Subject: [PATCH] ras: arm: Fix bounds check for CPER context payload parsing
Date: Mon, 28 Dec 2026 20:55:25 +0530
Message-ID: <20261228152525.572163-1-omkar.kulkarni@arm.com>
X-Mailer: git-send-email 2.43.0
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

log_arm_hw_error() reports the ARM processor error section through the
arm_event tracepoint. The context-info portion of that section contains a
variable number of records, each made of a fixed struct cper_arm_ctx_info
header followed by ctx_info->size bytes of context payload.

The parser walks those records to compute ctx_len before passing ctx_err
and ctx_len to trace_arm_event(). Commit 87880af2d24e ("APEI/GHES: ARM
processor Error: don't go past allocated memory") tried to avoid reading
ctx_info->size when the fixed header extends beyond err->section_length,
because malformed firmware records can place the header at the end of the
mapped data and fault on the size access.

However, the bounds check was inverted: ctx_info->size was added only when
the end of the fixed header was outside section_length. Valid records are
therefore undercounted, so not all context data is exposed to user space
through the tracepoint, while malformed records can still trigger the
unsafe size-field access.

Only read and account ctx_info->size when the fixed context-info header
fits within err->section_length.

Fixes: 87880af2d24e ("APEI/GHES: ARM processor Error: don't go past allocated memory")
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: James Morse <james.morse@arm.com>
Signed-off-by: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
---
 drivers/ras/ras.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ras/ras.c b/drivers/ras/ras.c
index 03df3db62334..2540538a16a8 100644
--- a/drivers/ras/ras.c
+++ b/drivers/ras/ras.c
@@ -74,7 +74,7 @@ void log_arm_hw_error(struct cper_sec_proc_arm *err, const u8 sev)
 	for (n = 0; n < err->context_info_num; n++) {
 		sz = sizeof(struct cper_arm_ctx_info);
 
-		if (sz + (long)ctx_info - (long)err >= err->section_length)
+		if (sz + (long)ctx_info - (long)err <= err->section_length)
 			sz += ctx_info->size;
 
 		ctx_info = (struct cper_arm_ctx_info *)((long)ctx_info + sz);
-- 
2.43.0

