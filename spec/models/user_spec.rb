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
    @call = User.find_google_user(123)
    @other_call = User.find_github_user(321)
  end

  it 'calls' do
    expect(@call).to be_nil
    expect(@other_call).to be_nil
  end
end
