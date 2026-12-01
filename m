Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145739;
	b=NFmTlyroaWQ+0Nh2/ya/x29Yd1zgm/NpWX/qAK5ZaUp0T70B0XnWyqMF0ay0uFI0D2gW
	 IiNsPj0IaW1kvTV4kXyvG3RyWPPmTLRkcH2B/JrxiwXIC4x1d2DgJBNA1A87nSLXqFmXl
	 z5YtNGsG20XW+vDG1zSl+mbka4C0BtDF4Y2ETJ9QWude1Es8i6AefooSZ6SNDIEgq/31K
	 Z7JqLlQIbh/hsda6izPgzj3wVL5ilvZzG2xDKEE6zE/AzRO7e1Xyi5zMc1FJcArwheZgg
	 30c8pSP2FVjFfs238o324iEmF7YH5HCp8CxC+QupphRg+ASFXwUvxjfEHwHN/mvudFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145739;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=MGbT6P1fRmmieK1AD/+FBnhBSQb73cRDPyCVSizW37o=;
	b=khXEstSo81jMUSYD1cX75bN/fkl3hgDvDlDVXZZtcpnuNPQVPdWtvItsNy8IkoRTIIHE
	 383xJEGj2tpcLcaLdQAYLRc9eeQfVm1GxkCgWYYfgcOODaltbrSIpwjyW8Kis7aGEVuJk
	 FrElxgqTfGXiZgVnbUyEqx44QWSK6eXNNnT4CzXCyrnEE9c9gGpa++RLLV4J48n25osw1
	 1Zyv9CG9asntT7eCeVd5qGdqkKMFjDC7lq0xPqLHlurYwMeq4INVgPvRppeA8k7UIVDMx
	 8S0CMFT4uhHJYlG6676oOtqoH5hmhPGTdmcS8+XjMdUHII+yH0miA1Z6yJEvaH2+cDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdZIVoJF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC2E606A31A
	for <linux-edac@vger.kernel.org>; Tue,  1 Dec 2026 17:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdZIVoJF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796145739; x=1827681739;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=MGbT6P1fRmmieK1AD/+FBnhBSQb73cRDPyCVSizW37o=;
  b=LdZIVoJFI80kBcnuitTyJGTBf+9YilqlLCIWbFVNNsvZySzaZj5E44rK
   HBmdSfspz8OqBo8e55SMT90wBfZzf11rfHwihrvI8Cl/y3KWk4q7uLIVO
   eH61FC5OyvI/+QwQKy3WyMjV/CuvCIBqUepSAhvNpqIQct2jwAtD1mL54
   x/t/i72hLYNPyVPLtCaBudgYER0gaKj5I8RyfUswhchEgO1DGCbcCOZm9
   tiDDlDLF2OdFbn7lxaGol/D8Z3+mSxC0Vio5fxGDw0P39eq6b94Jb+/zS
   bXODP1B3IfeMF4DW93U1xGTSV6z8esAKjSR1i/w5va/kxg0D8peUO/DQr
   A==;
X-CSE-ConnectionGUID: HCdK3Tx7R9CkCRF103kDfg==
X-CSE-MsgGUID: Hb2KpurRS7uMU8UT50H5sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4951783"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4951783"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:22:18 -0800
X-CSE-ConnectionGUID: o5OfVG1fSua2TqGcTmnZgQ==
X-CSE-MsgGUID: cYeJwASDRd22I0OHIQJZoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13073453"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:22:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:22:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 09:22:18 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 09:22:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N8SqRPknYz8a/r5Rth/7h6mMss8slwkFTd1L/Q/URp9bDsmjkd8BgXL1d+dsDwNy2L46k0FH/1Vt7IIjF1wzEqrb+PyCaj9fAAf1VmR6D/A5rGyUIR8iTpDi+Pa5GHeiCoYRrKMyy9zv7P5ZCQ3WniYiZOfqRLtcyfXPp+0uM/nmDxY2Mv2EMmVbdgWtDTroRZ+7lZJnkt0KY935D3zfNXyDZNlA2PBjVAWreMgQVB7gfyHzgHXbkNziRRRLDet3HHFwDaIACiL+yNOYwIxfXRIckVqSKmxtEn8Tx9rW5exTscwI7g09zR9eTFFFEI7LmOj7ixhjOI0s97Kk+v+Zew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MGbT6P1fRmmieK1AD/+FBnhBSQb73cRDPyCVSizW37o=;
 b=A+jeuuilABo7ikg0IYzCUd9d7xiIUp7pImeeXRAjcYkLz3j888A6kXVSwMwHu7vRIHVjwnSqesuHpcfrXSo0lpc5PoRKiY2aFincjtSXpYvGimBmpbz1FkWQwKB+tsbXtK2cwTD4Xridh/Xz5THREUiOAtbsFoQ75KQOKJAsGUbzxq8jayjK0Cf0lJECrlqYAluqubwBucjyqiJwQ6phgi3Gthi+G4rmkNZQwWwR31P0DUZysI8WBdRb0SsSN1Dzl99KrfnCpviJ80VCsEGK51CnYI8EaWO7TCkdBsQJiBBc9W6gf/JMcP63l04xyJjvAX3VMBe4qgHAUm2Rby4Nlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by SA3PR11MB7462.namprd11.prod.outlook.com
 (2603:10b6:806:31d::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 17:22:10 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:22:10 +0000
Date: Tue, 1 Dec 2026 09:22:07 -0800
From: "Luck, Tony" <tony.luck@intel.com>
To: Haoxiang Li <haoxiang_li2024@163.com>
CC: <qzhuo@nvidia.com>, <bp@alien8.de>, <linux-edac@vger.kernel.org>
Subject: Re: [PATCH v2] EDAC/igen6: Fix error handler teardown on probe
 failure
Message-ID: <aw8CPyAO8ah2UkVZ@agluck-desk3>
References: <20261119094334.3011176-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119094334.3011176-1-haoxiang_li2024@163.com>
X-ClientProxiedBy: SJ0PR13CA0116.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::31) To CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10)
X-Mailing-List: linux-edac@vger.kernel.org
List-Id: <linux-edac.vger.kernel.org>
List-Post: <mailto:linux-edac@vger.kernel.org>
List-Help: <mailto:linux-edac+help@vger.kernel.org>
List-Subscribe: <mailto:linux-edac+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-edac+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-edac+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR11MB403433:EE_|SA3PR11MB7462:EE_
X-MS-Office365-Filtering-Correlation-Id: 804f2962-a7e5-4eda-5e85-08df4fcfa1a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261022105027099003|56012099006|10067099003|11063799006|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: DZFJQDg85CMCo14rz/W+7+D2HNgKfzrKykN/lmVIqcFHQXa4mI4b0h9C40o3egNGkiBDoppdtuPvmXrQbCnNmuS1p/BWhTfGsfs7O+kzbITvcMtZEKqvUa1nxgNl3zqtvjssUhbRBStS0u8KLGgGzGelz0SyOgwXs74DS7vU3JheglHypmRHtwkq5+T/fncuOXoLWucHbdMHoC1lWbNxxuU3znJfZZdrdcUnoWWRiD6lldz3OGMJdr5kbLV5+sGrkZbDaJ2IRfKPiHrQDatrgB9OF7Kf8wGKGnD6g2N+X7u4OZ6sN658eFYona627lV1k9uWoAG2EnxYNm+pW5ePwTz7Fl9tnp2q4NyI76FM1+gx/EBfKoiSQArKbIE7o/oC/G4KdyB6VrTw76MHPM3yfpWd/OyCAMmgh92MWbA7jGBN4sRl8e05Rvf0LEZbE4LjsOlmB4D6kMGMLoO5Z7F8dIdKFuu17Lcn9GfjGWhJHiwjnt0vNBsQaYAjPlkVyBltE+Zy0GoHekBbdgSIwf1lVlvJcgBqAmCsi1ZRz5yooBA14v9/MXpgLKSpQ+OAowKWs+N3egPPLh8HdRoA54akVWF6bF+17HvY4tvhMO1XUjcGHfh65wR/5gT8RXrl40L2i85TwQDi4G56jynTISheTpz58hxH4HdG2oEOhAxfoTQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022105027099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fjxDzNydSeLXVLa/xzwP0ScGFSZ5cD6XjuTwF0xKE8ap76lgl8sh6Lc5N0B4?=
 =?us-ascii?Q?LTIDaNXiSBrK2HvPBzoS/AI0I1jXA13Sft7DpgojzvVvfHgVRqKDvBBjXv6R?=
 =?us-ascii?Q?XJuBuOdzK8feZCwguj80mhXeujjV2qCXVe1NneMyYGU/D5sxw/6iCSwWzpph?=
 =?us-ascii?Q?2ur0+YN97RY6OJPFIC7KyUAPCgJoOVrdxQ83TSv4kCGe5S75F1ubcnMp7fsX?=
 =?us-ascii?Q?yF4FPiv9BLfb9GOdgYkb2HKI7FZcMCFOhOo3KWHAI8s1KfD7xW/h5rY7KesA?=
 =?us-ascii?Q?sA3xHGUEodINgHIFAh+RjUVu6JqlWB+aOLm17Mq+OS6tBSGQoRui43hTXsD+?=
 =?us-ascii?Q?CY972i4CTwF50+gnFflmQQYZ7KSNLz1DlbxActZAz5IA+YdzxOJVywKh+RXv?=
 =?us-ascii?Q?nVU/fC8XB8kDn8zQr966D0VdcyDdQZsQmmOjXJWI5c/n/YWlMtNyBNdw7RSY?=
 =?us-ascii?Q?8ewkU26dD+UC0NHJkNg5w2502Mn0A267pHoRGQ32gdJ2+QPhJ0DqaQdTDzak?=
 =?us-ascii?Q?R4l8nfE0ClXLRBxmvEXmxly061STTnWOVCHmeN1kpD5W91kRb6Nwb8sxHbfP?=
 =?us-ascii?Q?TkgS8p1MRNPszSIA5abUdcCCNvWRwgojbJbj6Fzb33LjFu1iuyAcEn5duqRr?=
 =?us-ascii?Q?nZ3y3kVgf5TLnBRxeBgizL+mtjLcUKUCsaCVX3XmOGglhIDUnwioUAtb/Ilx?=
 =?us-ascii?Q?yRUfkOKGFvmyy0aelmFE002KHSDFqbb0iUfJ5mK4GR3p0y65gxjATCeZsfKr?=
 =?us-ascii?Q?nRG65JLkk1hPmKan8b99MuJFFShLMJ4DABpNg44iZLa+lbUXeBf9ZhDgMGQV?=
 =?us-ascii?Q?UeQe1XH5KgMfdGn11/J9CDpiYF6ZTr4hwoHKlts/UjyoaEfrlVR+Q7wjcWzT?=
 =?us-ascii?Q?kUHbfkeZ+/9W4vYa0F2apXfQthyPHnQdWKbSKEf5Xb504P4CO6+nkarjA90R?=
 =?us-ascii?Q?9Zqo5ckmrK6unPIyX4jTU9TWbXqocm7Mb3YwiaCQPyGKgEqo7g5hB5mINqsS?=
 =?us-ascii?Q?8Id1hi/ox+bGvXdgKCqsFPQv0ZAHIT6ZG4S5qMuE1dWWOKPCx4z9bgCvOvrD?=
 =?us-ascii?Q?p7WuBj783ARcX2+3N8GXLNUfp/S/v1/2njY/lA2jdK2Mjl9RpycN404hHLBT?=
 =?us-ascii?Q?/gvmltraqSVgJknUCOdJcXxElYchJzH8u86PxBfgvDMuLPBGHSN2SnwgPMEw?=
 =?us-ascii?Q?qbJfv7zTwwlOCtvJCuWzUmejYmZbA1QwxfwJiKQsgq0yDfPyB1oa8Rvo2aED?=
 =?us-ascii?Q?VcXF2HYPHLo38zf9aen9+rIxbLoOY2zjJTNwVp+b+P3z6q23oaJuzf114Xyj?=
 =?us-ascii?Q?AZ5lVmOjqjGLSu3z24ELtL4Wxjh2O/BLQI3BOnN1QeGiv6EAx9kboVjVcTvT?=
 =?us-ascii?Q?vOu9oCv4o6E/K/CTEcEYiZT5ahS5EbiIQuX3f9FGr8hwRJ22sxcBdacFr5hM?=
 =?us-ascii?Q?RpGXJ+nLaeVIucfK3ASVBNLKzDnM7yadt+YPvL2q7xn6iPFW2lTJYnwjTvEl?=
 =?us-ascii?Q?gpzXTzhKS7JbBFmowRYKrfTVvFkjrl/M4fj89Wed+olZaUSeb/S5XdkmfLMq?=
 =?us-ascii?Q?O3HVDTgRPbBQWBm6IM5qz/xF+5h9dQb5/zzhN/qpaKJat03meb83M9ov71dN?=
 =?us-ascii?Q?Evhh+hrbEeKnEE5vLMKdsZINgkiYnCGdryaZrs7hn3FZ/E79IO8Jziv9GXF7?=
 =?us-ascii?Q?4d3BBkXQt7IA6jp1DUbPdIgyJZOfsVNrmgdzvvcn1Z2hOMTrrvWoqBWgzSyL?=
 =?us-ascii?Q?4k2J65Qefg=3D=3D?=
X-Exchange-RoutingPolicyChecked: l9qwbKY+Ce5TEGOUI7+eRJ2wjJrqd9LVUDh7hHVA0hoLOGLc6nrf6refM8MffZ5Tn5BAtzLxsy5yPY+QaOV0K6PjJxIEArLpDO0GMyKM7nVNbdxfw9aUBTHItQ/5b04DT87/t9lJZF0OaJjoknwzAdoPDzhTL8lu6XRra48DDjN6xe0hpqkwUmHx4LZZLAClMfGKzJw7r/ZdjMUip4qn6IeLkh7nw2OA6EYBycB7wkEqVUn9ZCP9UheVThEfLeO1sK06ChVZN8amYCFuAGLDhbLGifbyS6/JH8Bn0ZJrS0qB4zUFSBkaeRZMRElxO1/ZkEN8OmPOPOcT62l3RCZSkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 804f2962-a7e5-4eda-5e85-08df4fcfa1a2
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:22:09.9429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vMCdlceB4Dg1fi1wftmRFOzy8YovDy3xUKIlhLF8N2yAuQHoxB8Ra1KRAagS7mLSHs24SXcmPsGj3V6AnW3Prw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7462
X-OriginatorOrg: intel.com

On Thu, Nov 19, 2026 at 05:43:34PM +0800, Haoxiang Li wrote:
> register_err_handler() registers either an NMI handler or an MCE notifier
> depending on res_cfg->machine_check. If enabling error reporting fails,
> igen6_probe() always unregisters the NMI handler, leaving the MCE notifier
> registered while the driver resources are released.
> 
> The handler may also have queued ecclog_irq_work or ecclog_work before
> error reporting setup fails. Unregistering the handler does not drain
> these tasks, which can still access driver resources and allocated
> error-log nodes.
> 
> Use unregister_err_handler() to match the registration method, then
> synchronize ecclog_irq_work and flush ecclog_work before destroying the
> memory pool, as already done in igen6_remove().
> 
> Fixes: 0b7338b27e82 ("EDAC/igen6: Add Intel Tiger Lake SoC support")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Applied. Thanks.

-Tony
