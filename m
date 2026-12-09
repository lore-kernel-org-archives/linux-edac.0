Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811108;
	b=Ru5ZrSX0rEOOgMDzpl63d5MODV/9W99CeOkHVM5yCUiZx0BT8o3UKeAwKfGGBhLjiS8M
	 Ls0+P18yZK+VkBfr530VfzrhLKDpMsAA0Sz3eR1gmQfTys+8h41Pc1dY0NSOyHYnFOjaK
	 uQ/98qdROfyrJICuhHdOwJnWOKp+iwmKbqaSXR/bGIywPG1AUOJziAQdcaFVc4D9eb9BO
	 OJRToBf0jS/vh7UyIzQlF2KUYOqoZ6RYCuS/DSvdTV++qj/Nvnv09fkuCeN9qVXnSqT5I
	 Fu/cga+gD+TY8sD2PzrtvgRTRQC/D448KNik3ph7Cmao8O0d0mbkx6rE9IAUF7dNBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811108;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=RiWLOF8g0EvG1mS/8Y3Av7to4M9S3r07QUsaxTn8EUuOxHW29MSUSYZasqXX+i1Mu4Fh
	 4SrhGHO9eUciPTntTaSPQx4PEQFKP08gUvYzN+KehDV/e47HUY5dTPibto9YJLhF8XDCN
	 LU1jJTh0gxqnttMR0hFf6/VUvSukWAg7PY87zUsfPUyFih8IlnRzMcLqEyYNBJT6SDWs9
	 wU/bfhQKcZQDdsmosHAXJ2e85tf96yeTr67JCs1RNz9wjQjoJS6s7CNEUyTt0grYcp61F
	 jb+9DRK1gYqA8NY0h+7w9OtEh8m6u33u+n5bHCXvfNWMul8EBIhu1auuE8pihe36Akg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oj4nxMlm;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261CC606A32D
	for <linux-edac@vger.kernel.org>; Wed,  9 Dec 2026 10:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=oj4nxMlm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811107;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=oj4nxMlmnafGVGTjF8NnR4ZFuD253fnVDFQgpytynnr5IBAGgSoBoEQLZZVbfoXT
	sALQsGqp2wvFF534f/hoDEX7erxtplTIOaixMB0kT1MuqRyRk7qeHpAqv2lHkP9GHxb
	/bIg+9NSVkUQ5dyAg2C5V+enfGucv8dQeQjpM3Kw=
From: Customer Billing <support@mslogicmx.net>
To: linux-edac@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a49aabc-8427cbe8-da91-4579-88c0-33247341039c-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:11:47 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
