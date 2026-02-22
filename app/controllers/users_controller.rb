class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @created_events = @user.created_events
    @upcoming_attended = @user.upcoming_events
    @past_attended = @user.past_events
  end
end
