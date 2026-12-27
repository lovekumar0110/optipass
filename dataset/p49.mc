int f0(int p0) {
  int v0 = (p0 * 4);
  int v1 = (p0 * p0);
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v1 = v1 + k; }
  if ((v1 - ((v0 * v1) + (18 - v1))) > 5) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return 10;
}
int main() {
  int acc = 0;
  acc = acc + f0(4);
  print(acc);
  return 0;
}
