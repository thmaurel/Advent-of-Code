st = 'thbdfwsv'
ps = 1458
pl = 16

i = 1
while st.length < ps + pl
  st += st[i - 1..i - 1 + i - 1].reverse
  i += 1
end

p "Part1: #{st[ps - 1..ps - 1 + pl - 1]}"

st = 'thbdfwsv'
n = st.length

i = 0
tmp = 0
l = {}
st.split('').each_with_index { |c, j| l[j] = c }

# ps = 100_000_000_001_458
ps = 26533001

# I ran 1 iteration of this with ps = 100_000_000_001_458 just with i+= 1 & tmp += i in the loop
# to find which tmp and which i to reduce the index targeted thanks to the formula in comments at the end
# It enables to reduce A LOT the index we're looking for and make this loop end
while tmp < ps
  l[n + tmp] = l[2 * i]
  i.times do |k|
    l[n + tmp + k + 1] = l[2 * i - k - 1]
  end
  i += 1
  tmp += i
end
# p i - 1
# p tmp - i
p "Part2: #{((26533001 - pl + 1)..26533001).map { |x| l[x] }.join('').reverse}"

# l[99999998250188 + 1751269] = l[2 * 14142135 - 1751269] = 26533001
# this is l[tmp + n + k] = l[2 * i - k]

# From the example

# l[5] = l[0]

# l[6] = l[2]
# l[7] = l[1]

# l[8] = l[4]
# l[9] = l[3]
# l[10] = l[2]

# l[11] = l[6]
# l[12] = l[5]
# l[13] = l[4]
# l[14] = l[3]

# tmp = 0
# i = 0..
# tmp += i

# l[n + tmp] = l[2 * i]
# l[n + tmp + k] = l[2 * i - k ] until the next n + tmp
