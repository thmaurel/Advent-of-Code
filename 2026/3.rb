d = open('3.txt').read.split("\n").map { |x| x.split('') }

res1 = 0
res2 = 0

s = d.length

d.each_with_index do |l, j|
  l.each_with_index do |x, i|
    next unless x == '#'

    max = [s - j - 1, s - i - 1].min
    next if max.zero?

    (1..max).each do |k|
      res1 += 1 if d[j + k][i] == '#' && d[j][i + k] == '#' && d[j + k][i + k] == '#'
      (0..s - 1).each do |n|
        next unless (i - n) >= 0 && j + n < s && j + k + n < s && i + k - n >= 0

        res2 += 1 if d[j + k][i - n] == '#' && d[j + n][i + k] == '#' && d[j + k + n][i + k - n] == '#'
      end
    end
  end
end

p "Part1: #{res1}"
p "Part2: #{res2}"
