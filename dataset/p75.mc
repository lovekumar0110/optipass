int f0(int p0, int p1) {
  int v0 = (((15 * 11) + (p0 - p1)) * (p1 * p0));
  int v1 = 5;
  if (((p1 + v0) - (9 - (p1 - 0))) > 0) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (((p1 * p0) - (v0 - 15)) * (v1 - v0));
}
int f1() {
  int v0 = ((11 - (11 * 4)) * 16);
  int v1 = ((v0 + 7) + ((6 + v0) + v0));
  int v2 = v0;
  if ((7 + ((v2 * 8) - (v2 * v1))) > 0) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v0 + 10);
}
int main() {
  int acc = 0;
  acc = acc + f0(2, 9);
  acc = acc + f1();
  print(acc);
  return 0;
}
