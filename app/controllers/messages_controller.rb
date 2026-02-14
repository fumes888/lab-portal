class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    conversation = Conversation.find(params[:message][:conversation_id])
    unless [conversation.user1_id, conversation.user2_id].include?(current_user.id)
      return redirect_to root_path, alert: "Not allowed"
    end

    message = conversation.messages.create!(
      user: current_user,
      body: params[:message][:body]
    )
    
    other = conversation.other_user(current_user)
    other.notifications.create!(
    message: "New message from #{current_user.email}")


    redirect_to conversation_path(conversation)
  end
end
