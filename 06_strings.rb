# strings and most used methods

# some of the most used methods of strings are: upcase,downcase,capitalize,reverse,length

text="Hello World";

puts "upcase:"+text.upcase
puts "downcase:"+text.downcase
puts "capitalize:"+text.capitalize
puts "reverse:"+text.reverse
puts "length:"+text.length.to_s

puts "original text: "+text


# Multiline with double quotes allows interpolation:

puts"
Hello Abhi,
Welcome to Ruby programming!
"

# Multiline with %/ / allows interpolation:
puts %/Second string/ 

#multiline with <<RANDOM_IDENTIFIER RANDOM_IDENTIFIER allows interpolation:
puts <<text
lorem_ipsum(paragraphs:25)
i am ok how r 
text

puts "\n\n"

# Bang(!) will modify the original object.
text="Hello World"
puts "upcase:"+text.upcase
puts "original text:"+text

text2="Hello Abhi!"
puts "upcase:"+text2.upcase!
puts "original text:"+text2

puts "\n\n"
# strings as array

str="Hi Abhi"

puts str[0] #H
puts str[1] #e

puts str[3,2] #Ab

puts str.include?"Abhi" #true
puts str.start_with?"Hi" #true

puts str.split(" ")

puts str.gsub("i","e")  #it is global substitution method(changes every occurences), orginal string is not changed
puts str.sub("i","e")  #it is local substitution method(change the first occurence only), orginal string is not changed

