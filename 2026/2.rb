d = open('2.txt').read.split("\n").first

ts = ['r', 'o', 'y', 'g', 'b', 'v']
s = 'r'

res = 0
d.split('').each do |c|
  res += ts.index(c) - ts.index(s) + (ts.index(c) > ts.index(s) ? 0 : 6)
  s = c
end
p "Part1: #{res}"

r = d.count('r')
o = d.count('o')
y = d.count('y')
g = d.count('g')
b = d.count('b')
v = d.count('v')

p "Part2: #{6 * r + 5 + 6 * (v - 1) + 5 + 6 * (b - 1) + 5 + 6 * (g - 1) + 5 + 6 * (y - 1) + 5 + 6 * (o - 1)}"
