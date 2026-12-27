int f0() {
  int v0 = (9 * 19);
  int v1 = 12;
  int v2 = ((v1 * 16) + 10);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (2 > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 20;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
