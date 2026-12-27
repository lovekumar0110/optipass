int f0(int p0) {
  int v0 = ((17 + (15 + p0)) * p0);
  int v1 = (((p0 - 11) + (14 * v0)) * (p0 - (12 + v0)));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  if ((((p0 * 13) - (v0 * 5)) + ((9 - 18) * (v1 * v0))) > 5) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (11 + p0);
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  print(acc);
  return 0;
}
