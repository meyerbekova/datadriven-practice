def chunk_list(records, n):
  result = [] 
  for i in range(0, len(records), n):
    batch = records[i:i+n]
    result.append(batch)
  return result
