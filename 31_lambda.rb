# lambda

# Lambda ek "Strict" aur "Tameezdaar" Proc hai.
# Ye bhi code ko save karta hai (bilkul Proc ki tarah), lekin iske Rules alag hain.
# syntax to write lambda
# Old Style (Kam use hota hai)
say_bye = lambda { puts "Bye!" }

# New Style (Isse "Stabby Lambda" bolte hain -> )
# Yehi use karna hamesha!
say_hello = -> { puts "Hello!" }

say_hello.call 
# Output: Hello!

# difference between lambda and proc
# 1.number of argument
# --- PROC (Chill) ---
my_proc = Proc.new { |x, y| puts "X: #{x}, Y: #{y}" }
my_proc.call(10) 
# Output: X: 10, Y:      (Y ko nil maan liya, error nahi diya)

# --- LAMBDA (Strict) ---
# my_lambda = -> (x, y) { puts "X: #{x}, Y: #{y}" }
# my_lambda.call(10)
# Output: 💣 ArgumentError: wrong number of arguments (given 1, expected 2)


puts "\n\n"
# 2.the return behaviour
# Lambda ka return: Lambda bolta hai: "Boss, mera kaam khatam, main value return kar raha hu, ab aap aage ka kaam karo." (Method continue rehta hai).

# Proc ka return: Proc bolta hai: "Bhaad me jaye sab kuch! Main return kar raha hu aur main pure method ko bhi apne saath leke jaunga!" (Method wahi STOP ho jata hai).

def check_lambda
  my_lambda = -> { return "Lambda Finished" }
  
  puts "1. Start"
  result = my_lambda.call # Lambda chala aur wapas aaya
  puts "2. End"           # Ye line CHALEGI
end

check_lambda
# Output:
# 1. Start
# 2. End

def check_proc
  my_proc = Proc.new { return "Proc Finished" }
  puts "1. Start"
  my_proc.call  # Proc yahan se return karega...
  # ...aur seedha method se BAHAR kood jayega!
  puts "2. End" # Ye line KABHI NAHI CHALEGI ❌
end

check_proc
# Output:
# 1. Start
# (Method khatam)

