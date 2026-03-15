# Class Variables (@@) - "Parivaar ki Tijori"
# Syntax: @@variable_name (Double At-rate)

# Instance variable (@name) har object ka alag hota hai. Lekin Class variable (@@count) 
# puri Class ke liye EK hi hota hai. Agar ek object ne isko change kiya, toh sabke liye 
# change ho jayega.


# def method: Object ke liye (Instance Method). Call: object.method
# def self.method: Class ke liye (Class Method). Call: Class.method

class Robot
  # Ye variable sab Robots ke liye COMMON hai (start with 0)
  @@total_robots = 0

  # this is instance method
  def initialize(name)
    @name = name # Ye personal hai
    
    # Jaise hi naya robot bana, humne count badha diya
    @@total_robots += 1 
    puts "Naya Robot bana: #{@name}"
  end

  # def self.kull_aabadi: Yahan self ka matlab hai "Main khud Class hu".
  # Ye method kisi specific robot (jaise Chitti ya Ra-One) par nahi chalega. 
  # Ye seedha Robot Class par chalega.
  # This is class method
  def self.kull_aabadi # (Class method to show count)
    puts "Duniya me abhi #{@@total_robots} robots hain."
  end
end

# Ab magic dekh:
r1 = Robot.new("Chitti")
r2 = Robot.new("Ra-One")
r3 = Robot.new("Jarvis")

puts "----------------"
# Hum Robot class se puch rahe hain total kitne hain
Robot.kull_aabadi