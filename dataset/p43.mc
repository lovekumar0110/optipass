int f0(int p0) {
  int v0 = ((3 - (16 - p0)) - 3);
  int v1 = v0;
  int v2 = v1;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  if (p0 > 2) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 16;
}
int main() {
  int acc = 0;
  acc = acc + f0(9);
  print(acc);
  return 0;
}
