df = products.select(col('product_id'),col('product_name')) \
    .orderBy(col('product_id'))
