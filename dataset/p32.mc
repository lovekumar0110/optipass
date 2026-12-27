int f0() {
  int v0 = 7;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  if (v0 > 8) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((17 + v0) * (v0 + v0)) + v0);
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
