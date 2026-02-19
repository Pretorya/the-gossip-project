class CommentsController < ApplicationController

  def create
    @gossip = Gossip.find(params[:gossip_id])
    @comment = Comment.new(comment_params)
    @comment.gossip = @gossip
    @comment.user = User.find_by(first_name: "anonymous")

    if @comment.save
      redirect_to gossip_path(@gossip), notice: "Commentaire ajouté"
    else
      redirect_to gossip_path(@gossip), alert: @comment.errors.full_messages.join(", ")
    end
  end

  def edit
    @gossip = Gossip.find(params[:gossip_id])
    @comment = Comment.find(params[:id])
  end

  def update
    @gossip = Gossip.find(params[:gossip_id])
    @comment = Comment.find(params[:id])

    if @comment.update(comment_params)
      redirect_to gossip_path(@gossip), notice: "Commentaire modifié"
    else
      render :edit
    end
  end

  def destroy
    @gossip = Gossip.find(params[:gossip_id])
    @comment = Comment.find(params[:id])
    @comment.destroy
    redirect_to gossip_path(@gossip), notice: "Commentaire supprimé"
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
