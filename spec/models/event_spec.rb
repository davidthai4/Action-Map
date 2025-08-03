# frozen_string_literal: true

require 'rails_helper'
require './app/models/event.rb/'

describe 'Event' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @class = Event
  end

  it 'calls' do
    expect(@class).to eq(Event)
    expect(@class).not_to be_nil
  end
end
