class ProspectsController < ApplicationController
  POSITION_OPTIONS = [ "QB", "RB", "WR", "TE", "T", "G", "C", "IDL", "DE", "LB", "DB", "S", "K", "P" ].freeze

  def index
    @prospects = ProspectStore.ranked

    if params[:search].present?
      search = params[:search].downcase

      @prospects = @prospects.select do |prospect|
        prospect.full_name.downcase.include?(search)
      end
    end

    if params[:position].present?
      @prospects = @prospects.select do |prospect|
        prospect.position == params[:position]
      end
    end

    if params[:red_star] == "true"
      @prospects = @prospects.select(&:red_star)
    end

    respond_to do |format|
      format.html

      format.csv do
        send_data(
          ProspectStore.to_csv(@prospects),
          filename: "prospects-#{Date.today}.csv",
          type: "text/csv"
        )
      end
    end
  end

  def new
    @position_options = POSITION_OPTIONS
    @form_title = "Add a Prospect"
    @form_subtitle = "Create a new prospect profile for the mock store."
    @form_url = prospects_path
    @form_method = :post
    @prospect = empty_prospect
  end

  def create
    ProspectStore.add(prospect_params)

    redirect_to prospects_path
  end

  def edit
    @prospect = ProspectStore.find(params[:id])

    redirect_to prospects_path and return unless @prospect

    @position_options = POSITION_OPTIONS
    @form_title = "Edit Prospect"
    @form_subtitle = "Update this prospect profile."
    @form_url = prospect_path(@prospect.id)
    @form_method = :patch
  end

  def update
    ProspectStore.update(params[:id], prospect_params)

    redirect_to prospects_path
  end

  def destroy
    ProspectStore.delete(params[:id])

    redirect_to prospects_path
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
      :height,
      :weight,
      :red_star
    )
  end

  def empty_prospect
    Prospect.new(
      id: nil,
      first_name: "",
      last_name: "",
      school: "",
      position: "QB",
      description: "",
      strengths: "",
      weaknesses: "",
      grade: 0.0,
      height: 0.0,
      weight: 0.0,
      red_star: false
    )
  end
end
