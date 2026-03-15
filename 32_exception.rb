
#Types of errors like RuntimeError,StandardError,NoMethodError,IOError,TypeError,ArgumentError,ZeroDivisionError

# Jab koi gadbad hoti hai, toh Ruby normally CRASH ho jata hai (Program band). Exception Handling humein crash hone se bachata hai aur program ko "Gracefully" continue karne deta hai.

# Hum "Risky Code" ko begin block me dalte hain. Agar wahan kuch phata, toh
# program crash nahi hoga, balki control seedha rescue block ke paas jayega.

# Sirf rescue likhna "General Ward" jaisa hai (sabko ek hi treatment). Accha coder hamesha specific bimari pakadta hai.
# Tujhe batana chahiye ki kaunsa error pakadna hai.
# begin
#   # code...
# rescue ZeroDivisionError
#   puts "Maths error hua hai!"
# rescue TypeError
#   puts "String aur Number ko add mat karo bhai!"
# rescue
#   puts "Pata nahi kya hua, par kuch toh gadbad hai." # Default fallback
# end

puts "\n\n 1. Calculation shuru"

begin
  # --- DANGER ZONE ---
  result = 10 / 0 
  puts "Result is #{result}" # Ye skip ho jayega
rescue
  # --- SAFETY NET ---
  puts "Arre bhai! 0 se divide nahi kar sakte!"
end
puts "2. Calculation khatam" # AB YE CHALEGA!

# The ensure block (Jo hamesha chalega) 🧹
# Ye block bahut zaroori hai. Chahe error aaye, chahe na aaye, ensure block hamesha chalta hai.
file = nil
begin
  file = File.open("data.txt")
  puts "File khul gayi!"
  # Maan le yahan error aa gaya (file corrupted hai)
  raise "Oops!" 
rescue
  puts "Error handle kar liya."
ensure
  puts "Checking if file needs closing..."
  file.close if file # Ye line CHALEGI hi CHALEGI
end


# raise keyword (Khud panga lena) 🙋‍♂️
# Kabhi-kabhi humein jaan-bujh kar error create karna padta hai. Jaise agar user ne Age -5
# dali. Computer ke liye -5 valid number hai, par logic ke hisaab se galat hai.
# Tab hum raise use karte hain (Error fekna).
def verify_age(age)
  if age < 0
    # Hum Ruby ko bol rahe hain: "Bhai error fek!"
    raise ArgumentError, "Age negative nahi ho sakti!"
  end
  puts "Age verify ho gayi: #{age}"
end

begin
  verify_age(-5)
rescue ArgumentError => e # Error ko 'e' variable me pakda
  puts "Pakda gaya: #{e.message}"
end
