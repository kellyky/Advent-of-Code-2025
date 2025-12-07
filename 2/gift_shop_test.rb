require 'minitest/autorun'
require 'minitest/reporters'
require_relative 'gift_shop'

Minitest::Reporters.use! [
  Minitest::Reporters::MeanTimeReporter.new,
  Minitest::Reporters::SpecReporter.new
]

class GiftShopTest < Minitest::Test
  describe 'Part 1: Sum of invalid IDs' do
    # invalid id for part 1 is any id comprised only of a sequence repeated twice
    describe 'using sample IDs' do
      it 'invalid ids must sum 1227775554' do
        id_ranges = File.read 'id_ranges_sample.txt', chomp: true
        expected = 1227775554
        actual   = GiftShop.sum(id_ranges)

        _(actual).must_equal expected
      end
    end

    # it works but it's slow!
    describe 'using puzzle IDs' do
      it 'invalid ids must sum 30608905813' do
        id_ranges = File.read 'id_ranges.txt', chomp: true
        expected = 30608905813
        actual   = GiftShop.sum(id_ranges)

        _(actual).must_equal expected
      end
    end
  end
end

