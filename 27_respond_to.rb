# Respond to
# it helps in saftey checking whether that method exists for that object
# else that will give noMethodError

number = 5

# Numbers ko hum CAPITAL nahi kar sakte
puts number.upcase #here it will give NoMethodError: undefined method 'upcase' for 5:Integer

# to handle such things we do saftey check whether this method really exists for the object and this is done by respond_to?
# Syntax: object.respond_to?(:method_name_symbol)
# Note: Method ka naam Symbol (:name) ke roop me dena padta hai.

obj = 5

# Hum puch rahe hain: "Aye 5, kya tere paas :upcase naam ka method hai?"
if obj.respond_to?(:upcase)
  puts obj.upcase
else
  puts "Sorry bhai, ye object UPCASE nahi kar sakta."
end


class Bird
  def fly
    puts "Main udd raha hu! 🦅"
  end
end

class Dog
  def bark
    puts "Bhaw Bhaw! 🐕"
  end
end

# Ek jhund (mix list)
animals = [Bird.new, Dog.new, Bird.new]

animals.each do |animal|
  # Har animal se pucho: "Kya tum fly kar sakte ho?"
  if animal.respond_to?(:fly)
    animal.fly
  else
    puts "Ye udta nahi hai, zameen pe chalta hai."
  end
end