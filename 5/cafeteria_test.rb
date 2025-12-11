require 'minitest/autorun'
require 'minitest/reporters'
require_relative 'cafeteria'

# Minitest::Reporters.use! [
#   Minitest::Reporters::MeanTimeReporter.new,
#   Minitest::Reporters::SpecReporter.new
# ]

class CafeteriaTest < Minitest::Test
  describe 'Part 1' do
    describe 'fresh ingredients count' do
      it 'sample input: must equal 3' do
        ingredients = ["3-5", "10-14", "16-20", "12-18", "", "1", "5", "8", "11", "17", "32"]

        expected = 3
        actual = Cafeteria.part_one_fresh_count(ingredients)

        _(actual).must_equal expected
      end

      it 'puzzle input: must equal 517' do
        ingredients = File.readlines 'ingredients.txt', chomp: true

        expected = 517
        actual = Cafeteria.part_one_fresh_count(ingredients)

        _(actual).must_equal expected
      end
    end
  end

  describe 'Part 2' do
    describe 'fresh ingredients count' do
      it 'sample input: must equal 14' do
        ingredients = ["3-5", "10-14", "16-20", "12-18", "", "1", "5", "8", "11", "17", "32"]

        expected = 14
        actual = Cafeteria.part_two_fresh_count(ingredients)

        _(actual).must_equal expected
      end


    end
  end
end

