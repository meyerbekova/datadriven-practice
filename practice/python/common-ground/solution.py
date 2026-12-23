def dictionary_key_intersection(d1: dict, d2: dict):
  result = []
  for key in sorted(d1):
    if key in d2:  
      result.append([key, d1[key]])
  return result
    
