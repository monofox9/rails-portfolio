class ApplicationController < ActionController::Base
  include Authentication
  allow_browser versions: :modern

  # Make authentication methods available to views
  helper_method :authenticated?, :current_user

  private

  def current_user
    Current.user
  end
end
