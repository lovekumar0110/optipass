int f0() {
  int v0 = (17 + 1);
  int v1 = (v0 + v0);
  if (1 > 9) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (v0 - ((v0 + v0) - 18));
}
int f1() {
  int v0 = 17;
  int v1 = (v0 - 7);
  int v2 = v1;
  int c = f0();
  return v2;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
