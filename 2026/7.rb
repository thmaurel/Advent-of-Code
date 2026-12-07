d = open('7.txt').read.split("\n")

ins = {}

d.each do |l|
  ins[l.split.first] = l.split[1..-1]
end


tds = ["SHOVEL"]
i = 0
while i < tds.length
  td = tds[i]
  tds += ins[td].select { |i| !i.match?(/\d+/) && i.upcase == i } if ins[td]
  i += 1
end

cos = {}
tds.reverse.each do |td|
  if ins[td][0] == "is" && ins[td][1] == "at"
    cos[td] = [ ins[td][2].split(',').first.to_i, ins[td][2].split(',').last.to_i ]
  end
end

tds.reverse.each do |td|
  if ins[td][0] == "is" && ins[td][2] == "from"
    xi = ins[td][1].split(',').first.to_i
    yi = ins[td][1].split(',').last.to_i
    r = ins[td][3]
    cos[td] = [ cos[r].first + xi, cos[r].last + yi ]
  elsif ins[td][0] == "is" && ins[td][1] == "between"
    a = ins[td][2]
    b = ins[td][4]
    cos[td] = [ (cos[a].first + cos[b].first) / 2, (cos[a].last + cos[b].last) / 2 ]
  end
end

p "Part1: #{cos["SHOVEL"].join(',')}"

eqs = d.map do |l|
  v = l.split
  k = v[0]
  if v[2] == "at"
    x = v[3].split(',').first.to_i
    y = v[3].split(',').last.to_i
    { k => 1, x: x, y: y }
  elsif v[3] == "from"
    xi = v[2].split(',').first.to_i
    yi = v[2].split(',').last.to_i
    { k => 1, v[4] => -1, x: xi, y: yi }
  else
    { k => 2, v[3] => -1, v[5] => -1, x: 0, y: 0 }
  end
end

eqs.each do |e|
  k = e.keys.find { |c| c != :x && c != :y }
  next if k.nil?

  eqs.each do |o|
    next if o == e || o[k].nil?

    a = e[k]
    b = o[k]
    (o.keys + e.keys).uniq.each do |c|
      o[c] = (o[c] || 0) * a - (e[c] || 0) * b
      o.delete(c) if o[c] == 0 && c != :x && c != :y
    end
  end
end

eqs.each do |e|
  vs = e.keys.select { |c| c != :x && c != :y }
  if vs == ["X"]
    x = e[:x] / e["X"]
    y = e[:y] / e["X"]
    p "Part2: #{x},#{y}"
  end
end
