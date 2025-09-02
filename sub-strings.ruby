dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(string, dictionary)
  #create an empty hash for the result
  result = Hash.new(0)
  #create an empty array for the user input
  input = []
  #split out separate words in the input and push them into an array
  input += (string.downcase.split(" "))
  
  #compare the input array and the dictionary 
  dictionary.each do |value| 
    input.each do |word|
      if word.include?(value)
        result[value] +=1
      end
    end
  end
  result
end

puts substrings('below', dictionary)
puts substrings("Howdy partner, sit down! How's it going?", dictionary)