d = open('23.txt').read.split("\n")

reg = {}
%w[a b c d e f g h].each { |x| reg[x] = 0 }

def set(x, y, reg)
  val = reg[y].nil? ? y.to_i : reg[y]
  reg[x] = val
end

def sub(x, y, reg)
  val = reg[y].nil? ? y.to_i : reg[y]
  reg[x] -= val
end

def mul(x, y, reg)
  val = reg[y].nil? ? y.to_i : reg[y]
  reg[x] *= val
end

def jnz(x, y, reg, i)
  val = reg[x].nil? ? x.to_i : reg[x]
  val.zero? ? i : i + y.to_i - 1
end

i = 0
res = 0
while d[i]
  ins = d[i].split.first
  x = d[i].split[1]
  y = d[i].split[2]
  case ins
  when "set"
    set(x, y, reg)
  when "sub"
    sub(x, y, reg)
  when "mul"
    mul(x, y, reg)
    res += 1
  when "jnz"
    i = jnz(x, y, reg, i)
  end
  i += 1
end

p "Part1: #{res}"

# works only for my input obv
res = 0
1001.times do |k|
  n = 107900 + 17*k
  max = Math.sqrt(n).ceil
  v = false
  (2..max).each do |i|
    if n % i == 0
      v = true
      break
    end
  end
  res += 1 if v
end

p "Part2: #{res}"
