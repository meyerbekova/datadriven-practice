def extract_diagonal(cells: list, size: int) -> list:
  result = []
  for i in range(0, size):
    result.append(cells[i * (size + 1)])
  return result
