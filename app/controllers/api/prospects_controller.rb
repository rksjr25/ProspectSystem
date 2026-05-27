module Api
  class ProspectsController < ApplicationController
    protect_from_forgery with: :null_session

    def index
      render json: ProspectStore.ranked
    end

    def show
      prospect = ProspectStore.find(params[:id])

      if prospect
        render json: prospect
      else
        render json: { error: "Prospect not found" }, status: :not_found
      end
    end

    def create
      prospect = ProspectStore.add(prospect_params.to_h.symbolize_keys)

      render json: prospect, status: :created
    end

    private

    def prospect_params
      params.require(:prospect).permit(
        :first_name,
        :last_name,
        :school,
        :position,
        :description,
        :strengths,
        :weaknesses,
        :grade,
        :red_star
      )
    end
  end
end
