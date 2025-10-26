class OrganizationsController < ApplicationController
  # layout "cards", only: [:index]
  def show
    organization
    @workspaces = current_user.workspaces.where(organization_id: organization.id)
  end

  def index
    organizations
  end

  private

  def organization
    @organization ||= current_user.organizations.find_by(id: params[:id])
  end

  def organizations
    @organizations ||= current_user.organizations.distinct
  end
end
