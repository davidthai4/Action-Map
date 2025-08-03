# frozen_string_literal: true

require 'rails_helper'
require './app/models/news_item.rb/'

describe 'Event' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @call = NewsItem.find_for(123)
  end

  it 'calls' do
    expect(@call).to be_nil
  end
end
