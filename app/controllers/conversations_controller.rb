class ConversationsController < ApplicationController
  before_action :authenticate_user!

  def create
    other = User.find(params[:user_id])
    convo = Conversation.between(current_user, other).first

    convo ||= Conversation.create!(user1: current_user, user2: other)

    redirect_to conversation_path(convo)
  end

  def show
    @conversation = Conversation.find(params[:id])
    unless [@conversation.user1_id, @conversation.user2_id].include?(current_user.id)
      return redirect_to root_path, alert: "Not allowed"
    end

    @messages = @conversation.messages.includes(:user).order(:created_at)
    @message = Message.new
  end
end
