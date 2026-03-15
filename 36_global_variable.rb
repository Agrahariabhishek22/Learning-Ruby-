# Global Variables ($) - "Gaon ka Loudspeaker" 📢
# Syntax: $variable_name (Dollar sign)

# Ye Ruby ka sabse Badnaam variable hai. Global variable code me kahin bhi access ho sakta hai.
# Class ke andar, method ke andar, doosri file me... KAHIN BHI.

# Analogy: Ye gaon ke beech me laga wo loudspeaker hai jisme koi bhi kuch bhi bol sakta hai.
#  Agar kisi ne galti se wahan "Gana" baja diya, toh pure gaon (pure code) ko sunna padega.

# Kyun nahi use karna chahiye? Soch tu 10,000 line ka code likh raha hai. Tune $user banaya.
# Tere dost ne bhi galti se $user bana diya. Dono ka code takrayega aur pura system crash ho 
# jayega. Debug karna namumkin ho jata hai.
# Isliye Ruby developers bolte hain: "Global variables are Evil." 😈


$company_name = "TATA" # Ye Global hai

class Employee
  def show_company
    # Main class ke andar baitha hu, par mujhe $ access hai
    puts "Main #{$company_name} me kaam karta hu."
  end
end

emp = Employee.new
emp.show_company 
# Output: Main TATA me kaam karta hu.

# --- DANGER ZONE ⚠️ ---
# Kisi ne galti se code ke kisi aur kone me ye change kar diya
$company_name = "Facebook"

emp.show_company
# Output: Main Facebook me kaam karta hu. (Bina bataye change ho gaya!)