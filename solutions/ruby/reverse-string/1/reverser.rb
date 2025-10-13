=begin
Write your code for the 'Reverse String' exercise in this file. Make the tests in
`reverse_string_test.rb` pass.

To get started with TDD, see the `README.md` file in your
`ruby/reverse-string` directory.
=end

module Reverser
  module_function

  def reverse(word)
    reversed_word = []
    (word.length - 1).downto(0) do |i|
      reversed_word << word[i]
    end
    reversed_word.join
  end
end