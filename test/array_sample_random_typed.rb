# A typed Array honors sample(random:) and sample(n, random:).
# The same Random seed repeats the draw. No keyword still returns an
# element of the array (the default generator).
a = [1, 2, 3, 4, 5]
p a.sample(random: Random.new(1)) == [1, 2, 3, 4, 5].sample(random: Random.new(1))
p a.include?(a.sample(random: Random.new(2)))
x = a.sample(4, random: Random.new(3))
y = a.sample(4, random: Random.new(3))
p x == y
p x.size
p (x - a).empty?
p x.uniq.size == 4
p a.include?(a.sample)
p [].sample(random: Random.new(1))
