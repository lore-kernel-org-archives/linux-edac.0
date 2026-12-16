Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408939;
	b=TO4BSmTomevdZloFBAuX/CpSwqfuFP6SPYWhoN2DUeHj3YrgeUS2y7kAKVS+qBUBJ9qg
	 vMqCw3GAks3rMFygyjzNT+TEG/7l+ZZTPXLIX95+ICYGOb3/DJZkhbSoT02BBon4mo9lF
	 kD1P0II1Y+sQ95p/HGuh/UQ+/Nk80yRV+LDdx5fX8upFITiOeT+CjmJCaMzWS4rJ9BFny
	 5mJjahoam4dx8jLQQve4DszgnzCbdkTIs6ja6dhX38umN/UzzqQyEiZwdWc+nVLJp8mMh
	 6/5rr4uoHCjk2uJn9ONFPa9hjyk6u7Gx397Rpot7c9HRBArRd/Wx4/Br3gosdAX7CZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408939;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EKbTjBHBd6HfuJ3ECZTH6wd0cA5+6Od0av6XRG4xj7A=;
	b=Zb1zdTI3rPFYCu3rynpJRWkt39B9y63w1ZLcGIieDENeuw4vh6CQ+s7/PA2VfOiAyYiF
	 p3s2uhw59+9fg0HDu1oYznb4NPZQLGOLxnQMqPycbm0Wlr9DGusjZNHnIyuSBrC859Qf0
	 5FTHer27Q4InikAvfBanaielaA5xsj1w1r/QlIhyT2uwPjdzIDRDm0OsYP158x1vcA2v5
	 D+AeQh5mBywa/acuZordqFh3SoTto3ZCcs1PpF0jGzMy6HX5iYQqNUbO/zWlL4KYcHMod
	 Z7ai2S/USU5/guSK8LlC1syI1Nx0dPDTD6L64X1o+koEFngRYjtvnfg6AY2zmLRlA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y+0T4KDz;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05BF606A322
	for <linux-edac@vger.kernel.org>; Wed, 16 Dec 2026 08:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05BF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Y+0T4KDz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797408933; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=EKbTjBHBd6HfuJ3ECZTH6wd0cA5+6Od0av6XRG4xj7A=;
	b=Y+0T4KDz4/UkwCh5k++NSZq54E4qK6vgYzjbCg6+g3x/CWgKYxJkq7SQcEcrXBSsbMWwrGXM2qqjLLX/pL/Ex025wm85wj3PcfgZM+UF0cGsY2S6hT9b7SxxfRATSZM0FINWw/cyFnhbfa9380YRB5EvYC1aBVkF5/wMMDcyrJg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHXbMfi_1797408922;
Received: from localhost.localdomain(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHXbMfi_1797408922 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 16:15:32 +0800
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
To: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: linux-edac@vger.kernel.org,
	Qiuxu Zhuo <qzhuo@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Xunlei Pang <xlpang@linux.alibaba.com>
Subject: [PATCH] EDAC/i10nm: Fix DDR5 DIMM type reporting
Date: Wed, 16 Dec 2026 16:15:19 +0800
Message-ID: <20261216081519.81184-1-qinyuntan@linux.alibaba.com>
X-Mailer: git-send-email 2.55.0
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

skx_get_dimm_info() assigns MEM_DDR5 to all DDR5 DIMMs. As a result,
EDAC reports both registered and load-reduced DDR5 DIMMs as
"Unbuffered-DDR5" in sysfs.

Read PCU_BIOS_SPARE2_CFG[13:12] once per socket to identify RDIMMs
and LRDIMMs. Keep MEM_DDR5 if the register cannot be read or the
field identifies neither type.

Fixes: 479f58dda25b ("EDAC/i10nm: Add Intel Sapphire Rapids server support")
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
---

Notes:
    Tested on Intel Emerald Rapids (16 x 64 GiB DDR5 RDIMMs) and
    Granite Rapids (12 x 64 GiB DDR5 RDIMMs).
    
    Before the fix, the dimm_mem_type sysfs attribute reported
    "Unbuffered-DDR5" for all 28 DIMMs. With the fix, it reports
    "Registered-DDR5" for every DIMM, matching SMBIOS Type 17.

 drivers/edac/i10nm_base.c | 38 ++++++++++++++++++++++++++++++++++++++
 drivers/edac/skx_common.c |  2 +-
 drivers/edac/skx_common.h |  3 +++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/drivers/edac/i10nm_base.c b/drivers/edac/i10nm_base.c
index cd9fbddfa3c9..4f563df6e614 100644
--- a/drivers/edac/i10nm_base.c
+++ b/drivers/edac/i10nm_base.c
@@ -610,6 +610,38 @@ static int i10nm_get_common_munits(void)
 }
 
+/* Read the DIMM type from PCU_BIOS_SPARE2_CFG once per socket. */
+static enum mem_type i10nm_get_ddr5_type(struct skx_dev *d)
+{
+	const struct pci_bdf *bdf = &res_cfg->pcu_spare2_bdf;
+	struct pci_dev *pcu;
+	u32 reg;
+	int rc;
+
+	if (!res_cfg->pcu_spare2_offset)
+		return MEM_DDR5;
+
+	pcu = pci_get_domain_bus_and_slot(d->seg, d->bus[bdf->bus],
+					  PCI_DEVFN(bdf->dev, bdf->fun));
+	if (!pcu)
+		return MEM_DDR5;
+
+	rc = pci_read_config_dword(pcu, res_cfg->pcu_spare2_offset, &reg);
+	pci_dev_put(pcu);
+	if (rc)
+		return MEM_DDR5;
+
+	switch (GET_BITFIELD(reg, 12, 13)) {
+	case 1:
+		return MEM_RDDR5;
+	case 2:
+		return MEM_LRDDR5;
+	default:
+		return MEM_DDR5;
+	}
+}
+
 static int i10nm_get_ddr_munits(void)
 {
+	enum mem_type ddr5_type;
 	struct pci_dev *mdev;
 	void __iomem *mbase;
@@ -630,4 +662,5 @@ static int i10nm_get_ddr_munits(void)
 			 j++, base, reg);
 
+		ddr5_type = i10nm_get_ddr5_type(d);
 		for (lmc = 0, i = 0; i < res_cfg->ddr_imc_num; i++) {
 			mdev = get_ddr_munit(d, i, &off, &size);
@@ -660,4 +693,5 @@ static int i10nm_get_ddr_munits(void)
 			} else {
 				d->imc[lmc].mdev = mdev;
+				d->imc[lmc].ddr5_type = ddr5_type;
 				if (res_cfg->type == SPR)
 					skx_set_mc_mapping(d, i, lmc);
@@ -815,4 +849,5 @@ static struct res_config spr_cfg = {
 	.sad_all_bdf		= {1, 10, 0},
 	.pcu_cr3_bdf		= {1, 30, 3},
+	.pcu_spare2_bdf		= {1, 30, 5},
 	.util_all_bdf		= {1, 29, 1},
 	.uracu_bdf		= {0, 0, 1},
@@ -820,4 +855,5 @@ static struct res_config spr_cfg = {
 	.hbm_mdev_bdf		= {0, 12, 1},
 	.sad_all_offset		= 0x300,
+	.pcu_spare2_offset	= 0xdc,
 	.reg_rrl_ddr[0]		= &spr_reg_rrl_ddr,
 	.reg_rrl_hbm[0]		= &spr_reg_rrl_hbm_pch0,
@@ -836,8 +872,10 @@ static struct res_config gnr_cfg = {
 	.sad_all_bdf		= {0, 13, 0},
 	.pcu_cr3_bdf		= {0, 5, 0},
+	.pcu_spare2_bdf		= {0, 5, 0},
 	.util_all_bdf		= {0, 13, 1},
 	.uracu_bdf		= {0, 0, 1},
 	.ddr_mdev_bdf		= {0, 5, 1},
 	.sad_all_offset		= 0x300,
+	.pcu_spare2_offset	= 0x3e4,
 	.reg_rrl_ddr[0]		= &gnr_reg_rrl_ddr,
 };
diff --git a/drivers/edac/skx_common.c b/drivers/edac/skx_common.c
index bfd0cd1689ed..eef5c5081c58 100644
--- a/drivers/edac/skx_common.c
+++ b/drivers/edac/skx_common.c
@@ -757,5 +757,5 @@ int skx_get_dimm_info(u32 mtr, u32 mcmtr, u32 amap, struct dimm_info *dimm,
 	} else if (cfg->support_ddr5) {
 		banks = 32;
-		mtype = MEM_DDR5;
+		mtype = imc->ddr5_type ?: MEM_DDR5;
 	} else {
 		banks = 16;
diff --git a/drivers/edac/skx_common.h b/drivers/edac/skx_common.h
index 777252cca809..ceb7e1265528 100644
--- a/drivers/edac/skx_common.h
+++ b/drivers/edac/skx_common.h
@@ -160,4 +160,5 @@ struct skx_dev {
 		int num_channels; /* channels per memory controller */
 		int num_dimms; /* dimms per channel */
+		enum mem_type ddr5_type;
 		bool hbm_mc;
 		u8 mc;	/* system wide mc# */
@@ -298,4 +299,5 @@ struct res_config {
 			struct pci_bdf sad_all_bdf;
 			struct pci_bdf pcu_cr3_bdf;
+			struct pci_bdf pcu_spare2_bdf;
 			struct pci_bdf util_all_bdf;
 			struct pci_bdf uracu_bdf;
@@ -303,4 +305,5 @@ struct res_config {
 			struct pci_bdf hbm_mdev_bdf;
 			int sad_all_offset;
+			int pcu_spare2_offset;
 		};
 		/* imh_edac */
-- 
2.55.0

