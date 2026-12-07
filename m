Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.76.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664992;
	b=JrSRRRdXc1szGFA9pCPyF+ZDTVV3VtBFco4ntoPxPjIUBtrtP3AF4T8XJUzbziEPs5L7
	 m68ZY/eQjWgbJj1EcTV6scE+xhD5g6OXkFx4V1gC9fCt7Kd6h+kJJuygTWek6EvlHJK9S
	 4Px5uCK8fEMOq640E9HUKjD2owtq4zTPNDaGUUnJ2L1PHpyo19xycRELV3yJ0xPAubbu9
	 2sZNQgep1DmmsodfEWXsndxymCg6ugbD90dsD0lLzo/13cVXK6Xeo9NpNRWGhG9Jx7Yse
	 MxAGa+k0yjL9heskN07o04O+QHl5nVBes4F2hRW4qP9XMdbMR+MR5QMdDUGZAyGxGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664992;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=O5adYt2HIc0XFw3O3yv4Frh8YNxeTAM6Y1vhtupzA0E=;
	b=AY1vvuMKaU5vs994q00py3YhSpFL9SnkFmkIq6XZRByWfOGrM6xahJnz7X5bCmAUt9ru
	 72WUByMH9l+DtfqjqTKp+v+cPCKd8WAVHnAR5eFadY+VAZbFILepqR4aGQ9wPYlxCwbSS
	 YfThPchuVhrqHCc5oNK40VtS2Zi5MnmXle2ZS0oI6ZXvBMT4Hr0325UkWRcOXfJ/rS2oV
	 Gi8rTtj8jgZBT9Q1yNdHRrdSVFdFB2je8eMtkz9sY6UvRKUiapNyg8oAhO8Wamya6ywnS
	 uAAYzhY3YaaNSWNP9kOpzNEE5pZHpxZtKSkKucrgSz36KFu5Vtv29TgLIgOdhePoz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=drivenets.com;
	spf=pass smtp.mailfrom=notifications.drivenets.com;
	dkim=pass header.d=drivenets.com header.i=@drivenets.com header.a=rsa-sha256 header.s=2ngj7kjimbgwlaksid3duu3caqiyw6cw header.b=nlqKOw0A;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b="Pk7/ay10";
	arc=none smtp.remote-ip=24.110.76.197
Received: from i76-197.smtp-out.eu-west-1.amazonses.com (i76-197.smtp-out.eu-west-1.amazonses.com [24.110.76.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AB8606A321
	for <linux-edac@vger.kernel.org>; Mon,  7 Dec 2026 17:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AB8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=drivenets.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=notifications.drivenets.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=drivenets.com header.i=@drivenets.com header.a=rsa-sha256 header.s=2ngj7kjimbgwlaksid3duu3caqiyw6cw header.b=nlqKOw0A;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=Pk7/ay10
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=2ngj7kjimbgwlaksid3duu3caqiyw6cw; d=drivenets.com; t=1796664990;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Transfer-Encoding;
	bh=6dzkbg5ZmHOZ8EmbEEAJCY5D6ROYmdu1jGhFJ5J43hA=;
	b=nlqKOw0ASzv8gBzZFrd6EulhEymF8v1DfzPAXbGEZKxlZJXjLjuX7BCfCdCbUcTg
	0+emFkcAk3q+eU24IQJLZUagE176jLmRAabSgv8aZHlJ3c7ruarVpFOk9MeppagFkgF
	62LMBnkLeQxWIyiEZ3QMk/vYul4s3o/noPHaDibAHn81doc5EeABN4nSD52xHokOHb6
	AqU/cCBTvb81uGcCvdUyBUTP6eUXdu4XwNRHAXvwJ+YRsQl6wzjswToGwwC06c+GnYK
	knRqtlxwbEy9gYZhMUsq0f9kmbyi2HHLsYMATkb9jShzr+Y5gWXNaiSjjPeZyZyR4E7
	+BxjAYQmwg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796664990;
	h=From:To:Cc:Subject:Date:Message-Id:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=6dzkbg5ZmHOZ8EmbEEAJCY5D6ROYmdu1jGhFJ5J43hA=;
	b=Pk7/ay106T7Htz3MZwUbIcc5xs+fGpZrW9UWajaxwVUM74C3iSdtsEyvYtX/WmJv
	/nJJUgoJLpZ0S+obe8OV5zboasR0cCv7kIvZsPjZ+LC6Fpyve80BuqXQB2gpU+C0l2D
	0xzw0BqUKkyPk4p7MQ1HRUW3cywRs3gTcscZYw2Y=
From: Niv Bromberg <nbromberg@drivenets.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>, linux-edac@vger.kernel.org
Cc: Devang Vyas <devangnayanbhai.vyas@amd.com>, 
	Ramesh Garidapuri <ramesh.garidapuri@amd.com>, 
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>
Subject: [PATCH] EDAC/amd64: Select the v2 UMC register layout for Family 19h Models 40h-4fh
Date: Mon, 7 Dec 2026 17:36:30 +0000
Message-ID: <010201a251941ac1-42446785-6193-46f0-877a-9fccba67585a-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.34.1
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
Feedback-ID: ::1.eu-west-1.3U9o3KJ/2kQvj+TvM/rG99/IlgDcztBDpzkiTUryktE=:AmazonSES
X-SES-Outgoing: 2026.12.07-24.110.76.197

The 19h:40h-4fh initialization path enumerates four UMCs but leaves
zn_regs_v2 clear. This causes the driver to skip the type check and report
installed DDR5 memory as Unbuffered-DDR4.

Set zn_regs_v2 for this model range so the driver uses the DDR type field
in UMC_CFG and the v2 register layout.

Signed-off-by: Niv Bromberg <nbromberg@drivenets.com>
---

We observed the DDR4 misidentification on two 19h:44h systems. All UMCs
returned UMC_CFG=0x80001701, with the DDR-type field matches the driver's
DDR5 encoding.

With zn_regs_v2 set, the driver correctly reported Unbuffered-DDR5 and
accounted for the full installed capacity with both single-rank and
dual-rank DIMMs. On the dual-rank system, CS0 and CS1 were enabled on every
UMC.

In an earlier off-list email, Yazen said he suspected the v2 layout was
correct and would try to confirm it from the product documentation. Can AMD
confirm whether the full UMC v2 register layout selected by zn_regs_v2
applies to all Family 19h Models 40h-4Fh, or whether we should narrow the
patch to specific models?

 drivers/edac/amd64_edac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index a8e76a79833b..93bfba2c1b7d 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -3862,6 +3862,7 @@ static int per_family_init(struct amd64_pvt *pvt)
 			break;
 		case 0x40 ... 0x4f:
 			pvt->max_mcs			= 4;
+			pvt->flags.zn_regs_v2		= 1;
 			break;
 		case 0x60 ... 0x6f:
 			pvt->flags.zn_regs_v2		= 1;

base-commit: be2576b8de45d175095346c514e9eb6676bb2108
-- 
2.34.1

