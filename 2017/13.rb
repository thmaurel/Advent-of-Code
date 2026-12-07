d = open("13.txt").read.split("\n")

ss = {}
d.each do |l|
  ss[l.split(':').first.to_i] = (l.split(':').last.strip.to_i - 1 ) * 2
end

i = -1
res = 0

while i <= ss.keys.max
  i += 1
  if ss[i] && i % ss[i] == 0
    res += (ss[i] / 2 + 1) * i
  end
end

p "Part1: #{res}"

k = 0

loop do
  k += 1
  i = -1
  while i <= ss.keys.max
    i += 1
    break if ss[i] && (i + k) % ss[i] == 0

    p "Part2: #{k}" if i == ss.keys.max
    return if i == ss.keys.max
  end
end
