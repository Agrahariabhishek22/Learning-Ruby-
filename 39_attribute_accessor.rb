class Student
  # --- MAGIC HAPPENS HERE ---
  
  # 1. Name ko Read aur Write dono kar sakte hain
  attr_accessor :name 
  
  # 2. Roll number change nahi hona chahiye (Sirf Read)
  attr_reader :roll_no 
  
  # 3. Password sirf set karenge, padhenge nahi (Sirf Write)
  attr_writer :password

  def initialize(name, roll_no, password)
    @name = name
    @roll_no = roll_no
    @password = password
  end
end

s1 = Student.new("Rohan", 101, "secret123")

# --- Test karte hain ---

# 1. attr_accessor (Name)
puts s1.name         # Read ✅
s1.name = "Vikram"   # Write ✅
puts s1.name         # Output: Vikram

# 2. attr_reader (Roll No)
puts s1.roll_no      # Read ✅
# s1.roll_no = 102   # Write ❌ (Error: undefined method 'roll_no=')

# 3. attr_writer (Password)
s1.password = "new_pass" # Write ✅
# puts s1.password       # Read ❌ (Error: undefined method 'password')