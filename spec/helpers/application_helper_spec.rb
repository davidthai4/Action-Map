# frozen_string_literal: true

require 'rails_helper'
require './app/helpers/application_helper.rb/'

describe 'Campaign_Finance' do
  around do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end

  before do
    @method_call = ApplicationHelper.nav_items
    @state_call = ApplicationHelper.state_symbols_by_name
    @ids_call = ApplicationHelper.state_ids_by_name
  end

  it 'calls' do
    expect(@method_call).not_to be_nil
    expect(@state_call).not_to be_nil
    expect(@ids_call).not_to be_nil
  end
end
