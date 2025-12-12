require 'minitest/autorun'
require 'minitest/reporters'
require_relative 'trash_compactor'

Minitest::Reporters.use! [
  Minitest::Reporters::MeanTimeReporter.new,
  Minitest::Reporters::SpecReporter.new
]

class TrashCompactorTest < Minitest::Test

  describe 'Part 1' do

    describe 'with sample input' do
      it 'must equal 4277556' do
        skip
        rows = File.readlines 'sample_problems.txt', chomp: true

        actual = TrashCompactor.solve(rows)
        expected = 4277556

        _(actual).must_equal expected
      end
    end

    describe 'with puzzle input' do
      it 'must equal 6725216329103' do
        skip
        rows = File.readlines 'problems.txt', chomp: true

        actual = TrashCompactor.solve(rows)
        expected = 6725216329103

        _(actual).must_equal expected
      end
    end

  end

  describe 'Part 2' do

    describe 'with sample input' do
      it 'must equal 3263827' do
        rows = File.readlines 'sample_problems.txt', chomp: true

        actual = TrashCompactor.solve(rows)
        expected = 3263827

        _(actual).must_equal expected
      end
    end

    describe 'with puzzle input' do
      it 'must equal ???' do
        skip
        rows = File.readlines 'problems.txt', chomp: true

        actual = TrashCompactor.solve(rows)
        expected = 0 # update me

        _(actual).must_equal expected
      end
    end

  end

end
