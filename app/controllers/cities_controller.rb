class CitiesController < ApplicationController
  def show
    @city = City.find(params[:id])
    @gossips = @city.users.includes(:gossips).flat_map(&:gossips)
  end
end
