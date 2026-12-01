d = open('1.txt').read.split("\n").map{|x| x.to_i}

vs = d.tally.map{|k, v| v}.sort.last(3)
p "Part1: #{d.tally.select{|k, v| vs.include?(v)}.map{|k,v| k}.reduce(:*)}"

vs = d.tally.map{|k, v| v}.sort.first(3)
p "Part2: #{d.tally.select{|k, v| vs.include?(v)}.map{|k,v| k}.reduce(:*)}"
