# Part 2 didn't work for one of the input
# I solved it manually and found 30, too high
# Tried lower
# At some point, good answer

d = open('10.txt').read.split("\n")

labs = []

tmp = []
d.each do |l|
  tmp << l.split('') unless l == ""
  if l == ""
    labs << tmp
    tmp = []
  end
end
labs << tmp

def nbs(x, d)
  i = x.first
  j = x.last
  [[i - 1, j], [i + 1, j], [i, j - 1], [i, j + 1]].select{|x| ['.', 'S'].include?(d[x.last][x.first])}
end

res1 = labs.map do |lab|
  ss = []
  rs = []
  lab.each_with_index do |l, j|
    l.each_with_index do |x, i|
      rs << [i, j] if x == '@'
      ss << [i, j] if x == 'S'
    end
  end

  res = 0
  rs.each do |r|
    q = [r]
    v = {}
    v[r] = true
    d = {}
    d[r] = 0
    while q.any?
      f = q.shift
      if ss.include?(f)
        res += d[f]
        break
      end
      nbs(f, lab).each do |nb|
        next if v[nb]

        v[nb] = true
        d[nb] = d[f] + 1
        q << nb
      end
    end
  end
  res
end.reduce(:*)

p res1

def nbz(f, d)
  tmp = []
  tmp << f.map { |r| ['.', 'S', '@'].include?(d[r.last][r.first + 1]) ? [r.first + 1, r.last] : [r.first, r.last]}
  tmp << f.map { |r| ['.', 'S', '@'].include?(d[r.last][r.first - 1]) ? [r.first - 1, r.last] : [r.first, r.last]}
  tmp << f.map { |r| ['.', 'S', '@'].include?(d[r.last + 1][r.first]) ? [r.first, r.last + 1] : [r.first, r.last]}
  tmp << f.map { |r| ['.', 'S', '@'].include?(d[r.last - 1][r.first]) ? [r.first, r.last - 1] : [r.first, r.last]}
  tmp
end

res2 = labs.map do |lab|
  ss = []
  rs = []
  lab.each_with_index do |l, j|
    l.each_with_index do |x, i|
      rs << [i, j] if x == '@'
      ss << [i, j] if x == 'S'
    end
  end

  res = 0

  q = [rs]
  v = {}
  d = {}
  v[rs] = true
  d[rs] = 0

  while q.any?
    f = q.shift
    if f.sort == ss.sort
      res = d[f]
      break
    end
    nbz(f, lab).each do |nb|
      next if v[nb]

      v[nb] = true
      d[nb] = d[f] + 1
      q << nb
    end
  end
  p "TADA"
  p res
  res
end.reduce(:*)

p res2
