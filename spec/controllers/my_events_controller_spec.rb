# frozen_string_literal: true

require 'rails_helper'
require './app/controllers/events_controller'

describe 'My_Events_Controller' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @class = MyNewsItemsController
  end

  it 'calls' do
    expect(@class).to eq(MyNewsItemsController)
    expect(@class).not_to be_nil
  end
end
