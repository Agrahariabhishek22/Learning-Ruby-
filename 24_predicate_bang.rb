# predicates and bangs

# predicates are methods that return boolean values (true or false)
# they are typically identified by a question mark at the end of their name

puts "is it even".include?("even")
puts "is it even".include?("in")
puts 4.even?
puts 5.even?


puts "\n"
# bang methods modify the original object
# "Bhai, main Photocopy nahi banaunga! Main Original file par hi changes kar dunga. Wapas undo nahi hoga!"
# they are typically identified by an exclamation mark at the end of their name

str = "hello"
puts str.upcase
puts str

str.upcase!
puts str

# very important,parameters are always passed by reference in ruby
# ? and ! are just added for readability , these symbols are not adding any change in functionality

# Predicate methods and bang methods 
puts "\n Predicate methods \n"

def young?(age)
  age<18
end
puts young?(15)  #true
 
puts "\nBang methods"
def modify_in_place!(arr)
  arr[0]+=2
end
arr=[1,2,3]
puts "Before modification: #{arr}"

modify_in_place!(arr)
puts "After modification: #{arr}"
