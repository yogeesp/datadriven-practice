df = cloud_costs \
    .select(F.col('svc_name'),F.col('amount')) \
    .orderBy(F.col('amount').desc(),F.col('svc_name')) \
    .limit(1)
