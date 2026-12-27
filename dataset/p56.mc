int f0() {
  int v0 = (17 - (19 + 8));
  int v1 = (6 + ((v0 + v0) + v0));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  if ((((v0 + v1) * (v0 * v0)) * ((v1 - 6) * (v0 * 5))) > 5) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return ((v1 - v1) * v0);
}
int f1(int p0, int p1) {
  int v0 = ((16 - (p0 + 13)) + ((p0 * 0) + 8));
  int v1 = p1;
  int v2 = (((18 * 12) * (p0 - p1)) * ((v1 * p1) - 20));
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  if ((((4 * v2) - (1 * v1)) + v0) > 1) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 19;
}
int f2(int p0) {
  int v0 = p0;
  int v1 = (((p0 + p0) + p0) * ((p0 - p0) - 19));
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  if (((v1 - (13 + v1)) * ((v0 + p0) * p0)) > 10) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f1(v1, (p0 * 10));
  return (((v0 - v0) - (20 - 12)) * ((17 + 5) + v0));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(1, 3);
  acc = acc + f2(4);
  print(acc);
  return 0;
}
