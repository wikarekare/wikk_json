#!/usr/bin/env rv run ruby

# require_relative '../lib/wikk_json.rb' # Local test version
require 'wikk_json' # gem version
require "minitest/autorun"

class TestWikkConfigurationSave < Minitest::Test
  # Create a config from the base_config
  # Save it to a file
  # Reload the file
  # Test to see if it matches the original base_config
  def setup
    @tm = Time.now
    @date = Date.today
    @dt = DateTime.now

    @source = {
      'zarray' => [ 0, 1, 2, 3, 4, 'string', { 'zhash' => 'value' }, true, false, [ 1 ]],
      'zhash' => { 'this' => 'that', 'And' => 'everything', 'zarray' => [ 0, 1, 2, 3, 4 ] },
      'znumeric' => 1.2,
      'zstring' => 'string',
      'ztrue' => true,
      'zfalse' => false,
      'znil' => nil,
      'ztime' => @tm,
      'zdate' => @date,
      'zdatetime' => @dt
    }
    @reparsed = JSON::parse(@source.to_j)
  end

  def teardown
    # Nothing to do
  end

  def test_array
    assert_equal @source['zarray'], @reparsed['zarray']
  end

  def test_hash
    assert_equal @source['zhash'], @reparsed['zhash']
  end

  def test_numeric
    assert_equal @source['znumeric'], @reparsed['znumeric']
  end

  def test_true
    assert_equal @source['ztrue'], @reparsed['ztrue']
  end

  def test_false
    assert_equal @source['zfalse'], @reparsed['zfalse']
  end

  def test_nil
    assert_nil @source['znil'], @reparsed['znil']
  end

  def test_time
    assert_equal @source['ztime'].to_s, @reparsed['ztime']
  end

  def test_date
    assert_equal @source['zdate'].to_s, @reparsed['zdate']
  end

  def test_datetime
    assert_equal @source['zdatetime'].to_s, @reparsed['zdatetime']
  end
end
