class HomeController < ApplicationController
  def index
    @prospects = ProspectStore.ranked
  end
end
