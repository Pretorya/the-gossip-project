class LandingController < ApplicationController
  def landing
    @prenom = params[:prenom]
    @gossips = Gossip.includes(:user).all
  end
end
