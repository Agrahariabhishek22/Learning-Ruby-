#sorting works using combined comparison operators

=begin
combined comparison operator
a<=>b
- returns 0 if a==b
- returns 1 if a>b
- returns -1 if a<b
=end

puts "\nSorting in Ruby\n"

array=[5,2,8,1,4]

# sort in ascending order
sorted_array=array.sort
puts "Sorted array in ascending order: #{sorted_array}\n"

puts "checking original array #{array}\n"

# sort in descending order
sorted_array_desc=array.sort {|a,b| b<=>a}
puts "Sorted array in descending order: #{sorted_array_desc}"

# custom sorting based on absolute difference from a number
number=3
custom_sorted_array=array.sort {|a,b| (a-number).abs <=> (b-number).abs}
puts "Custom sorted array based on absolute difference from #{number}: #{custom_sorted_array}"
