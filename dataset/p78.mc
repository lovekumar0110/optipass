int f0() {
  int v0 = ((13 + (20 - 6)) * ((0 + 5) - (20 - 5)));
  int v1 = 11;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v1 = v1 + k; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
