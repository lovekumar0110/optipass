int f0(int p0, int p1) {
  int v0 = p1;
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  return p1;
}
int main() {
  int acc = 0;
  acc = acc + f0(6, 9);
  print(acc);
  return 0;
}
