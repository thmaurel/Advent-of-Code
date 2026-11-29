d = open('22.txt').read.split("\n").map{|x| x.split('')}

mat = {}

dif = d.length / 2

d.each_with_index do |l, j|
  l.each_with_index do |x, i|
    mat[[i - dif, j - dif]] = x
  end
end

dir = "n"
s = [0, 0]

def turn_right(dir)
  if dir == "n"
    "e"
  elsif dir == "e"
    "s"
  elsif dir == "s"
    "w"
  else
    "n"
  end
end

def turn_left(dir)
  if dir == "n"
    "w"
  elsif dir == "w"
    "s"
  elsif dir == "s"
    "e"
  else
    "n"
  end
end

def move_forward(dir, s)
  if dir == "n"
    [s.first, s.last - 1]
  elsif dir == 'e'
    [s.first + 1, s.last]
  elsif dir == 's'
    [s.first, s.last + 1]
  elsif dir == 'w'
    [s.first - 1, s.last]
  end
end

i = 0
10000.times do
  dir = mat[s] == '#' ? turn_right(dir) : turn_left(dir)
  i += 1 if mat[s] == '.'
  mat[s] = mat[s] == '#' ? '.' : '#'
  s = move_forward(dir, s)
  mat[s] ||= '.'
  # p dir
  # p s
  # p mat
end

p "Part1: #{i}"

d = open('22.txt').read.split("\n").map{|x| x.split('')}

mat = {}

dif = d.length / 2

d.each_with_index do |l, j|
  l.each_with_index do |x, i|
    mat[[i - dif, j - dif]] = x
  end
end

dir = "n"
s = [0, 0]

def proc(mat, s)
  if mat[s] == '.'
    'W'
  elsif mat[s] == 'W'
    '#'
  elsif mat[s] == '#'
    'F'
  else
    '.'
  end
end

i = 0
10000000.times do
  if mat[s] == '#'
    dir = turn_right(dir)
  elsif mat[s] == '.'
    dir = turn_left(dir)
  elsif mat[s] == 'F'
    dir = turn_right(dir)
    dir = turn_right(dir)
  end

  i += 1 if mat[s] == 'W'
  mat[s] = proc(mat, s)
  s = move_forward(dir, s)
  mat[s] ||= '.'
  # p dir
  # p s
  # p mat
end

p "Part2: #{i}"
