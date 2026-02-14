class ConversationChannel < ApplicationCable::Channel
  def subscribed
    @conversation = Conversation.find(params[:id])
    reject unless [@conversation.user1_id, @conversation.user2_id].include?(current_user.id)

    stream_for @conversation
  end
end
