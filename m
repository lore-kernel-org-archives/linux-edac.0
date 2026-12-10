Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894998;
	b=ChbwQmq6g3fAtuBvdkmXGmuk/6vLASq8G533YlzZCY+p0qjQtdcgz7ciySHH9rH5ciQo
	 +sDUT3iMetWlslXbTBRWQjhgXcF7gTV2TX4iK6dpl/WjWG0K9JaSIO7Yxb2HfKlDmnk5i
	 OwQdbaZzllhN1plY7hmWv+5KOO7J37gwuAamEedWPpRtGtPrNhpXcNDTJw08dZx/Tk0dF
	 PfAe/22QBOrUr2lJnJ+yH85r14PEeT1HDZMzohBVw1vBz3k01ZfDZ/4pAuQw+Kyt/CgIt
	 SHK/JC5AH1M11+Ak7eGbSudpOaNPiRprxNMS5zO/tkoBQFBuu+iKvjVhfSWz2t05Uxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894998;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=NdiLNa1nfpU/tgqOGVErHj6FCpFhT7yovnrJCzfFYFn96muHXIe7xRSA7KWEXgw7aN/T
	 uu3SmLnLg0GxByXJwRWQDxVea2hmQCaQtefadKnUOwHBj68xrohhD7fXoe1FBf49FuN3/
	 0TlXtamFK8yaO4C/eexDxtaN5Tx/6h5tpF2dRO/fyft3pvj9ghWeAf3sbM836D7L7OVvv
	 dOB8rtyrMY95JUnPPD2q+4UAEnmx6/ZprQneP0njbK0eWINxRaF6kMI75uZ2GrAvWARXM
	 YgBXMtP/7AKkD53T4KhehgE07GWZr36dyvuBw479SXYVSbLQeTDNrdansR3GAXkYQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GukqEEDK;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D7PsJXVo;
	arc=none smtp.remote-ip=23.251.234.5
Received: from e234-5.smtp-out.ap-northeast-1.amazonses.com (e234-5.smtp-out.ap-northeast-1.amazonses.com [23.251.234.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240CA606A31A
	for <linux-edac@vger.kernel.org>; Thu, 10 Dec 2026 09:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GukqEEDK;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=D7PsJXVo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894997;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=GukqEEDKJtNRLovsvJi76Q6qtYn0qJ4fZEjin7CsACC7x/pj93M5XL3N4KB811Iu
	XvTdRnRqc1b/6/+PkDBvF5zxQO89sGIk6AJjuhTUyPzmJNa4G3vi8hODq/n8+X2jMOQ
	h5XvwGM0Dk0wC4zE5tONKfCzNpOVkKAX/iJDFo5JOed8C/CfGdA6F0MYXRwn3mMlogV
	HE0M7QgRQOTx24iNcJRLEWjk4Dz+VHRzQUUwQKpeLW8fDnTd17EZgKlOqCBLsgUrPgB
	+C79Uak0y1gIcMrK70YXRExqUybwVpWxmuxVZ9d39+7EgAwehd1tCLdnYJTEnQ8butn
	NxeKoFOYhQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894997;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=D7PsJXVooSorShfQA2yTmfGFTY65pRXHw7lNE9cYQ98N4z+jAaROIP2JOQWbIqYi
	JbkNA8bkiOWRgJeQpHvRQXC7TUvrxaMI5uwmBmytTy3e9Gh7a+vy06t6QwHyv1+8iUL
	RLrol+ABwTtgyAe2YJwIv1M2F2s4+/LdlQQwP04A=
From: Customer Care <care@chinamailservice.com>
To: linux-edac@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8C?=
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
Message-ID: <010601a25f49b9d6-df9604b7-1aed-4e91-8307-859fbf1a79d0-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:29:56 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.5

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8D
