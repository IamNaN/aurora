class ConversationsController < ApplicationController
  def index
    organization
    conversations
  end

  def show
    membership
    organization
    conversation
  end

  private

  def organization
    @organization ||= current_user.organizations.find_by(id: params[:organization_id])
  end

  def workspace
    @workspace ||= current_user.workspaces.find_by(id: params[:workspace_id])
  end

  def conversations
    @conversations ||= current_user.conversations.merge(workspace.conversations).or(workspace.conversations._public).distinct
  end

  def conversation
    @conversation ||= conversations.find_by(id: params[:id])
  end

  def membership
    @membership ||= current_user.memberships.find_or_initialize_by(workspace_id: conversation.workspace_id)
  end
end
