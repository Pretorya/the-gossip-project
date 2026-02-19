class GossipsController < ApplicationController
  def show
    @gossip = Gossip.find(params[:id])
    @author = @gossip.user
  end

  def new
    @gossip = Gossip.new
  end

  def create

    @gossip = current_user.gossips.new(gossip_params)

    if @gossip.save
      flash[:success] = "Ton potin a bien été publié !"
      redirect_to gossip_path(@gossip)
    else
    flash.now[:error] = "Oups ! Vérifie ton formulaire, il y a des erreurs."
    render :new
    end
  end

  def edit
    @gossip = Gossip.find(params[:id])
  end

  def update
    @gossip = Gossip.find(params[:id])
    if @gossip.update(gossip_params)
      redirect_to gossip_path(@gossip)
    else
       puts @gossip.errors.full_messages
      render :edit
    end

  end

  def destroy
    @gossip = Gossip.find(params[:id])
    if @gossip.destroy
      redirect_to gossips_path, notice: "Potin supprimé avec succès"
    else
      redirect_to gossip_path(@gossip), alert: "Impossible de supprimer le potin"
    end
  end

  def index
    @gossip = Gossip.all
    @gossips = Gossip.includes(:comments)
  end

private

def gossip_params
  params.require(:gossip).permit(:title, :content)
end

end
