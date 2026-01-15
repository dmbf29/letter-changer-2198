require_relative '../encrypt'

# Rspec
# 1. describe -> speficy which method we're testing
# 2. it       -> describes the test in plain english
# 3. expect   -> call the method and compare the result

describe '#encrypt' do
  it 'should return a string when give a string' do
    expect(encrypt('').class).to eq(String)
  end

  it 'should return "X" when given "A"' do
    expect(encrypt('A')).to eq('X')
  end

  it 'should return an ecrypted sentence' do
    expected = encrypt("THE QUICK BROWN FOX JUMPS OVER THE LAZY DOG")
    expect(expected).to eq("QEB NRFZH YOLTK CLU GRJMP LSBO QEB IXWV ALD")
  end

  it 'should return an ecrypted sentence with punctuation' do
    expected = encrypt("THE QUICK, BROWN FOX JUMPS OVER THE LAZY DOG!")
    expect(expected).to eq("QEB NRFZH, YOLTK CLU GRJMP LSBO QEB IXWV ALD!")
  end
end
