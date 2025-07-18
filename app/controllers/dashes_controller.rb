class DashesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_dash, only: %i[ show ]
  layout 'main'

  # GET /dashes/1 or /dashes/1.json
  def show
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_dash
      @dash = Dash.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def dash_params
      params.expect(dash: [ :company_id ])
    end
end
