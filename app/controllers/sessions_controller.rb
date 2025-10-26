class SessionsController < ApplicationController
  skip_before_action :authenticate_user
  def new
  end

  def create
    credential = Credential.find_by(context: "email", identifier: params[:email].downcase.strip)

    if credential&.authenticate_challenge params[:password].strip
      session[:user_id] = credential.person.id
      redirect_to organizations_path, turbo: false
    else
      flash.now[:alert] = "Invalid email or password."
      redirect_to sign_in_path
    end
  end

  def destroy
    session.delete :user_id
    redirect_to sign_in_path
  end
end
