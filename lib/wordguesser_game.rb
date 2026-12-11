class WordGuesserGame
  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/wordguesser_game_spec.rb pass.
  attr_reader :word, :guesses, :wrong_guesses

  # Get a word from remote "random word" service

  def initialize(word)
    @word = word
    @guesses = ''
    @wrong_guesses = ''
  end

  # You can test it by installing irb via $ gem install irb
  # and then running $ irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> WordGuesserGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('https://randomword.saasbook.info/RandomWord.txt')
    Net::HTTP.get(uri)
  end

  def guess(letter)
    letter = letter.to_s.downcase

    # invalid
    if !letter.match?(/\A[a-z]\z/)
      raise ArgumentError
    end

    # repeats
    if @guesses.include?(letter) or @wrong_guesses.include?(letter)
      return false
    end

    # wrong
    if !@word.downcase.include?(letter)
      @wrong_guesses << letter
    else

    # correct
      @guesses << letter
    end
    true
  end

  def word_with_guesses
    result = ''

    @word.each_char do |letter|
      if @guesses.include?(letter.downcase)
        result << letter
      else
        result << '-'
      end
    end

    result
  end

  def check_win_or_lose
    if word_with_guesses == @word
      return :win
    end

    if @wrong_guesses.length >= 7
      return :lose
    end

    :play
  end

end
