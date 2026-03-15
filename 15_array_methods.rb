# array methods

array = [1, 2, 3, 4, 5]

puts array.length
puts array.size
puts array.empty?

puts array.include?(3)
puts array.include?(6)

puts array.first
puts array.last

puts array.reverse #it will not affect the original array

array.push(6)
puts array

puts array.pop #it will remove and return the last element
puts array

array.unshift(-1,0) #it will add elements at the start of array
puts array

array.shift #this method removes the first element from an array and returns that element
puts array