# So the main point of my part 2 is to take 2 neighbours dots which are also neighbours of a connecting place (- | L F J 7)
# And to check if their 2 mapped connecting neighbours are creating a closed loop or not.
# If so, they can't be connected. So it removes one possible connection.
# If only 1 possible connection remains, you can connect it.
# Repeating the part1 approach and this enables to get pretty close.
# At the end I had 2 groups of 4 dots remaining, so I tried my luck, forced them, and checked if all the points were visited from a the top left
# Else I could have just done more iterations but hey, it's been 3hours

d = open('9.txt').read.split("\n").map { |x| x.split('') }

def can_connect?(i, j, d, dir)
  case dir
  when 'r'
    i < d.first.length - 1 && ['-', '7', 'J'].include?(d[j][i + 1])
  when 'l'
    i > 0 && ['-', 'F', 'L'].include?(d[j][i - 1])
  when 't'
    j > 0 && ['|', 'F', '7'].include?(d[j - 1][i])
  when 'b'
    j < d.length - 1 && ['|', 'J', 'L'].include?(d[j + 1][i])
  end
end

def cant_connect?(i, j, d, dir)
  case dir
  when 'r'
    i == d.first.length - 1 || ['#', 'F', 'L', '|'].include?(d[j][i + 1])
  when 'l'
    i == 0 || ['#', '|', '7', 'J'].include?(d[j][i - 1])
  when 't'
    j == 0 || ['#', '-', 'L', 'J'].include?(d[j - 1][i])
  when 'b'
    j == d.length - 1 || ['#', '-', '7', 'F'].include?(d[j + 1][i])
  end
end

20.times do
  d.each_with_index do |l, j|
    l.each_with_index do |x, i|
      next unless x == '.'

      d[j][i] = 'J' if (can_connect?(i, j, d, 'l') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 'r'))
      d[j][i] = '7' if (can_connect?(i, j, d, 'l') && can_connect?(i, j, d, 'b')) || (cant_connect?(i, j, d, 't') && cant_connect?(i, j, d, 'r'))
      d[j][i] = 'L' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 'l'))
      d[j][i] = 'F' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 'b')) || (cant_connect?(i, j, d, 't') && cant_connect?(i, j, d, 'l'))
      d[j][i] = '-' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 'l')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 't'))
      d[j][i] = '|' if (can_connect?(i, j, d, 'b') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'r') && cant_connect?(i, j, d, 'l'))
    end
  end
end

c = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}

res = 0
d.each_with_index do |l, j|
  l.each_with_index do |x, i|
    if c.key?(x)
      res += c[x] * (1 + j + 1000 * i)
    end
  end
end

p "Part1: #{res}"

# See what you're starting from

# d.each do |l|
#   p l.join('')
# end

# this method enabled me to find the groups of connected dots
def treat(i, j, d, done, gs, tmp = nil, gl: false)
  tmp ||= []
  tmp << [i, j]
  done << [i, j]
  treat(i, j + 1, d, done, gs, tmp) if d[j + 1] && d[j + 1][i] == '.' && !done.include?([i, j + 1])
  treat(i + 1, j, d, done, gs, tmp) if d[j][i + 1] == '.' && !done.include?([i + 1, j])
  treat(i - 1, j, d, done, gs, tmp) if i > 0 && d[j][i - 1] == '.' && !done.include?([i - 1, j])
  treat(i, j - 1, d, done, gs, tmp) if j > 0 && d[j - 1][i] == '.' && !done.include?([i, j - 1])
  gs << tmp if gl
end

def nbs(x)
  i = x.first
  j = x.last
  [[i - 1, j], [i + 1, j], [i, j - 1], [i, j + 1]]
end

# this method checks if u can go from a to b
# it needs to know where u're coming from (fr) to take the correct direction
def connect?(fr, a, b, d, st = 0)
  st += 1
  xa = a.first
  ya = a.last
  return true if a == b
  return false if st >= 7000

  case d[ya][xa]
  when 'F'
    [xa + 1, ya] == fr ? connect?(a, [xa, ya + 1], b, d, st) : connect?(a, [xa + 1, ya], b, d, st)
  when '7'
    [xa - 1, ya] == fr ? connect?(a, [xa, ya + 1], b, d, st) : connect?(a, [xa - 1, ya], b, d, st)
  when 'L'
    [xa + 1, ya] == fr ? connect?(a, [xa, ya - 1], b, d, st) : connect?(a, [xa + 1, ya], b, d, st)
  when 'J'
    [xa - 1, ya] == fr ? connect?(a, [xa, ya - 1], b, d, st) : connect?(a, [xa - 1, ya], b, d, st)
  when '-'
    [xa + 1, ya] == fr ? connect?(a, [xa - 1, ya], b, d, st) : connect?(a, [xa + 1, ya], b, d, st)
  when '|'
    [xa, ya - 1] == fr ? connect?(a, [xa, ya + 1], b, d, st) : connect?(a, [xa, ya - 1], b, d, st)
  when '.'
    false
  end
end

# this methods tells how to connect based on the 2 places u're connecting (fr & to)
def connect(a, fr, to)
  return '-' if fr.last == to.last
  return '|' if fr.first == to.first
  return 'F' if (fr.first == to.first - 1 && fr.last == to.last + 1 && a.first == fr.first) || (to.first == fr.first - 1 && to.last == fr.last + 1  && a.first == to.first)
  return '7' if (fr.first == to.first - 1 && fr.last == to.last - 1 && a.last == fr.last) || (to.first == fr.first - 1 && to.last == fr.last - 1 && a.last == to.last)
  return 'J' if (fr.first == to.first - 1 && fr.last == to.last + 1) || (to.first == fr.first - 1 && to.last == fr.last + 1)
  return 'L' if (fr.first == to.first - 1 && fr.last == to.last - 1) || (to.first == fr.first - 1 && to.last == fr.last - 1)
end

10.times do |jj|
  done = [] # Array of handled dots
  gs = [] # groups of connected dots

  d.each_with_index do |l, j|
    l.each_with_index do |x, i|
      treat(i, j, d, done, gs, gl: true) if x == '.' && !done.include?([i, j])
    end
  end

  # This gives an idea of how many groups u've and how many dots
  # p gs.count
  # p d.flatten.count('.')

  # For each group of connected dot
  gs.each do |g|
    cs = []
    # Take every single dot
    g.each do |e|
      i = e.first
      j = e.last
      # Find if they connect to a connecting place (- | 7 L J F)
      cs << { cur: [i, j], con: [i + 1, j] } if can_connect?(i, j, d, 'r')
      cs << { cur: [i, j], con: [i - 1, j] } if can_connect?(i, j, d, 'l')
      cs << { cur: [i, j], con: [i, j - 1] } if can_connect?(i, j, d, 't')
      cs << { cur: [i, j], con: [i, j + 1] } if can_connect?(i, j, d, 'b')
    end
    # This boolean enables to make sure you only do ONE connection using this technique
    # before iterating with part1 approach on this connection made.
    # I didn't have it first, but result was wrong. And I figured out it would create some weird stuff like - |
    cd = false
    # For each dot which connects to a connecting place
    cs.each do |c|
      # Check his neighbours to find if one is also a dot connecting to a connecting place
      nbs(c[:cur]).each do |nb|
        next unless cs&.map { |x| x&.dig(:cur) }&.include?(nb)

        # If this neighbour exists
        nbc = cs.find { |c| c[:cur] == nb }
        # And it creates a closed loop. It means you can't connect them
        if connect?(c[:cur], c[:con], nbc[:con], d)
          # Find the possible other neighbours
          pnb = nbs(c[:cur]).select { |nbb| nbb != nbc[:cur] && d[nbb.last] && d[nbb.last][nbb.first] == '.' }
          # If it's only one, you can connect it
          if pnb.length == 1
            d[c[:cur].last][c[:cur].first] = connect(c[:cur], c[:con], pnb.first)
            cd = true
          end
        end
        break if cd
      end
      break if cd
    end
  end

  # Repeat part 1 approach several time to connect what can be
  10.times do
    d.each_with_index do |l, j|
      l.each_with_index do |x, i|
        next unless x == '.'

        d[j][i] = 'J' if (can_connect?(i, j, d, 'l') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 'r'))
        d[j][i] = '7' if (can_connect?(i, j, d, 'l') && can_connect?(i, j, d, 'b')) || (cant_connect?(i, j, d, 't') && cant_connect?(i, j, d, 'r'))
        d[j][i] = 'L' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 'l'))
        d[j][i] = 'F' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 'b')) || (cant_connect?(i, j, d, 't') && cant_connect?(i, j, d, 'l'))
        d[j][i] = '-' if (can_connect?(i, j, d, 'r') && can_connect?(i, j, d, 'l')) || (cant_connect?(i, j, d, 'b') && cant_connect?(i, j, d, 't'))
        d[j][i] = '|' if (can_connect?(i, j, d, 'b') && can_connect?(i, j, d, 't')) || (cant_connect?(i, j, d, 'r') && cant_connect?(i, j, d, 'l'))
      end
    end
  end

  # Get lazy at the end and just random try remaining . (was actually useless just doing more iterations ^^')
  # d[32][78] = '7'
  # d[39][24] = '-'
end

# Enable to display in terminal what you're trying to solve

# d.each do |l|
#   p l.join('')
# end

# Find the missing coordinates of remaining . to try my luck

# d.each_with_index do |l, j|
#   l.each_with_index do |x, i|
#     p [i, j] if x == '.'
#   end
# end

res = 0
d.each_with_index do |l, j|
  l.each_with_index do |x, i|
    if c.key?(x)
      res += c[x] * (1 + j + 1000 * i)
    end
  end
end

p "Part2: #{res}"

# This commented part enabled me to check if it was only one loop or if there was closed loop inside

# fr = [2, 0]
# a = [1, 0]
# done = []
# i = 0
# while a != [2, 0]
#   if done.include?(a)
#     p a
#     p "ERREUR"
#     return
#   end
#   xa = a.first
#   ya = a.last
#   done << a

#   case d[ya][xa]
#   when 'F'
#     a = [xa + 1, ya] == fr ? [xa, ya + 1] : [xa + 1, ya]
#   when '7'
#     a = [xa - 1, ya] == fr ? [xa, ya + 1] : [xa - 1, ya]
#   when 'L'
#     a = [xa + 1, ya] == fr ? [xa, ya - 1] : [xa + 1, ya]
#   when 'J'
#     a = [xa - 1, ya] == fr ? [xa, ya - 1] : [xa - 1, ya]
#   when '-'
#     a = [xa + 1, ya] == fr ? [xa - 1, ya] : [xa + 1, ya]
#   when '|'
#     a = [xa, ya - 1] == fr ? [xa, ya + 1] : [xa, ya - 1]
#   end
#   fr = [xa, ya]
# end

# p done.length
# p d.flatten.count { |x| x != '#'}

# d.each_with_index do |l, j|
#   l.each_with_index do |x, i|
#     p [i, j] if !done.include?([i, j]) && d[j][i] != '#'
#   end
# end
