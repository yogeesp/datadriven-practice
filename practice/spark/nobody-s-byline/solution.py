df = content_items \
    .groupBy(F.col("creator_id")) \
    .agg(count(F.col("creator_id")).alias('count')) \
    .filter(col('count')>=4)
