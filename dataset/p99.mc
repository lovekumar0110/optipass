int f0(int p0) {
  int v0 = (p0 - ((2 * p0) * (p0 - 6)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  if ((2 - p0) > 6) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 17;
}
int f1() {
  int v0 = (14 + 6);
  int v1 = (((v0 * 1) + v0) + ((v0 - v0) + (20 + v0)));
  if (((19 * 3) + v0) > 6) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0((v0 - 5));
  return ((10 + v1) - (v0 - (v1 + c)));
}
int main() {
  int acc = 0;
  acc = acc + f0(3);
  acc = acc + f1();
  print(acc);
  return 0;
}
