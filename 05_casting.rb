# Data type conversion /casting

# syntax for conversion is 'to_datatype', i.e
# - to_i-> integer
# - to_f-> float
# - to_s-> string
# - to_a->array
# - to_r-> rational
#-  to_c->complex 

# Converting from one data type to another

# Integer to Float
puts 5.to_f
puts 10.to_f

# Float to Integer
puts 5.7.to_i
puts 10.9.to_i

# String to Integer
puts "123".to_i
puts "456".to_i

# String to Float
puts "123.45".to_f
puts "456.78".to_f

puts 56.to_r
puts 78.9.to_c

# example
puts 100 + "50+0.9i".to_c
puts 100 + 50+0.9i.to_c

puts (100+50+0.9i.to_c).to_s