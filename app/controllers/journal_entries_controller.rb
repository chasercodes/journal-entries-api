class JournalEntriesController < ApplicationController
  def index
    month = params[:month]
    render json: JournalEntryService.generate(month)
  end
end