class AttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    event = Event.find(params[:event_id])
    event.attendees << current_user unless event.attendees.include?(current_user)
    redirect_to event
  end

  def destroy
    attendance = Attendance.find(params[:id])
    attendance.destroy if attendance.attendee == current_user
    redirect_to root_path
  end
end
