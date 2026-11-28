d1 = open('20.txt').read.split("\n").map do |l|
  {
    p: {
      x: l.split(',').first.split('<').last.to_i,
      y: l.split(',')[1].to_i,
      z: l.split('>').first.split(',').last.to_i
    },
    v: {
      x: l.split('v').last.split(',').first.split('<').last.to_i,
      y: l.split('v').last.split(',')[1].to_i,
      z: l.split('v').last.split('>').first.split(',').last.to_i
    },
    a: {
      x: l.split('a').last.split(',').first.split('<').last.to_i,
      y: l.split('a').last.split(',')[1].to_i,
      z: l.split('a').last.split('>').first.split(',').last.to_i
    }
  }
end

d2 = open('20.txt').read.split("\n").map do |l|
  {
    p: {
      x: l.split(',').first.split('<').last.to_i,
      y: l.split(',')[1].to_i,
      z: l.split('>').first.split(',').last.to_i
    },
    v: {
      x: l.split('v').last.split(',').first.split('<').last.to_i,
      y: l.split('v').last.split(',')[1].to_i,
      z: l.split('v').last.split('>').first.split(',').last.to_i
    },
    a: {
      x: l.split('a').last.split(',').first.split('<').last.to_i,
      y: l.split('a').last.split(',')[1].to_i,
      z: l.split('a').last.split('>').first.split(',').last.to_i
    }
  }
end

def tick(p, v, a)
  v[:x] += a[:x]
  v[:y] += a[:y]
  v[:z] += a[:z]

  p[:x] += v[:x]
  p[:y] += v[:y]
  p[:z] += v[:z]

  { p: p, v: v, a: a }
end
res1 = nil
1000.times do
  nd = d1.map { |l| tick(l[:p], l[:v], l[:a])[:p].map{ |k, v| v.abs }.sum }
  res1 = nd.index(nd.min)
end

p "Part1: #{res1}"

100.times do
  d2.each { |l| tick(l[:p], l[:v], l[:a]) }
  d2.select!{|ll| !(d2.map{ |l| l[:p] }.tally.select{|k,v| v> 1}.keys).include?(ll[:p])}
end

p "Part2: #{d2.length}"
