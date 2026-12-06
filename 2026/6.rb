# My part 2 was first input specific, tried to make it global. I "think" it should work, time for bed now

d = open('6.txt').read.split("\n")

nbs = {}

d.each do |l|
  n = l.split("-").first.to_i
  ns = l.split("-").last.split(",")
  ns.each do |nn|
    nbs[nn.to_i] ||= []
    nbs[nn.to_i] << n unless nbs[nn.to_i].include?(n)
    nbs[n] ||= []
    nbs[n] << nn.to_i unless nbs[n].include?(nn.to_i)
  end
end

cos = nbs.select {|k,v| v.length == 2}.keys
ds = {}
cos.each do |co|
  q = [co]
  v = {}
  di = {}
  v[co] = true
  di[co] = 0
  while q.any?
    f = q.shift

    nbs[f].each do |nb|
      next if v[nb]

      v[nb] = true
      q << nb
      di[nb] = di[f] + 1
    end
  end
  ds[co] = di
end


size_length = 0

res = []
ds.each do |co, di|
  size_length = di.values.max / 2
  max = di.values.max / 2
  res << di.select{|k,v| v == max}.keys
end

p "Part1: #{res.reduce(:&).first}"

#  part 2
# Compute distances between 1 2 3 and vs: 2026 / dcos: corners
vs = {}
dcos = {}
[1, 2, 3].each do |n|
  q = [n]
  v = {}
  dis = {}
  v[n] = true
  dis[n] = 0
  while q.any?
    f = q.shift
    nbs[f].each do |nb|
      next if v[nb]
      v[nb] = true
      dis[nb] = dis[f] + 1
      q << nb
    end
  end
  vs[n] = dis[2026]
  cos.each do |co|
    dcos[n] ||= {}
    dcos[n][co] = dis[co]
  end
end

def nbz(f)
  x = f.first
  y = f.last
  [[x, y+1], [x, y-1], [x+1, y], [x - 1, y]]
end

da = { 1 => [47, 30], 2 => [29, 59], 3 => [56, 35] }

# Find corners' possible coordinates
corcos = {}
cos.each do |cor|
  res = []
  da.each do |n, co|
    q = [co]
    v = {}
    v[co] = true
    dis = {}
    dis[co] = 0
    while q.any?
      f = q.shift
      nbz(f).each do |nb|
        next if v[nb]
        v[nb] = true
        dis[nb] = dis[f] + 1
        q << nb unless dis[nb] > dcos[n][cor]
      end
    end
    res << dis.select{|k,v| v == dcos[n][cor]}.keys
  end
  corcos[cor] = res.reduce(:&)
end

# Finding 2 consecutives corners coordinates
pof = nil
pol = nil
con = nil
corcos[cos.first].each do |pos|
  x = pos.first
  y = pos.last
  ptl = nil
  corcos.each do |n, cos|
    cos.each do |co|
      ptl = co if co.last == y
      con = n if co.last == y
    end
  end

  pof = pos if x - ptl.first == size_length
  pol = ptl if x - ptl.first == size_length
end

# Adding these 2 to my coordinates hash
da[cos.first] = pof
da[con] = pol

# Adding the distance between these 2 to 2026 to the corresponding hash
vs[cos.first] = ds[cos.first][2026]
vs[con] = ds[con][2026]

# With the infos of these 5 points coordinates & distance to 2026, finally get a unique solution for 2026 coordinates
res = []
da.each do |n, co|
  q = [co]
  v = {}
  v[co] = true
  dis = {}
  dis[co] = 0
  while q.any?
    f = q.shift
    nbz(f).each do |nb|
      next if v[nb]
      v[nb] = true
      dis[nb] = dis[f] + 1
      q << nb unless dis[nb] > vs[n]
    end
  end
  res << dis.select{|k,v| v == vs[n]}.keys
end

p "Part2: #{res.reduce(:&).first.join(',')}"
