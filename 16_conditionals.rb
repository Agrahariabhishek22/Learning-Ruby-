# conditionals

# if elsif else end

a=5
b=2

if(a>b)
    puts "a is greater than b"
elsif(a==b)
    puts "a is equal to b"
else
    puts "a is less than b"
end

puts "\n\n"
capital_city="Kolkata"

unless capital_city=="Delhi"  #unless condition is opposite of if condition , it will execute the block if condition is wrong
  puts "Capital city is not Delhi"
else
  puts "Capital city is Kolkata"
end


# ternary operator
puts (5==6)? "5 is equal to 6":"5 is not equal to 6"

# Ruby Modifiers
puts "\nRuby Modifiers\n\n"
age=15

puts "You are young " if age<18
puts "You are adult " unless age<18
puts "\n"

age=20
puts "you are old " if age>18
puts "you are young(Jawan)" unless age<18
