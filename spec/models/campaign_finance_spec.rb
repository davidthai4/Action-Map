# frozen_string_literal: true

require 'rails_helper'
require './app/models/campaign_finance.rb/'

describe 'Campaign_Finance' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @method_call = CampaignFinance.fetch_candidates(1, '2')
  end

  it 'calls' do
    expect(@method_call).to be_nil
  end
end
