# string interpolation
# adding variable to a string

name="Abhishek"

puts "Hello, #{name}! Welcome to Ruby programming."  #using #{ } for interpolation

age=25

puts "#{name} is #{age} years old."  #interpolating multiple variables

# You can also perform expressions inside #{ }

puts "Next year, #{name} will be #{age + 1} years old."  #expression inside interpolation