# switch case

puts "\n"

time=13

case time
when 1...13
    puts "Good Morning"
when 13..15
    puts "Good Afternoon"
when 16..20
    puts "Good Evening"
when 21..24
    puts "Good Night"
else
    puts "Invalid Time"
end


puts "Hello there!"
puts 
greeting=gets.chomp
case greeting
when "English"
  puts "Hello!"
when "Spanish"
    puts "Hola!"
when "French"
    puts "Bonjour!"  
end