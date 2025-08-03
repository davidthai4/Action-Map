# frozen_string_literal: true

class CampaignFinance < ApplicationRecord
  BASE_URI = 'https://api.propublica.org/campaign-finance/v1/'

  attr_accessor :cycle, :category

  validates :cycle, presence:     true,
                    numericality: { only_integer: true, greater_than_or_equal_to: 2010,
                     less_than_or_equal_to: 2020, even: true }
  validates :category, presence:  true,
                       inclusion: { in: %w[candidate-loan contribution-total debts-owed disbursements-total end-cash
                                           individual-total pac-total receipts-total refund-total] }

  def self.fetch_candidates(cycle, category)
    api_url = "#{BASE_URI}#{cycle}/candidates/leaders/#{category}.json"
    headers = { 'X-API-Key' => Rails.application.credentials[:PROPUBLICA_KEY] }

    response = HTTParty.get(api_url, headers: headers)

    if response.success?
      JSON.parse(response.body)['results']
    else
      # throw error?
      raise StandardError,
            "API request failed with headers: #{headers.inspect}. Status: #{response.code} - #{response.message}"
    end
  end
end
