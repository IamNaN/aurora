class WorkspacesController < ApplicationController
  def index
    workspaces
  end

  def show
    workspace
    organization
    conversations
  end

  private

  def organization
    @organization ||= current_user.organizations.find_by(id: params[:organization_id])
  end

  def workspace
    @workspace ||= current_user.workspaces.find_by(id: params[:id])
  end

  def workspaces
    return @workspaces if defined?(@workspaces)

    @workspaces = current_user.workspaces.merge organization.workspaces
  end

  def conversations
    return @conversations if defined?(@conversations)

    @conversations = current_user.conversations
    # @conversations = @conversations.merge workspace.conversations
    # @conversations = @conversations.or(workspace.conversations._public).distinct
  end
end
