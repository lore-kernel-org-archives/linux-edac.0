Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594085;
	b=UFl0vsTTPHkxyataUx4TTlE3gxwMmL4jzM09PCmoiGpMW9B91cjtFsFC2ke/mUid8ivp
	 Rnap2t3St+ILquYwd7M01M9o5UUpL8nZYxnIodd/msdwqlt3zCBI6plfof95QnsZI8egR
	 EIsyhYgdwklW3UtH8dSXx5d/nhYpHteC5nBrUW0RAl+jxdVpfFZ7tYdWNJPvwu/dCxOJu
	 hGTaaChpmE9X0o+rTpD/vwKDlo95Vjshtmhab5Zv/h8V5mPBG+FWsouY43g+VYzL9jjsj
	 8SyGRxnWotJIYyiVHAdC2jYXQns/waN9H9RDZYhtcSRsHu4PrXSTyR3voAityKx3EoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G3IAVCMZH/xgCdy75XHxfCgdylNbU+uVLPw75zpDqDE=;
	b=hQrJPNswP+2LhSkc+tM4h4dW3FPNRPyewj3izPNkJTgi6R1nS6fInX3F+54KnTj4W4VY
	 C13FfTZxjm2Fq+mfGEOgsaeDnf3VcYbaA8kXyC8qQzYkwmtNpWpZAKuL9r3jTcNn9pGiL
	 IrZBJjIym81ONobh84dWYMiTjJBDGezgRummMYCMwFNxi/1LCrSqldaEFk9KfV3V4QqCT
	 vxOK5onVbmV3Izxr8C1T7Ut9DCeMMnl60LILG7HQ3DagjZqWBKMSzCyGj3jK8hK6yy+9W
	 yNhLXQLNaw4rArvr1Ni4EKILI+Bl/FcfmmSbl5BJXVYcLIK1K/s/K2wTvMHMM4UDgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQSF3bHc;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAB1606A31F
	for <linux-edac@vger.kernel.org>; Sun,  6 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFAB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQSF3bHc
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-36f936424f2so649513eec.1
        for <linux-edac@vger.kernel.org>; Sun, 06 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594084; x=1797198884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G3IAVCMZH/xgCdy75XHxfCgdylNbU+uVLPw75zpDqDE=;
        b=pQSF3bHctHESm2xRAA4DZr3MjIT1t0GPZ2o4E/J15v0bYes2uCeQuGs7F/iz0hH7iE
         gbCXqLy6mauc89nepEAaGLvijVhFhsA3NHcZebW6YTql7GTDKwK5WqM6783f94Z5pVD7
         hdmjkK/vq4JJ9+KXg+EQms1QFeBwhfS3jIwyoSUzDj+F3zCjIIG1C5NjcaiGiWI1UZzd
         Wm1SckdXBr3/9b1uoEJqNCprgHMTTT1HwLXYd2GqUfY0Y5XjQRvdbh0mW9ILLv8YJFRr
         kL2gzUvzJMGC1CqPDWVN23a8Y30ObHbKaJR3fsYbgoofL1c5Hx5rRsp0Vzwkx1Zj3QxI
         eYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594084; x=1797198884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3IAVCMZH/xgCdy75XHxfCgdylNbU+uVLPw75zpDqDE=;
        b=0wNVP5n9UoAMYa/9PWb4vz8V6nTBjvXZUTGyz6kk24s4dpzG4zG5YAYiy4aSso7aMR
         1/zKFD2VEUju9jqe/1839X3NpoFmUhtmjDBysVz0SEzgmUbMDFHTOMBcc+0JrlG41aTD
         Ww08qhoRjP4RTQS5xEaTMA0QWCG8OuYb5eHNXcvzR79YTNRk0lsb7uLXEjxBIn//BB5t
         QVcS0PJs/vP4z6n1y1cavQtUkJtQQ/kgHSIuPPD56EcYDmhxmJJ/VOvgoY9Pn11AFouu
         zeZfB6/QHHVerYN2OnySCUpIzxEv9HBihTTqwyG5x7OURs3rqVmeQ2Mp88tnA0xLlqU+
         cYOQ==
X-Gm-Message-State: APuU4Z/wHkq/BBcNBLOCMFHR9YZjrGYAA47CrdU7ynkfrN33kr079GRR
	B81cFvKm5dNRZtzK+TUxJmEgEw8WnTThopp+w1Qx0+QuPKl8LifpD5Mtb1KmrJt6
X-Gm-Gg: AZFdTZfCs+ZhHJ7I4qGzP73fZurTjLj4yJ7EjY2nlbeusDvEJPJvKnt92zN7trTRoyU
	8G1Kpts9unr+3Tr2FUaVYhR6wJTu3PdbWZkcc0dk/lJiADxOwdCHR+WMB3IpfqKOfZorDEcCvut
	xid+ywuTw+xtvpesU8LbhADQBvqWF+7d/oKyvmSIkQzhqUzdry5gwQSCK7o3LXFF8O36RdbzUhB
	ifh/1gEdsWdNwox7rGMOv6AdMJDcfzoknQa3ExISQoFzpZOBHiggn/v3b30ZHJWYeDlhXBWv5k9
	mcHyuRSSJH4SnZ3gRs1NKvo5Ya8BQpla1rz+woCU6hGhiw3yJT+s68q0/NO2LH0ivG/uYqN7vMD
	ryf2/w2r+HxQIkfGemQLID2JhgOpSNISVF93AXGmqwLKjZyPkYdLrXHp148SfWmWMCLbP5xy1U1
	4z89a47zFg1h/GabMjPzz+qotLACM7d2X91WW+epcXaMuZO2x8MNtxA6/XGzfD9xZU9rAr2Uq8e
	ftMZRCzomOHdETH76U97BUN2OwhOHXqdh0b7J0O/asj+KPlrF+/gUM0ZNn/p1Pda3K7R0tU4lJY
	1/AlbfN4mKnZSAWGIjwibS63W+2dm7daW8biRqCd1yp0UMe6b9nTY4GRfHSDliHOrzvJDueFPxT
	bgi8Cyxd1wGnnaA9LeJC/HMu9lG7/EF7rHA/FVFsDop3obOxJ7RFVgpz+cx44NwGl6rypiK8gwb
	7IlUziLu7GHJgtww6PJQjB
X-Received: by 2002:a05:7301:7d0d:b0:387:217d:98d with SMTP id 5a478bee46e88-38752151bfdmr8573357eec.32.1796594083802;
        Sun, 06 Dec 2026 13:54:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm50362399eec.7.2026.12.06.13.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:54:43 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-edac@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Subject: [PATCH] EDAC: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:54:38 -0800
Message-ID: <20261206215439.240375-1-enelsonmoore@gmail.com>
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

A few EDAC-related files contain GPLv2 boilerplate text in their header
comments. Replace this text with SPDX-License-Identifier comments. Also
take the opportunity to fix a few formatting issues noticed while
reviewing these changes, and remove the file path from the header of
one file, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/edac/edac_module.c     | 9 ++-------
 drivers/edac/layerscape_edac.c | 6 ++----
 drivers/edac/mpc85xx_edac.c    | 8 +++-----
 include/linux/edac.h           | 8 +++-----
 4 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/drivers/edac/edac_module.c b/drivers/edac/edac_module.c
index 1c9f62382666..2fc54abf3549 100644
--- a/drivers/edac/edac_module.c
+++ b/drivers/edac/edac_module.c
@@ -1,15 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * edac_module.c
- *
  * (C) 2007 www.softwarebitmaker.com
  *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
- *
  * Author: Doug Thompson <dougthompson@xmission.com>
- *
  */
+
 #include <linux/edac.h>
 
 #include "edac_mc.h"
diff --git a/drivers/edac/layerscape_edac.c b/drivers/edac/layerscape_edac.c
index a2caa7fc5412..e6ba7e938385 100644
--- a/drivers/edac/layerscape_edac.c
+++ b/drivers/edac/layerscape_edac.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Freescale Memory Controller kernel module
  *
@@ -8,10 +9,7 @@
  * Derived from mpc85xx_edac.c
  * Author: Dave Jiang <djiang@mvista.com>
  *
- * 2006-2007 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
+ * 2006-2007 (c) MontaVista Software, Inc.
  */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
diff --git a/drivers/edac/mpc85xx_edac.c b/drivers/edac/mpc85xx_edac.c
index 7bb13f85ce57..739dca6b9ede 100644
--- a/drivers/edac/mpc85xx_edac.c
+++ b/drivers/edac/mpc85xx_edac.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Freescale MPC85xx Memory Controller kernel module
  *
@@ -5,12 +6,9 @@
  *
  * Author: Dave Jiang <djiang@mvista.com>
  *
- * 2006-2007 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
- *
+ * 2006-2007 (c) MontaVista Software, Inc.
  */
+
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
diff --git a/include/linux/edac.h b/include/linux/edac.h
index f7a8218f9cc0..fb384ab10e5d 100644
--- a/include/linux/edac.h
+++ b/include/linux/edac.h
@@ -1,14 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * Generic EDAC defs
  *
  * Author: Dave Jiang <djiang@mvista.com>
  *
- * 2006-2008 (c) MontaVista Software, Inc. This file is licensed under
- * the terms of the GNU General Public License version 2. This program
- * is licensed "as is" without any warranty of any kind, whether express
- * or implied.
- *
+ * 2006-2008 (c) MontaVista Software, Inc.
  */
+
 #ifndef _LINUX_EDAC_H_
 #define _LINUX_EDAC_H_
 
-- 
2.43.0

