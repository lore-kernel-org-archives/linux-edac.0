Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292139;
	b=i3Yso0ZKZ5Ux+c6VEJeAd0+ZTt9HboVGo+HhYp2Ezk00FZAvS5Vd+eJRGMSd2yMCM8PV
	 ibr7Y6CJKvvhG62QsiwnvDbrTKfQaR8TcuV7RYCLNiuc+h9TBROkDQoCGaJlmLZURKj7X
	 Z+RmlExY5MEqP3I2SLm3mVnYD2dxVVie9qLWvSk8+k4uXhJwlsWd/fjnMNQx6DsI1LYDO
	 j7hDn0kLhtjGxL+YQYGJxnjJlowVLBzAwvpk3MzpaKVLumm4YpAKy3isFQbEF3imurnyk
	 qEehxyHufI00e/NKJCZ8v2VyKjp6cBQnhAtPOnjkcNCfXuoc0GPbRfPluvJ7Ob8dFdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
	b=HF27XOMS0h2ybRm2vnJ82be7LKyJaUXsMz2l373H0kCTPP+xxw11fkPUOJaqUQFt6xSs
	 BCzVxfVzJCVrTPoEfbn8WyCY/4bIOIdjEY+2WTNDGRXTJPUTA1RDapiUiDtik/eQNLF2n
	 0wXXCFEzAkzcZXbGUSfjYcKCcsRNsjYm4Rebl1sNx9w1si3MPUm5xoSxlkE4sLQtUPdtT
	 ix1M4psSiBT42KhCmNH5ejUM63NI2w4AGLEVItQpGuKxl9elCMqT+FVwRA6H1DF80oW09
	 hPilnAgdpCGWXg59NzaXFEtZrx6O62tvW+qMoexSnjAzvRv8Up7ypPFjcApJLnDVm1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3B1606A32D
	for <linux-edac@vger.kernel.org>; Thu,  3 Dec 2026 10:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYmXFTCx
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso6446763fac.2
        for <linux-edac@vger.kernel.org>; Thu, 03 Dec 2026 02:02:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796292138; cv=none;
        d=google.com; s=arc-20260327;
        b=a3XPj3cpQXwOh8ZzXqHSxs8MhSTSDeNEzuhN0qsBgDYBMQUoKHeEHTD00rGqVH7iIB
         bNG6++vQnL0/5HuBBPGkzJ1Z3MzjweAY0dUiZgS4uLpPyFnjtmoBDZxTf9JBtDZGWkdf
         U3+0gcPMoU2yPlJeXCT1UNaoR+ef0OLhXvh9b49X7dvZf1wsk65fgRnm8ztdXpCQPMc9
         rMXvG+7XwLtp536ciQYXw2MoKDxScN2SpYsUxtpuNU2nYt7Kn+LhmR5kYw4HRncNas9O
         KxwWF3jEGZZ5VwW5eyHQip55U2414SRNvkzBuSoSg9ntUptH+LLHsHhOBUbuT9/zzOgT
         Q+9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        fh=5HJhW/107jTBPQoKfDG7pItXHSkanxrjQaIEhkveqJQ=;
        b=NduH1soQOw0Vm4ubPFh0kXQLgETSTRhhfm4my7dx1+8r6ju51Y+1o8TaSKLBMQmjlO
         QoJCjC2V6AyCeBZg0nTyngUYIqLx362UnJx2yorrwpzjjEFlG0FVIdUWh5Z5NZXIrw58
         rYM6AqNK5dX01nUS/LHBQ7V/HH9k3paZNvX3Tagvyfw3fqZfGshPlwgNor3sKD+sSXQZ
         gS0nXoobk3LTlyKDN9R9cCyeBjSl3FxkP5fp+XdgGaID0AXFOXAaec3fINXSFahxr8PV
         od9eN4gvlhzUXrCj9Oeix6tghT4dQPQTaipUsn9dCVoef0fU0JqTI7YXyJzRMUW9yU7m
         vaaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796292138; x=1796896938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=NYmXFTCx8pax2HXRN/nqhB6cvDIFjUouJs2hsKcbhPSm3xFv4avhM+yqZ9BB8ds+xa
         GtBFynjoawgU8rNydvyCGhby6/Nxr5wXdvHe9DZs31cVU93vo+FuIfsXxVDssgQR5po6
         x3PUCMQwSQwPcN8aPrpkFzdlabFD235c2FQWNUAMFQMmvshVAHorEih9GEMlda+chGR5
         Mu63WvGr/FVlTUVqxt+Ps1edewOvCxLB6Nk84iHoN2hnVbEZs6292+98JRy5EslDqWPV
         L8uZIMHdNKta4PjM4QayLtXnwKKah/Fu/T6D3/d6OWjgBegjOevJKBoNwO0xrv9rPM9j
         ZLkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292138; x=1796896938;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JgeN0v3BiG4tivhQ9bzmQrz3hKQ3K7Y9H1E5W7VGfyM=;
        b=jiouaB2wAqNcvKZDI/En2MI1hVMR6CLdaL3XupmlgLCRTdExv0c3ZqT40c9p7SbqJ8
         fs7WCMVVmWBKYayb/qle4ViZDBF2fgwNJLJqGuw9xvZMW336aBfP6Ztkle9M3GfOs5/V
         7lnWmHccxjBhwPf3SllCOfuDexUgW6bhs+yu1Dt5uua4ock3GKXC2ysIV7Tll280zqYY
         mJc3dzkdw7+dYrvL4R+wKZX2BwC+kfLtmQEza/KC277amj2kqVSxjUblLidjJumDEdut
         cRQSFGEfyOZAmrs8EphGcRpgUijvwq7Zz8152SYj8scT9WTwHhXrb6pOrN5vSX60ZlvY
         qxPA==
X-Forwarded-Encrypted: i=1; AL+hErGwrMRUj/1OMqvIQDBUeqmxsVF6Y2mGSedhxcrouJCCA0Jzuwf+OlBhBLl3Uv0eLy1PM5BMN8mVQ+Jh@vger.kernel.org
X-Gm-Message-State: APuU4Z9T8xr4M3+MvP1qeMyhmzX8yojIENjkObdRxssBskIQ7P8p6cLJ
	RLYrnzLIyoXJIN7wSeSUHrTUZUy8ddT5rRGmVQF2gIm3TO38IDqT7z8NECPptRQXusfbGoEAB76
	aIFoplWO9oPKNSj6srtjQnk62qRBHcfE=
X-Gm-Gg: AZFdTZcph+KNIi2UFjRTshdanE/HwQlKCExWjMT9pSnkhJjvaqWY6wSNsEdIwNQjLz9
	k1kejfoBUkj1kttmznFiPtFSCDIOV9IhDJcaFrDyr+lCAHQeuc6D25JwM9o76r8MqOhJXqlOLBz
	Q3YdGAvHmKPfQ/igtJcbB4kZ13bBxIN8xdudOl3PEz6IxOXnJbfbRc6YBrEciNTgDsiCdG+x1tJ
	JmMl9v3A7ZrxO0YFYbzSlS3L1DMR54mhMq0CFhHCZ/suCL4plV2FsILy8g8guOkuF8i8eQti2KY
	J9BcXHg/++j8H/deZepSfiV7hXQ8fZ3UL+5yQGmPye+60zcQvbnQ3glJmeeeYnoXtLpLkXZiCHV
	7/M55E1lNpXDuVrwH830OFK0lrxS4lWeAn+Mf
X-Received: by 2002:a05:6820:6fd0:b0:71a:f390:ae61 with SMTP id
 006d021491bc7-71b39605c7amr28425794eaf.86.1796292137990; Thu, 03 Dec 2026
 02:02:17 -0800 (PST)
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com> <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
In-Reply-To: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
From: Shiju Jose <shijujose2008@gmail.com>
Date: Thu, 3 Dec 2026 10:02:07 +0000
X-Gm-Features: Aa3M54rwuvp3Yux4sfjS4cn9kWSWuinTU9-N7lwYDDtX4Iv6R5gc_B2-Ak7Qwj4
Message-ID: <CAG4KcRLnr1ULtpoP+1SiEBZYfj71aMxjbGdM9+24f3ZNtufPjg@mail.gmail.com>
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
To: Borislav Petkov <bp@alien8.de>
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org, 
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	tony.luck@intel.com, lenb@kernel.org, Yazen.Ghannam@amd.com, 
	mchehab@kernel.org, ashok.raj@oss.qualcomm.com, jic23@kernel.org, 
	linuxarm@huawei.com, rientjes@google.com, jiaqiyan@google.com, 
	Jon.Grimm@amd.com, dave.hansen@linux.intel.com, naoya.horiguchi@nec.com, 
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com, 
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com, 
	gthelen@google.com, wschwartz@amperecomputing.com, wbs@os.amperecomputing.com, 
	nifan.cxl@gmail.com, tanxiaofei@huawei.com, prime.zeng@hisilicon.com, 
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com, 
	wanghuiqiang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:34=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrote=
:
>
> On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> > +static int ras2_scrub_monitor_thread(void *p)
> > +{
> > +     struct ras2_mem_ctx *ras2_ctx =3D (struct ras2_mem_ctx *)p;
> > +     bool running;
> > +     int ret;
> > +
> > +     while (!kthread_should_stop()) {
> > +             mutex_lock(ras2_ctx->pcc_lock);
> > +             if (!ras2_ctx->reenable_bg_scrub)
> > +                     goto exit;
> > +
> > +             /*
> > +              * If ras2_get_demand_scrub_running() fails here, re-enab=
ling background
> > +              * scrubbing immediately may not be possible or correct. =
In that case,
> > +              * the admin or firmware may need to re-enable background=
 scrubbing
> > +              * after demand scrubbing has finished.
> > +              */
> > +             ret =3D ras2_get_demand_scrub_running(ras2_ctx, &running)=
;
> > +             if (ret)
> > +                     goto exit;
> > +
> > +             if (!running) {
> > +                     ret =3D __ras2_hw_scrub_set_enabled_bg(ras2_ctx->=
dev, ras2_ctx, true);
> > +                     if (ret)
> > +                             dev_err(ras2_ctx->dev,
> > +                                     "Failed to enable background scru=
b ret=3D%d\n", ret);
> > +
> > +                     goto exit;
> > +             }
> > +
> > +             mutex_unlock(ras2_ctx->pcc_lock);
> > +             msleep(1000);
> > +     }
> > +
> > +     mutex_lock(ras2_ctx->pcc_lock);
> > +exit:
> > +     if (ras2_ctx->driver_active)
> > +             ras2_ctx->thread =3D NULL;
> > +     mutex_unlock(ras2_ctx->pcc_lock);
> > +
> > +     return 0;
> > +}
>
Hi Boris,
> Uuff, is that part of the functionality which is supposed to reenable
> background scrubbing once demand scrubbing is finished?
Yes.
>
> And it needs to be a kthread because you cannot know when on demand scrub=
bing
> will be over?
>
Yes.
> And that "logic" around kthread_run() is an unreadable mess for which goo=
d
> reason?
>
> What are we trying to achieve here with those gymnastics?
>
> Why is it so important to restart background scrub when demand scrub is o=
ver?
The restart background scrub was added log time ago based on the
feedback/requirement from the
Jonathan/community.
>
> If the reason is a good one, why don't you have a simple thread which che=
cks
> whether demand scrubbing is on and then doesn't do anything. If demand
> scrubbign is off, it would start background scrubbing again.
>
> What is that unnecessarily complicated synchronization even needed for he=
re?
These synchronizations were added in the kthread scrub monitor
function to fix the corner cases
reported by the AI based code review in the previous versions,
especially during/after simultaneous
cleanup in the ras2_mem_drv_remove().
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
Thanks,
Shiju
> https://people.kernel.org/tglx/notes-about-netiquette
