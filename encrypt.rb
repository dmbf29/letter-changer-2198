ALPHABET = ("A".."Z").to_a

def encrypt(text)
  # put the alphabet in an array
  # split text into letters
  # iterate over the letters using .map /store in variable
  text.chars.map do |character|
    index = ALPHABET.index(character)
    index ? ALPHABET[index - 3] : character
  end.join
  # get the index of E
  # -3 from the index and get the new letter
  # if no index, keep the original character
  # join a map array into string
end
