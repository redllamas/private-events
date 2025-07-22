# app/controllers/events_controller.rb
class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event,       only: %i[show edit update destroy]
  before_action :authorize_user!, only: %i[edit update destroy]

  def index
    @events = Event.upcoming.order(date: :asc)
    @past_events = Event.past.order(date: :desc)
    @organized_events = current_user.organized_events.order(date: :asc)
    @attended_events  = current_user.attended_events.order(date: :asc)
  end

  def show; end

  def new
    @event = current_user.organized_events.build
  end

  def create
    @event = current_user.organized_events.build(event_params)
    if @event.save
      redirect_to @event, notice: "Event created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted."
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def authorize_user!
    redirect_to events_path, alert: "Not authorized." unless @event.creator == current_user
  end

  def event_params
    params.require(:event)
          .permit(:name, :description, :location, :date, :creator)
  end
end
