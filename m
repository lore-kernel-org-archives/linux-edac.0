Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798628228;
	b=NhtWdY7cuh+PNhgtjkA/GujHbVlSHfbxZC1sNH2Tecmpf/nLvi1aFmsZH+iLB4bXgIgu
	 Nl9tD2YyL/y0D0SJ+oDq+GT+895bBP1UOmwkCQG6tV5hUS6nFgCBh8qmBo6FiAbyDBlkf
	 S3kObHRpbaGDxzHXbirUqvWorHMZ1rDt1esw4NP0BwbUdhPpQvoqFI5X7FW6HsjKv1BDu
	 lNJl263TsU4Lc914Xfjf1gax/MTPD3kc/AE83Q8rjMpU+fLivk4e6xhSKNTxmRzqeEb2o
	 cKxteWIQdRAnBBzzFlsVRJdd+EbLc4Fz9Ou4Iu55qjPU8T65mAhRCESbHd1whQebWag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
	b=bGlFsPPK1vESoJevjlH/lfBcCqZWikxg5/glyL1b+lj3HJDsJPTuJpzQ2IWcUpvfPgC/
	 a8T3wzdjoPZpmOJ2SE+sMiGp/rvBde24dTB1kwPK/CwuUF0p1eilS3kosKiruNBjojQRN
	 7eMthwl5DJF2GMQwfEcR7Kq8R0siittgQ0PDusa0lDd9MDRIzOZn9n/e5C/4ZAjbsdxUy
	 ezvmSvCTwV6Eyo47FyzREXi+yU+EnOJ3ehmDt2PQAYFBiw4vcBtn+LhDOS5qvYfygSpCa
	 sPrn6lRfgcSHx01FvN5t38R2IZNv7LSyzjNTmSw3STyj6TPL1caMqFn1ss2ie+2+Azw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnx6Xoj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38574606A31F
	for <linux-edac@vger.kernel.org>; Wed, 30 Dec 2026 10:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38574606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnx6Xoj
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4f4095a7aso59354377b3.0
        for <linux-edac@vger.kernel.org>; Wed, 30 Dec 2026 02:57:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628226; cv=none;
        d=google.com; s=arc-20260327;
        b=iaDNjlr4Qig69gf2Nea9h09s/JE1+gOMpOUQ60ikTX+8v/s743wNp0YXxsetZKfEf/
         E/tPj/9nkh3Ats9YkDSa5TmFLYjB3AVrd3AmGpvYbEx9k9NQqFNzdEZ+pfI2l8Jjze0Q
         C68kixu/fMZ1U3aLDCd5l5cNqXRcBHRn67IFoC/fKbzQIEncnLD3VEIwCMM3JKQzQx2F
         YeTQNjUfwgtjJP+NlecjG+lvpwlvZMB+2SJZaJKVxc4Ugfp4fIOaR1dB/ey7FUe/rKL+
         Tv/luxY92lxhX0nfBt2dg0XML6zlS5FFmgYHc+QNKGCdEtcDVeYYSQfsXBQc2O2UgYUy
         VE9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        fh=FQRbNFz1INzfWOVKPfz9Q3eDirfZSEwy/t3gwedlQG0=;
        b=L8sbn0LqG8LvYgN5b3zaTdskeNok59HjTV+/ghIJYVg/M4jEYCQXocoqurtcY7NZDn
         vip1qSmGWA8UPLseqqNsG8s383kRW6qco/N0MyzaTcuPjqLyHehgNuM0UBs9j04+uBLg
         zfJTQwG4+UT0JTMjyR5y7XxALOwoeI6rK9cJlkgmJ+vYTyVNIqPltXZ+GaM7rMNRiI7u
         3ZUJiHPkrkgNfbZXT2uKDCXFt1TkmJUn0DsaUH9yh0X718MSnK1/XdJs3VkH+1RwKWHF
         HyQXdCJReO0LQPtCe9m3x9DPswjCxW3x3PV9+ebRsrvkJSfcqiTffPU5yIQx57xD5deS
         aYuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628226; x=1799233026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        b=uJnx6Xoj8KZzhWxv7iZtxa0LqbN/4bzTZu6ZnPpqcVIuBfD0ZT0VwR+5ta+C1xzojK
         g3Bw0ZavB4mQ5kib05VnVUGxFL4oe5iUX8cdIAGgy29IARnpHUDjD7ZNrkFZ6pl+hs/0
         9QN7CrNzcXNe+ef7nd4JLeeCHwFLV/L0OaFGmZ6AlygJLeqXQEzhK7GlFYjEV8Vm3BmW
         TT1nnRDQYtdl7SSJCA7UfT32jqEg+crmZgAbXlx482w4tzKEse6hViDTb04+ahOvxk4d
         +kY/aKtETZOCeEUUYPLrGrlwJkYHQ8xZjlNjDQMY/8ovjAKqMA5ANi0tlNeK867G8NI+
         48bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628226; x=1799233026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ef3HZxtv3jSCxsZdzXd2bJHKUYK3yE1+mOAXYb9/oh8=;
        b=BCo2ssjAoddmi8mygo9hSAOYysPuP9UvgcUiC5UlZltH0KAj5SDGyXA966LmY/bhP7
         BbyXJn4UW+g00IlVxcHJracYXcqbPmO1xMnRNfPVkYvMCRL04gWDfSZwLrPYqplRmF89
         syVUXZIV0xeqGIqKq0LNxdw9g5t5RbedXzYMGeknAUCpoFD9vx0h0YQ1LLKNlPo+8Jj0
         wnhktX9JYXMOSlJjf++EtCx9z473hoXZSzJ8dXdHz33RiUGM5eiwrXnbEOW+tC6v+MN4
         ce+1waGJFo92k96M6SMQsyWffp8ZJ9oxAOU9cftqtHTc4SXD7uYqyVedifRntRzdCCy0
         7B4g==
X-Forwarded-Encrypted: i=1; AL+hErG6wBqzxyFFo04ZUzbiqpxRhBdRSTeG3s9NbfPHfKshlC3AdnYlJShIH9K0o2Y/tPHyCEwDZuwGRxSE@vger.kernel.org
X-Gm-Message-State: AB4q+uGt4rJsp5WNv+gW1UTBscbgvgVgxG0qH4g54zW8i2xeZi5smm+8
	k9S8bIM2lmoEDn4WHNom8dUBLUmHUqMO7IfUF1Cff1JIR3DCs3vtQ7Cd0gJWIzoVvK4z5lGIs95
	PW+MITXAQ9YbuSmW+VxqQbBbJni0vNjg=
X-Gm-Gg: AZFdTZcYrAVnIo9DSFaCumN59pIA8CPqvKaKzYgt0UZS7EZVkaP5pJKBl9InG5oWwPp
	6vXUfXBBSkBABul1o/7JN4Uon3VvMd7d9u7Mcc7aP38KhP6cSIrQa0mfNf5zOo1tuSg4mUdNFHP
	gbSQ0D9BQxLwIwv4fHaf20fZVRqzuMLZXNZ7YwzeJQxc4Hlq/U48dSmWrBqMQJdr7j9dFizkeA3
	wsnoZGWm/lGWUq78pzzIlLOfdk972dJMswPxXgn9pq9SR1Fg3rGlnJM0A1UuGFVFCFR8rHR+rDL
	so5tDLwLr4LiURw6Xpq7P4gxVuQFJVo9dhAy73AgTRmc3l1RSvLuWzl87HENkF6QbY8Ca9SEIzO
	nMT9acwNnjdVxov4/bw67C8YSmClw8lKI/MT6lC23lwQDeG9YMZyYoLzv9WM=
X-Received: by 2002:a05:690c:f13:b0:8b9:3aae:c38 with SMTP id
 00721157ae682-8b93aae142amr55038927b3.16.1798628226150; Wed, 30 Dec 2026
 02:57:06 -0800 (PST)
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-2-shubhrajyoti.datta@amd.com> <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
In-Reply-To: <20261230004507.GCazRUE8lrsYnTXgcN@fat_crate.local>
From: Shubhrajyoti Datta <shubhrajyoti.datta@gmail.com>
Date: Wed, 30 Dec 2026 16:26:55 +0530
X-Gm-Features: Aa3M54qxxBQjCBZK1FSv1IHfe4rzMyBVcp7LNqPDoQ_Wm7J7AM8PwbGEu-eCiMo
Message-ID: <CAKfKVtE6_VX7hDbK5AtYz-pySBzgFwCVv23QXW85bAxSWtc9aw@mail.gmail.com>
Subject: Re: [PATCH v7 1/6] EDAC/versalnet: Fix NULL pointer dereference in mc_remove()
To: Borislav Petkov <bp@alien8.de>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, linux-edac@vger.kernel.org, git@amd.com, 
	haydenrinn@microsoft.com, ptsm@linux.microsoft.com, srivatsa@csail.mit.edu, 
	michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
	Tony Luck <tony.luck@intel.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 6:15=E2=80=AFAM Borislav Petkov <bp@alien8.de> wrot=
e:
>
> On Tue, Dec 29, 2026 at 01:12:42PM +0530, Shubhrajyoti Datta wrote:
> > The number of enabled DDR controllers varies per platform, and the driv=
er
> > registers EDAC instances only for those that are present. Teardown assu=
mes
> > all of them were registered, so unbinding the driver on a platform with
> > fewer controllers dereferences a NULL pointer.
> > Detect the number of enabled controllers during probe and use that coun=
t
> > consistently for registration, teardown and error reporting.
> > Enabled controllers are contiguous, and probe fails with -ENODEV when t=
he
> > platform reports none.
> > Also remove a comment about finding and registering the first enabled
> > device as it does not describe the current code.
> >
> > Fixes the below crash
> >
> > Call trace:
> >   mc_remove+0x34/0xa0
> >   platform_remove+0x28/0x68
> >   device_remove+0x48/0x7c
> >   device_release_driver_internal+0x1c8/0x220
> >   device_driver_detach+0x18/0x3c
> >   unbind_store+0xb0/0xbc
> >   drv_attr_store+0x24/0x38
> >   sysfs_kf_write+0x44/0x54
> >   kernfs_fop_write_iter+0x11c/0x1e4
> >   vfs_write+0x188/0x2c4
> >   ksys_write+0x68/0x104
> >   __arm64_sys_write+0x18/0x24
> >   invoke_syscall.constprop.0+0x4c/0x114
> >   el0_svc_common.constprop.0+0x38/0xd8
> >   do_el0_svc+0x1c/0x28
> >   el0_svc+0x24/0x60
> >   el0t_64_sync_handler+0x120/0x12c
> >   el0t_64_sync+0x174/0x178
>
> No need for that splat - it is clear what happens.
>
> > Cc: stable@vger.kernel.org
> > Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR con=
troller")
> > Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> > Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> > ---
> >
> > (no changes since v6)
> >
> > Changes in v6:
> > Add reviewed by tag
> > Reordered from 3/7
> >
> > Changes in v5:
> > Exit the loop at the first occurrence of the disabled controller
> > Rename the variable dt to dtype
> >
> > Changes in v4:
> > Remove a comment as we are not registering only one controller
> > Update the commit message
> > Reorder to 2/7 from 6/7 as it is a standalone fix.
> >
> > Changes in v3:
> > Update the commit message
> > update the numctrl check
> > implement get_dtype
> >
> > Changes in v2:
> > Adding the device tree parameter was suggested in the review in v1
> > https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.co=
m/
> >
> >  drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
> >  1 file changed, 47 insertions(+), 23 deletions(-)
> >
> > diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_eda=
c.c
> > index f9bcb3f978ec..9b1e1b38c032 100644
> > --- a/drivers/edac/versalnet_edac.c
> > +++ b/drivers/edac/versalnet_edac.c
> > @@ -138,6 +138,7 @@ struct ecc_status {
> >   * struct mc_priv - DDR memory controller private instance data.
> >   * @message:         Buffer for framing the event specific info.
> >   * @stat:            ECC status information.
> > + * @num_ctrl:                Number of DDR memory controllers.
> >   * @error_id:                The error id.
> >   * @error_level:     The error level.
> >   * @dwidth:          Width of data bus excluding ECC bits.
> > @@ -151,6 +152,7 @@ struct ecc_status {
> >  struct mc_priv {
> >       char message[256];
> >       struct ecc_status stat;
> > +     u32 num_ctrl;
>
> You're adding that here but...
>
> >       u32 error_id;
> >       u32 error_level;
> >       u32 dwidth;
>
> ... there's:
>
>         struct mem_ctl_info *mci[NUM_CONTROLLERS];
>
> NUM_CONTROLLERS needs to go. You can't just iterate up to priv->num_ctrl
> sometimes and sometimes up to NUM_CONTROLLERS.
>
> Especially the loop in setup_mcdi() which looks forgotten and probably is
> another bug.
later in the series
https://lore.kernel.org/all/20261229074327.1526185-4-shubhrajyoti.datta@amd=
.com/

that loop is removed from setup_mcdi and moved to probe
>
> If anything, this macro should be called MAX_NUM_MCS and should be used
> exactly once in the probe function.
>
> > @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, str=
uct ecc_status *stat,
> >       phys_addr_t pfn;
> >       int err;
> >
> > -     if (WARN_ON_ONCE(ctl_num >=3D NUM_CONTROLLERS))
> > +     if (WARN_ON_ONCE(ctl_num >=3D priv->num_ctrl))
> >               return;
> >
> >       mci =3D priv->mci[ctl_num];
> > @@ -646,7 +648,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, voi=
d *data,
> >               p =3D &mc_priv->stat;
> >               memset(p, 0, sizeof(struct ecc_status));
> >               p->error_type =3D MC5_ERR_TYPE_CE;
> > -             for (i =3D 0 ; i < NUM_CONTROLLERS; i++) {
> > +             for (i =3D 0 ; i < mc_priv->num_ctrl; i++) {
> >                       if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONT=
ROLLER], mc_priv)) {
> >                               adec_data =3D mc_priv->adec + ADEC_NUM * =
i;
> >                               handle_error(mc_priv, &mc_priv->stat, i, =
adec_data);
> > @@ -657,7 +659,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, voi=
d *data,
> >               p =3D &mc_priv->stat;
> >               memset(p, 0, sizeof(struct ecc_status));
> >               p->error_type =3D MC5_ERR_TYPE_UE;
> > -             for (i =3D 0 ; i < NUM_CONTROLLERS; i++) {
> > +             for (i =3D 0 ; i < mc_priv->num_ctrl; i++) {
> >                       if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONT=
ROLLER], mc_priv)) {
> >                               adec_data =3D mc_priv->adec + ADEC_NUM * =
i;
> >                               handle_error(mc_priv, &mc_priv->stat, i, =
adec_data);
> > @@ -775,38 +777,46 @@ static void remove_one_mc(struct mc_priv *priv, i=
nt i)
> >       device_unregister(dev);
> >  }
> >
> > -static int init_one_mc(struct mc_priv *priv, struct platform_device *p=
dev, int i)
> > +static enum dev_type get_dtype(struct mc_priv *priv, int i)
> >  {
> > -     u32 num_chans, rank, dwidth, config;
> > -     struct edac_mc_layer layers[2];
> > -     struct mem_ctl_info *mci;
> > -     struct device *dev;
> > -     enum dev_type dt;
> > -     int rc;
> > +     enum dev_type dtype;
> > +     u32 dwidth, config;
> >
> >       config =3D priv->adec[CONF + i * ADEC_NUM];
> > -     num_chans =3D FIELD_GET(MC5_NUM_CHANS_MASK, config);
> > -     rank =3D 1 << FIELD_GET(MC5_RANK_MASK, config);
> >       dwidth =3D FIELD_GET(MC5_BUS_WIDTH_MASK, config);
> >
> >       switch (dwidth) {
> >       case XDDR5_BUS_WIDTH_16:
> > -             dt =3D DEV_X16;
> > +             dtype =3D DEV_X16;
> >               break;
> >       case XDDR5_BUS_WIDTH_32:
> > -             dt =3D DEV_X32;
> > +             dtype =3D DEV_X32;
> >               break;
> >       case XDDR5_BUS_WIDTH_64:
> > -             dt =3D DEV_X64;
> > +             dtype =3D DEV_X64;
> >               break;
> >       default:
> > -             dt =3D DEV_UNKNOWN;
> > +             dtype =3D DEV_UNKNOWN;
> >       }
> >
> > -     if (dt =3D=3D DEV_UNKNOWN)
> > -             return 0;
> > +     return dtype;
> > +}
>
> The changes to get_dtype() need to be in a separate, pre-patch.

Will make it a seperate patch.

>
> Also, you can save the dtype into mc_priv so that you don't have to call =
that
> function every time but call it only once, on probe.
>
> Thx.
>
> --
> Regards/Gruss,
>     Boris.
>
> https://people.kernel.org/tglx/notes-about-netiquette
