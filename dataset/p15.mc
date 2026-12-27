int f0() {
  int v0 = (7 + 4);
  int v1 = ((v0 - v0) - (16 - v0));
  int v2 = (((v1 * 12) + (0 + v0)) * ((9 * v0) + v1));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  if (((v0 * 10) - ((8 - v2) - v1)) > 1) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
