# loops in ruby

=begin
 for loop 
 and for loop with range included and excluded
 while loop
  until
 end
=end

array=[1,2,3,4,5]

for i in array
  puts "for loop: #{i}"
end

for i in 0..5
  puts "for loop with range included: #{i}"
end

for i in 0...5
  puts "for loop with range excluded: #{i}"
end

# while loop
j = 0
while j < 5
  puts "while loop: #{j}"
  j += 1
end

# until loop
k = 0
until k >= 5   #like unless when condition is false it will execute the block
  puts "until loop: #{k}"
  k += 1
end

# loop do(Do While loop) with break and next
l = 0
loop do
  puts "loop do: #{l}"
  l += 1
  if l%2==0
    next  #it will skip the current iteration and move to next iteration
  end
  break if l >= 5
end

# number of times loop run is times starting from zero to n-1 
# |index|: This defines a block variable named index. In each iteration, the times
#  method passes the current iteration count to this block variable.

5.times do |index|
   puts "times loop: #{index}"
end


# upto loop
'A'.upto('E') do |char|
  puts "upto loop: #{char}"
end

#down to loop (downto can only take numeric values(integers) not characters or floats)
(5).downto(1) do |int|
  puts "down to loop: #{int}"
end

(5.75).step(1.34, -1) do |num|
  puts "down to loop: #{num}"
end