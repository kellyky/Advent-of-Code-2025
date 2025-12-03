require 'minitest/autorun'
require_relative 'password'

class PasswordTest < Minitest::Test

  describe 'decode' do
    def reset
      Password.class_variable_set(:@@dial, 50)
      Password.class_variable_set(:@@times_pointed_at_zero, 0)
    end

    before { reset }

    describe 'using sample puzzle input' do

      it 'must return 3' do
        rotations = File.readlines 'rotations_sample.txt', chomp: true
        actual    = Password.decode(rotations)
        expected  = 3

        _(actual).must_equal expected
      end

    end

    describe 'using actual input' do
      it 'must return something' do
        rotations = File.readlines 'rotations.txt', chomp: true
        actual    = Password.decode(rotations)
        expected  = 1158

        _(actual).must_equal expected
      end

    end

  end

end
