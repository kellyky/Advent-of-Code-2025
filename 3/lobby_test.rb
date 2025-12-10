require 'minitest/autorun'
require 'minitest/reporters'
require_relative 'lobby'

# Minitest::Reporters.use! [
#   Minitest::Reporters::MeanTimeReporter.new,
#   Minitest::Reporters::SpecReporter.new
# ]

class LobbyTest < Minitest::Test

  # Find the maximum joltage possible from each bacnk
  # Return the total output joltage

  describe 'Part 1: Lobby.total' do
    describe 'using sample input' do

      it 'must return 357' do
        banks = [
          '987654321111111',
          '811111111111119',
          '234234234234278',
          '818181911112111'
        ]
        actual = Lobby.total(banks)
        expected = 357

        _(actual).must_equal expected
      end
    end

    describe 'using puzzle input' do
      it 'must return ??? (17092)' do
        banks = File.readlines('./banks.txt', chomp: true)
        actual = Lobby.total(banks)
        expected = 17092

        _(actual).must_equal expected
      end
    end
  end
end

