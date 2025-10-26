class MessagesController < ApplicationController
  def index
    @messages = conversation.messages.includes(:participation).order(created_at: :desc).offset(0).limit(5).reverse
    @message = conversation.messages.new
  end
  def new
    @message = current_user.messages.new
    @conversation = conversation
    if @conversation.nil?
      redirect_to conversations_path, alert: "Conversation not found."
      nil
    end
  end
  def create
    current_participation.messages.create! message_params.merge(conversation_id: conversation.id)
    render json: {}, status: :no_content
  end

  private

  def message_params
    @message_params ||= params.require(:message).permit(:content, :organization_id, :workspace_id, :conversation_id)
  end

  # Performance note: These instance variables make separate queries for each method call.
  def organization
    @organization ||= current_user.organizations.find_by(id: params[:organization_id])
  end

  def workspace
    @workspace ||= current_user.workspaces.find_by(id: params[:workspace_id])
  end

  def conversation
    @conversation ||= current_user.conversations.find_by(id: params[:conversation_id])
  end
end
