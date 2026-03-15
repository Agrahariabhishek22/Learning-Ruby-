# Blocks in ruby

=begin
Blocks are like methods without a name,they are anonymous functions.
Allows to write powerful flexible code.
A block is a piece of code that accepts arguments, and return a value.
A block is always passed to a method call.
Blocks are not objects.

{...} and do ... end
=end

puts "\n"

#Using do end block, used normally for multi-line code
1.times do 
  puts "I am do end block"
end

#using curly braces{} block, used normally for single line code
1.times {puts "I am {} block"}

#puts "\n"
#puts "with arguments"
# puts "\n"

#Block with arguments
[1,2,3,4,5].each do |index|
  puts index
end

[1,2,3,4].each {|number| puts "#{number} was passed to the block"}

# puts "\nReturn Value\n"

results=[1,2,3,4,5].select {|num| num.odd?}
print results #[1,3,5]

result=[1,2,3,4,5].select do |num|
  num.odd?
end

print result #[1,3,5]

puts "\n\n"


# Magic Keyword: yield
#Ab sawaal ye hai: Method ko kaise pata chalta hai ki Block ko kab chalana hai? Jawaab hai: yield keyword.
# Jab method ke andar Ruby yield dekhta hai, wo wahan pause leta hai, Block ko run karta hai, aur fir wapas aata hai.

def mera_method
  puts "1. Method shuru hua"
  yield  # Yahan control Block ke paas jayega
  puts "3. Method wapas aa gaya"
end

# Ab isko call karte hain
mera_method do
  puts "2. Main Block hu! Main beech me ghus gaya!"
end

mera_method do
  puts "3. Main Block hu! Main beech me ghus gaya!"
end


#Data Passing:
def greet_user
  name = "Abhi"
  # Method ne 'name' pheka block ki taraf
  yield(name) 
end

greet_user do |n| 
  # Block ne 'n' me catch kiya
  puts "Hello, #{n}!"
end