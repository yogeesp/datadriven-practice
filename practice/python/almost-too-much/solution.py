def count_under_limit(amounts, limit):
    amounts.sort()
    count = 0
    total = 0
    for amount in amounts:
        if total + amount < limit:
            total += amount
            count += 1
    return count
