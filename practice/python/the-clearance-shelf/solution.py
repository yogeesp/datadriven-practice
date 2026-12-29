def checkout_total(prices):
    dic = {}
    total = sum(prices)
    full_price = []
    for i,price in enumerate(prices):
        cheap = 0 
        for cand in prices[i+1:]:
            if cand <= price:
                cheap = cand
                total -=cheap
                break
        if cheap == 0:
            full_price.append(i)
            
    dic["total"] = total
    dic["full_price"] = full_price    
    return dic
