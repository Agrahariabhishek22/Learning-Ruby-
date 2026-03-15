# arrays

# two way to create array 
# -via class->  'Array.new'
# -literal array-> '[10,7,8,9]'

# Arrays can have mixed data types

puts '\n\n'

array1=[0,1.0,false,'hello'] #literal array
#indexes 0  1    2      3
puts array1

array2=Array.new(3,"INC")  #class array
puts array2

puts array1.size;
puts array2.length


# accessing array elements
puts array1[0]


puts "Range of indexes"
puts array1[1,3]  #from index 1 to index 3
puts array1[0..2] #from index 0 to index 2 both start and end are inclusive
puts array1[0...2]#from index 0 to index 1 , end is exclusive 

