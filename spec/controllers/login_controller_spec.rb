# frozen_string_literal: true

require 'rails_helper'
require './app/controllers/login_controller'

describe 'Event_Controller' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @class = LoginController
  end

  it 'calls' do
    expect(@class).to eq(LoginController)
    expect(@class).not_to be_nil
  end
end
