int f0(int p0) {
  int v0 = ((p0 + p0) + 16);
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  return 15;
}
int main() {
  int acc = 0;
  acc = acc + f0(5);
  print(acc);
  return 0;
}
