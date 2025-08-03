# frozen_string_literal: true

require 'rspec'
require 'rails_helper'
require './app/models/representative.rb/'

# Was initially a characterization test for Task 1.1, made changes
# to it according to method changes in Task 1.2 to continue
# passing test and to stub test newer methods

# For some reason rubocop hates stubbing API calls and you have
# to use a verified double (instance_double) with a valid
# existing class rather than stubbed API or else rubocop
# will throw an error when running it, so I created
# dummy classes and used doubles for them to stub
# method responses

class FakeInfo
  def officials; end

  def offices; end
end

class FakeOffice
  def official_indices; end

  def name; end

  def division_id; end
end

class FakeOfficial
  def name; end

  def party; end

  def address; end

  def photo_url; end
end

class FakeIndices
  def include?(input); end
end

class FakeAddress
  def line1; end

  def line2; end

  def line3; end

  def city; end

  def state; end

  def zip; end
end

describe 'Representative' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    # Set up sample officials for officials method.
    @sample_address = instance_double(FakeAddress, line1: 'line1', line2: 'line2', line3: 'line3',
    city: 'Berkeley', state: 'CA', zip: 94_720)
    @sample_officials = [instance_double(FakeOfficial, name: 'sample person',
    party: 'sample party', address: [@sample_address], photo_url: 'fakeurl')]

    # Set up sample offices for offices method.
    @sample_office = instance_double(FakeOffice)
    @sample_indices_include = instance_double(FakeIndices, include?: true)
    allow(@sample_office).to receive(:official_indices) { @sample_indices_include }
    allow(@sample_office).to receive(:name).and_return('sample name')
    allow(@sample_office).to receive(:division_id).and_return(169)

    # Offices takes in something that responds to each.
    @all_offices = [@sample_office]

    # Parameter containing stubbed methods & instance variables.
    @sample_info = instance_double(FakeInfo)
    allow(@sample_info).to receive(:officials) { @sample_officials }
    allow(@sample_info).to receive(:offices) { @all_offices }
    @method_call = Representative.civic_api_to_representative_params(@sample_info)
  end

  it 'passing info' do
    expect(@method_call.length).to eq(1)
    # Size should not change after duplicate calls.
    size = Representative.count
    # Call to function should still return item.
    expect(Representative.civic_api_to_representative_params(@sample_info).length).to eq(1)
    # However, database size should NOT change.
    expect(Representative.count).to eq(size)
  end
end
