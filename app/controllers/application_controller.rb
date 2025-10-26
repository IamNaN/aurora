class ApplicationController < ActionController::Base
  before_action :set_timezone
  before_action :authenticate_user

  def set_timezone
    Time.zone = "America/Denver"
  end

  def authenticate_user
    redirect_to sign_in_path unless current_user
  end

  def current_user
    @current_user ||= Person.find_by(id: session[:user_id]) if session[:user_id]
  end

  def current_membership
    @current_membership ||= current_user.memberships.find_by(workspace_id: params[:workspace_id]) if current_user
  end

  def current_participation
    @current_participation ||= current_membership.participations.find_by(conversation_id: params[:conversation_id]) if current_membership
  end
end
