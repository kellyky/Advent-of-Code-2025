require 'minitest/autorun'
require 'minitest/reporters'
require_relative 'gift_shop'

Minitest::Reporters.use! [
  Minitest::Reporters::MeanTimeReporter.new,
  Minitest::Reporters::SpecReporter.new
]

class GiftShopTest < Minitest::Test
  def skip; end

  describe 'Part 1: Sum of invalid IDs' do
    # invalid id for part 1 is any id comprised only of a sequence repeated twice
    describe 'using sample IDs' do
      it 'invalid ids must sum 1227775554' do
        skip
        id_ranges = File.read 'id_ranges_sample.txt', chomp: true
        expected = 1227775554
        actual   = GiftShop.sum(id_ranges)

        _(actual).must_equal expected
      end
    end

    # it works but it's slow!
    describe 'using puzzle IDs' do
      it 'invalid ids must sum 30608905813' do
        skip
        id_ranges = File.read 'id_ranges.txt', chomp: true
        expected = 30608905813
        actual   = GiftShop.sum(id_ranges)

        _(actual).must_equal expected
      end
    end
  end

  describe 'Part 2' do
      # invalidid for part 2 is any ID comprised only of a sequence that repeats 2 or more times
    describe 'repeats?' do
      describe '11' do
        it 'should be true' do
          skip
          id_range  = '11-22'
          gift_shop = GiftShop.new(id_range)
          number = '11'
          actual = gift_shop.send(:repeats?, number)

          _(actual).must_equal true
        end
      end

      describe '12341234' do
        it 'should be true' do
          skip
          id_range  = '12341230-123412349'
          gift_shop = GiftShop.new(id_range)
          number = '12341234'
          actual = gift_shop.send(:repeats?, number)

          _(actual).must_equal true
        end
      end

      describe '123123123' do
        it 'should be true' do
          skip
          id_range  = '123123000-123124000'
          gift_shop = GiftShop.new(id_range)
          number = '123123123'
          actual = gift_shop.send :repeats?, number

          _(actual).must_equal true
        end
      end

      describe '1212121212' do
        it 'should be true' do
          skip
          id_range  = '1200000000-1222000000'
          gift_shop = GiftShop.new(id_range)
          number = '1212121212'
          actual = gift_shop.send :repeats?, number

          _(actual).must_equal true
        end
      end

      describe '1111111' do
        it 'should be true' do
          skip
          id_range  = '1111110-1111113'
          gift_shop = GiftShop.new(id_range)
          number = '1111111'
          actual = gift_shop.send(:repeats?, number)

          _(actual).must_equal true
        end
      end

      describe '1698528' do
        it 'should be false' do
          skip
          id_range  = '1111110-1111113'
          gift_shop = GiftShop.new(id_range)
          number = '1698528'
          actual = gift_shop.send :repeats?, number

          _(actual).must_equal false
        end
      end
    end

    describe 'Sum of invalid IDs' do
      describe 'using sample IDs' do
        it 'invalid ids must sum 4174379265' do
          skip
          id_ranges = File.read 'id_ranges_sample.txt', chomp: true
          expected = 4174379265
          actual   = GiftShop.sum(id_ranges)

          _(actual).must_equal expected
        end
      end

      # Test passes but takes 121.558642 seconds
      describe 'using puzzle IDs' do
        it 'invalid ids must sum ___' do
          id_ranges = File.read 'id_ranges.txt', chomp: true
          expected = 31898925685
          actual   = GiftShop.sum(id_ranges)

          _(actual).must_equal expected
        end
      end
    end
  end
end

