d = open('11.txt').read.split("\n")

res = 2026

d.each do |l|
  if l.include?('if')
    if l.split('if').last.include?('<')
      if res < l.split('if').last.split('< ').last.to_i
        if l.split(' if').first.include?('+')
          res += l.split(' if').first.split('+ ').last.to_i
        else
          res = l.split(' if').first.split('= ').last.gsub(' - acc', '').to_i - res
        end
      end
    else
      if res > l.split('if').last.split('> ').last.to_i
        if l.split(' if').first.include?('+')
          res += l.split(' if').first.split('+ ').last.to_i
        else
          res = l.split(' if').first.split('= ').last.gsub(' - acc', '').to_i - res
        end
      end
    end
  else
    if l.include?('+')
      res += l.split('+ ').last.to_i
    else
      res = l.split('= ').last.gsub(' - acc', '').to_i - res
    end
  end
end

p "Part1: #{res}"

max = 10000000000000000
ti = [-max, max, 1]
ts = [ti]

# The idea is to take the interval of possible values and apply instructions on it
# without "if" it just moves the interval doing the operation
# with the if, it breaks the intervals in 2 on the compared value
# keep merging the intervals not to have this 2^100000 coming

def fus(tmp)
  ev = {}
  tmp.each do |a, b, v|
    ev[a] ||= 0
    ev[a] += v
    ev[b + 1] ||= 0
    ev[b + 1] -= v
  end
  res = []
  cur = 0
  prev = nil
  ev.keys.sort.each do |x|
    res << [prev, x - 1, cur] if prev && cur != 0
    cur += ev[x]; prev = x
  end
  res
end

d.each do |l|
  if l.include?('if')
    k = l.split.last.to_i
    if l.include?('<')
      if l.include?('+')
        n = l.split(' if').first.split('+ ').last.to_i
        tmp = []
        ts.each do |a, b, v|
          if a <= k - 1
            tmp << [a + n, [b, k - 1].min + n, v]
          end
          if b >= k
            tmp << [[a, k].max, b, v]
          end
        end
        ts = fus(tmp)
      else
        n = l.split(' if').first.split('= ').last.gsub(' - acc', '').to_i
        tmp = []
        ts.each do |a, b, v|
          if a <= k - 1
            tmp << [n - [b, k - 1].min, n - a, v]
          end
          if b >= k
            tmp << [[a, k].max, b, v]
          end
        end
        ts = fus(tmp)
      end
    else
      if l.include?('+')
        n = l.split(' if').first.split('+ ').last.to_i
        tmp = []
        ts.each do |a, b, v|
          if b >= k + 1
            tmp << [[a, k + 1].max + n, b + n, v]
          end
          if a <= k
            tmp << [a, [b, k].min, v]
          end
        end
        ts = fus(tmp)
      else
        n = l.split(' if').first.split('= ').last.gsub(' - acc', '').to_i
        tmp = []
        ts.each do |a, b, v|
          if b >= k + 1
            tmp << [n - b, n - [a, k + 1].max, v]
          end
          if a <= k
            tmp << [a, [b, k].min, v]
          end
        end
        ts = fus(tmp)
      end
    end
  else
    if l.include?('+')
      ts.map! { |mn, mx, n| [mn + l.split('+ ').last.to_i, mx + l.split('+ ').last.to_i, n] }
    else
      ts.map! { |mn, mx, n| [l.split('= ').last.gsub(' - acc', '').to_i - mx, l.split('= ').last.gsub(' - acc', '').to_i - mn, n] }
    end
  end
end

p "Part2: #{ts.find { |a, b, v| a <= 2026 && b >= 2026 }.last}"
