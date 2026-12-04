d = open('4.txt').read.split("\n") #.map { |x| x.split('') }

res = 0

d << open('4.txt').read.split("\n").join('')
res2 = 0

d.each do |bc|
  n = bc.length
  (1..n).each do |nsl|
    sls = []
    bc.split('').each_slice(nsl) do |sl|
      sls << sl
    end

    v = true
    sls.each_with_index do |sl, k|
      next if k.zero?

      k.times do |j|
        slp = sls[j]
        sl.each_with_index do |x, i|
          v = false unless x == '?' || slp[i] == '?' || x == slp[i]
        end
        break unless v
      end
    end

    if v
      bc == d.last ? res2 = nsl : res += nsl
      break
    end
  end
end

p "Part1: #{res}"
p "Part2: #{res2}"
