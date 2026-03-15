# classes
# Ruby ek Object-Oriented Language hai. Iska matlab Ruby me har cheez ek Object hai.
# Rule: Class ka naam hamesha Capital Letter se shuru hona chahiye (Car, User, Dog).
# Agar small se likha toh error aayega.

puts "this is String class".class
puts 5.class

class Calculator
end
# You can create new instance of Calculator
my_Calcy=Calculator.new
puts my_Calcy.class


class Calculator
  def sum(a,b)
    return a+b
  end
end

calculator=Calculator.new
puts calculator.sum(4,5)

puts calculator.object_id