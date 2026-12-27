int f0() {
  int v0 = (((5 * 7) + 1) + 2);
  int v1 = (18 - ((v0 * v0) + (14 - v0)));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
