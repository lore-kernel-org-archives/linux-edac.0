Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764937;
	b=1jpM+0yCDoK1V5fQZGhTp/fakiQ6Ewad4DTsvCaKndU+hM1UD4FOiLwHwwuoU/w7oi4V
	 K0wS5yX4DvYxfXmkWSgdC9YSwgjndtkjKTTsBYfoBC1LuX+OuorKTC2KorWy7Mb1Ya8CF
	 6hs/NASUvTWHwkUTdDnBDTQaxd6KbZvXzed5r/3M78nOx7kP22vUqqV3jHD/Gaoemg5RW
	 PM9GkL1GV6b5yufm4q6m8HMLFpuiGYIglIOrTsT36cgvaX2o6x0SwWp4ph7y7Bh8xgpon
	 e85i3WmfUU9uxg3IfwWD6OjkuFB8RHQHa+V/dkZYDd+ncbDa2LuIuvbGSUcCUroJTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
	b=wUFB2+RQRUdpHEd4EcuKZoU6WGIYqLgIV4vKZ17kCbXNsvnKLK9lSj6BfCl5HSi9dkzf
	 D/fTrsesbm9j48hJopasInydZiZ/Pvr2wIkaW0jGNv8ww8+gUClSyTMZFFMj9vsqDH4DK
	 UEarLKTCQerYhqdrU8xXTw0DITQBbqn6lM4db2SoqYALzyIGbc6fKfq3F8ttJsHoCUa8c
	 +hPlyBiANDIEkkgxdJGrf7OLgZMVqGaBntNUUDFVKAdzOYj8qTa00vdw+dLemcKiFSjE8
	 PaiYEBsDcIxXM+SowucEFJBL3vEqhBYBMN3OeEnWns6IVWRRwXJ/Vbqe/vjbOYQ5Wlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btMMfMmw;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE1F606A31A
	for <linux-edac@vger.kernel.org>; Sun, 20 Dec 2026 11:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btMMfMmw
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce41378f809so1409048a12.1
        for <linux-edac@vger.kernel.org>; Sun, 20 Dec 2026 03:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764936; x=1798369736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
        b=btMMfMmw6Uo9M/bcOujZK1RJxNDZrpi+4/NkJO622Vw91q11IG/Cin9Mueo5Y3QWRE
         z/VSXHRGlFL9NArPDGKjsznbigIynKMLOXAYi00ZXz8rkdHNRv9rea8kD+h5D8L5I5CH
         oQo7mfidDD0JXQlOGI+2/+fp8yge+zGolcenCvnCGDBoym/2dbp/fMts4SdlxoFLdZ8/
         +dD4ewQitClUFMA9jBCHnCZ9qHz588OZZjNGJc3/sOmYVotpzPFD21qB+m0D9JO9vJSB
         QXdG0A/6cexWc/1sy3jxoECF97aBe4/T9EBzPScEVDJueB45IQZ9PdIjXTGzWDJ9ypWs
         ZJvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764936; x=1798369736;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HvEw3gB/exaq4QAoZR8gtA1mAvt45ODORJDrnMSgNk=;
        b=B4rruzDcMM1i94MxTlWC22adGMJyCz8Iat9eoL0f12FKSTEpVClb8egt717MtCCZaV
         uXv3zRT9zDH/DEvSpIg5Do6LXEUYeYoZy4ke2JbXusluI+tYiZHp9sTeUSIMZtHy0FYk
         Hedn/+gD7fTDeqxTkIXCwhtkQ5fUL0OH0W3JZl9yE2Vf5SaJqPX90NiDjAqibSrdmStH
         iRjpvMeWARUZqug3Ydgi6FpbcWAFgG4DE+F5W72bJ5mxsvYfHRkdpWpK7b2jaNBHXt+g
         e9inYFj6LTHEqO3hAkwB//ef9lQdYHzscwGxwajQCMUXG1F8+BdAJao6y4m7C3cVbTFQ
         JMHg==
X-Forwarded-Encrypted: i=1; AL+hErHVy/ZGgHLxHU6HusV+XSVgoRnehwYzARHssHfNz+6L3f/Nqz7xJQV/l1D9aKRZvbVS4cEz6gHGenE0@vger.kernel.org
X-Gm-Message-State: AB4q+uGeLrJsxrz8nFIjdjDCV1jvAAGQIFywBE2SeJL2BdKlGX0AZutl
	CjDlyLANgIwdFLOcVhn8lVBkUJkibeP6WbdDaGKkC7vDKy5n2qS5UiQG
X-Gm-Gg: AZFdTZeHB6UD/ZstYDNqZWVO6KATUSnXZU5vR3hytVj0pf/u2xQUKj+QSBdIWHn7VGw
	eGj96c9v7s87u0a5Mnm98hBVthx+xv8aW0aXwKjoWt/KmTWJ7zfcJomVkSdzGRCv1joT8riLYkm
	qTSOCQrSi2QaNZpTvB2jcsOzApOsY2zA+y+YRK4AwKr3V/0r49ZZnVZIEorVr9o36JaoJD3ycvV
	EDWMtqUCDIIEt0FAUVzwdbZy7sDyRW1HPtc9+Tt+FWhho+h3CexKAMWZSY4XIB7DiXUgx9pV9nE
	fIBzWb11gdOX6X5oCooH8zxsXq39n3GGCY2YPoEG3754/ZPFagwMJKwZgG2x/LoRjHccwwpyNvs
	/wJaBdySbP+sc55GqLrzAekaw+tSh6hm7KTBDK2sZiX1lFNhgRdEYzCxe+gZLVUdr78ycgJkhpd
	zOx3mS3C/ZBCvFNw1zH/dt9C57wNfHrQFM8ZWholqQYQEW4+ef+XiKdPS+PM13p0zgmuNf55wP3
	1IaYwHqREXl/klGrR8hRWc2lxdXWRx2dR64ZE/C2kjySm2xQukva+eBb8rxa4R+y9+CA5RV2Sek
	3Tt8erZCBjjpBgVHjAIvR5wsdYO2O2TiBIAaLiivgLZnoF2qDe0UqHIh+YHcFA==
X-Received: by 2002:a05:6a20:3ca3:b0:414:98ed:1100 with SMTP id adf61e73a8af0-42cb7293da5mr3287267637.57.1797764936160;
        Sun, 20 Dec 2026 03:08:56 -0800 (PST)
Received: from localhost ([47.82.111.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153c34sm3161786a12.20.2026.12.20.03.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:55 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: bp@alien8.de
Cc: tony.luck@intel.com,
	stevewong@hust.edu.cn,
	shyckless@gmail.com,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] EDAC/device: Fix double free on sysfs registration failure
Date: Sun, 20 Dec 2026 19:08:48 +0800
Message-ID: <20261220110848.50087-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260813061645.GAan1hTeUc5N4-7odJ@fat_crate.local>
References: <20260714121113.1488956-1-lgs201920130244@gmail.com> <20260813061645.GAan1hTeUc5N4-7odJ@fat_crate.local>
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
Content-Transfer-Encoding: 8bit

Hi Boris,

Sorry for the delayed follow-up.

On Wed, Aug 12, 2026 at 11:16:45PM -0700, Borislav Petkov wrote:
> > After the helper returns an error, edac_device_alloc_ctl_info() jumps
> > to its free label and calls __edac_device_free_ctl_info() on the same
> > object again, resulting in a double free.
> 
> This is where you lost me.
> 
> Because:
> 
> /* Free the actual struct */
> static inline void __edac_device_free_ctl_info(struct edac_device_ctl_info *ci)
> {
>         if (ci) {
> 	^^^^^^^^^^
> 
> Otherwise, we would've caught the double-free a bunch of times now.

__edac_device_free_ctl_info() takes ci by value, so kfree(ci) frees the
slab object inside edac_device_ctrl_master_release(), while the caller's
local dev_ctl pointer in edac_device_alloc_ctl_info() remains non-NULL:

1. When kobject_init_and_add() fails (for example -EEXIST on a duplicate
   name or -ENOMEM), kobject_init() has already attached
   ktype_device_ctrl, so kobject_put(&edac_dev->kobj) under
   err_kobj_reg invokes edac_device_ctrl_master_release(), which calls
   module_put(ctl_info->owner) and __edac_device_free_ctl_info(ctl_info).
2. Right after kobject_put(), err_kobj_reg dereferences the freed
   edac_dev to call module_put(edac_dev->owner) a second time.
3. edac_device_register_sysfs_main_kobj() then returns err to
   edac_device_alloc_ctl_info(), where dev_ctl is still non-NULL, so
   goto free enters if (ci) in __edac_device_free_ctl_info(dev_ctl) and
   frees instances, blocks, attribs, and dev_ctl a second time.

It only happens when kobject_init_and_add() fails, which is why normal
probe/remove paths do not trigger it. Suyuan Wang also reproduced this
under KASAN in this thread by registering two instances with the same
dev_name.

> I do like the cleanup in edac_device_register_sysfs_main_kobj() though. This
> 
>         dev_root = bus_get_dev_root(edac_subsys);
>         if (dev_root) {
>                 err = kobject_init_and_add(&edac_dev->kobj, &ktype_device_ctrl,
> 
> is an antipattern and needs to go and I like how you're doing
> 
> 	if (!dev_root)
> 
> so I'd take that cleanup gladly.

Thanks! I have sent a v2 rebased onto v7.4-rc7 that keeps the
if (!dev_root) cleanup, clarifies the commit message, and includes
Suyuan's Reviewed-by and Tested-by tags.

Thanks,
Guangshuo
