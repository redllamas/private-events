class AttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event

  def create
    current_user.attendances.create!(event: @event)
    redirect_to @event, notice: "You are now attending."
  end

  def destroy
    attendance = current_user.attendances.find_by!(event: @event)
    attendance.destroy
    redirect_to @event, notice: "Attendance canceled."
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end
