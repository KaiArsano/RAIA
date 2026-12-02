# Run with `sage -python`. Explicit QQ construction keeps arithmetic exact without .sage preparsing.
# This verifies one finite instance, not a universal contraction theorem.

from sage.all import QQ, matrix, vector

P = vector(QQ, [QQ(4)/5, QQ(1)/5])
Qv = vector(QQ, [QQ(3)/10, QQ(7)/10])
K = matrix(QQ, [[QQ(9)/10, QQ(1)/10], [QQ(1)/5, QQ(4)/5]])

assert all(sum(K.row(i)) == 1 for i in range(K.nrows()))
assert all(value >= 0 for value in K.list())

P_after = P * K
Q_after = Qv * K

def tv(left, right):
    return sum(abs(left[i] - right[i]) for i in range(len(left))) / 2

input_tv = tv(P, Qv)
output_tv = tv(P_after, Q_after)

assert P_after == vector(QQ, [QQ(19)/25, QQ(6)/25])
assert Q_after == vector(QQ, [QQ(41)/100, QQ(59)/100])
assert input_tv == QQ(1)/2
assert output_tv == QQ(7)/20
assert output_tv <= input_tv

print("SageMath exact-rational check: PASS")
print("P K =", P_after)
print("Q K =", Q_after)
print("input total variation =", input_tv)
print("output total variation =", output_tv)
print("scope: this finite example only; no general contraction theorem proved")
