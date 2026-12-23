def count_key_occurrences(records, key):
    final = {}
    for record in records:
        
        if key in record.keys():
            if record[key] in final:
                final[record[key]] +=1
            else:
                final[record[key]] = 1

    return final
