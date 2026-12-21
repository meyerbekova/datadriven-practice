def high_water_marks(readings):
  result = []
  if not readings: return [] 
  current_max=readings[0]
  for num in readings:
    if current_max < num:
      current_max = num
    result.append(current_max)
  return result
