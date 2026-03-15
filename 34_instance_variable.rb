# The Magical Method: initialize
# Jab bhi hum factory se nayi car banate hain (.new), toh humein usme shuruwat me kuch setup 
# karna padta hai (jaise color paint karna, engine fit karna).

# Ruby me ye kaam initialize method karta hai. Jaise hi tu .new call karta hai,
# initialize apne aap run ho jata hai.

# The @ Variable (Instance Variable) 🧠
# Ye concept naya hai. Normal variables (name = "Abhi") method khatam hote hi mar jate hain.
# Lekin agar variable ke aage @ laga do (@name), toh wo Object ki Memory ban jata hai. 
# Wo variable object ke andar zinda rehta hai.

class Car
  # 1. Setup (Constructor)
  # Jab gadi banegi, tabhi hum model aur color set karenge
  def initialize(model, color)
    @model = model  # @ ka matlab: Ye data is object ke andar save kar lo
    @color = color
  end

  def info
    puts @model,@color
  end

  # 2. Behavior (Methods - Gadi kya kar sakti hai)
  def honk
    puts "Peep Peep! 🔊 Main ek #{@color} rang ki #{@model} hu!"
  end

  def start_engine
    puts "Vrooom! #{@model} start ho gayi."
  end
end

# Factory se 2 alag gadiyan nikali
my_car = Car.new("Tata Nexon", "Red")
your_car = Car.new("Honda City", "White")

# Dekh dono alag hain, par blueprint same tha
my_car.honk     
# Output: Peep Peep! Main ek Red rang ki Tata Nexon hu!

your_car.honk   
# Output: Peep Peep! Main ek White rang ki Honda City hu!

my_car.start_engine
# Output: Vrooom! Tata Nexon start ho gayi.

puts my_car.info
puts my_car.instance_variables