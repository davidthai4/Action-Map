# frozen_string_literal: true

class CampaignFinancesController < ApplicationController
  def index
    # Handle form submission
    if params[:cycle] && params[:category]
      @cycle = params[:cycle]
      @category = params[:category]
      @candidates = CampaignFinance.fetch_candidates(@cycle, @category)
    end
    render 'index'
  end
end
