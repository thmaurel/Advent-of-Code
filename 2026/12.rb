# Assuming a room has 4 entries always positionned in the middle in mundane mode
# Idea was to find the connections (cx) between these entries and the distance to get there
# Then step by step for the recursive mode
# Find the connections for each room between entries
# "Luckily", we could only consider the entries in the middle every time and not the 19x entries
# After 8 iterations, it gives the path from left to right

d = open('12.txt').read.split("\n")

rs = {}
cur = nil
md = nil
d.each do |l|
  if l.include?("Room")
    cur = l.split("\"")[1]
    md = :rec
    rs[cur] ||= { rec: [], mund: [] }
  elsif l == "" && rs[cur][:rec].any?
    md = :mund
  elsif !l.empty?
    rs[cur][md] << l.split('')
  end
end

def nbs(n, d)
  x = n.first
  y = n.last
  tmp = []
  tmp << [x - 1, y] if x > 0 && d[y][x - 1] == '.'
  tmp << [x + 1, y] if x < d.length - 1 && d[y][x + 1] == '.'
  tmp << [x, y - 1] if y > 0 && d[y - 1][x] == '.'
  tmp << [x, y + 1] if y < d.length - 1 && d[y + 1][x] == '.'
  tmp
end

rs.each do |k, v|
  c = v[:mund].length / 2
  cx = []
  es = [[c , 0], [0, c], [c * 2, c], [c, c * 2]]
  es.each do |e|
    q = [e]
    vi = {}
    d = {}
    vi[e] = true
    d[e] = 0
    while q.any?
      f = q.shift
      if es.include?(f) && f != e
        cx << [[e, f].sort, d[f]].flatten(1) unless cx.include?([[e, f].sort, d[f]].flatten(1))
      end
      nbs(f, v[:mund]).each do |nb|
        next if vi[nb]
        vi[nb] = true
        d[nb] = d[f] + 1
        q << nb
      end
    end
  end
  rs[k][:cx] = cx
end

def nbz(f, rec, adj, m)
  fx = f.first
  fy = f.last
  i = fx / m
  j = fy / m
  loc = [fx % m, fy % m]
  res = []
  res += adj[rec[j][i]][loc].map { |(bx, by), dist| [[bx + i * m, by + j * m], dist] } if adj[rec[j][i]][loc]

  n = rec.length * m
  [[fx - 1, fy], [fx + 1, fy], [fx, fy - 1], [fx, fy + 1]].each do |nx, ny|
    next if nx < 0 || ny < 0 || nx > n - 1 || ny > n - 1
    next if nx / m == i && ny / m == j
    res << [[nx, ny], 1]
  end
  res
end

adj = {}
rs.each do |k, v|
  adj[k] = {}
  v[:cx].each do |a, b, dist|
    adj[k][a] ||= []
    adj[k][b] ||= []
    adj[k][a] << [b, dist]
    adj[k][b] << [a, dist]
  end
end

def level_up(rs, adj, m)
  new_adj = {}
  rs.each do |k, v|
    n = v[:rec].length
    c = m / 2
    ss = []
    n.times do |i|
      ss << [0, c + i * m]
      ss << [c + i * m, 0]
      ss << [n * m - 1, c + i * m]
      ss << [c + i * m, n * m - 1]
    end
    cx = {}
    ss.each do |s|
      q = [s]
      vi = {}
      vi[s] = true
      di = {}
      di[s] = 0
      while q.any?
        f = q.shift
        if ss.include?(f) && f != s
          cx[s] ||= []
          cx[s] << [f, di[f]]
        end
        nbz(f, v[:rec], adj, m).each do |nb, w|
          next if vi[nb]
          vi[nb] = true
          di[nb] = di[f] + w
          q << nb
        end
      end
    end
    new_adj[k] = cx
  end
  new_adj
end

n = rs["T"][:mund].length
9.times do
  adj = level_up(rs, adj, n)
  n *= rs["T"][:rec].length
end
p "Part1: #{adj["T"].values.first.first.last}"
