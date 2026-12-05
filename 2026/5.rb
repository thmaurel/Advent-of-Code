def append(s, n)
  return s if s >= 1000

  (s.to_s + n.to_s).to_i
end

def mult(s, n)
  s * n < 10000 ? s * n : s
end

def div(s, n)
  s / n
end

def repl(s, n, p)
  s.to_s.gsub(n.to_s,p.to_s).to_i
end

def oct(s)
  s.to_s(8).to_i < 10000 ? s.to_s(8).to_i : s
end

def bksp(s)
  s / 10
end

def nbs(f)
  tmp = []
  tmp << repl(f, 1, 9)
  tmp << repl(f, 0, 4)
  tmp << append(f, 7)
  tmp << append(f, 9)
  tmp << mult(f, 5)
  tmp << bksp(f)
  tmp << mult(f, 9)
  tmp << oct(f)
  tmp << div(f, 3)
  tmp
end

s = [0]

3.times do
  tmp = []
  s.each do |x|
    tmp += nbs(x)
  end
  s = tmp
end

p "Part1: #{s.uniq.sum}"

q = [0]

v = {}
v[0] = true

while q.any?
  f = q.shift
  nbs(f).each do |nb|
    next if v[nb]

    q << nb
    v[nb] = true
  end
end

p "Part2: #{v.keys.sum}"
