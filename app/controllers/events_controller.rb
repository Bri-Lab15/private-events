class EventsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_event, only: %i[show edit update destroy]
  before_action :authorize_creator!, only: %i[edit update destroy]

  def index
    @upcoming_events = Event.public_events.upcoming
    @past_events = Event.public_events.past
  end

  def show
    if @event.private? && !@event.invited?(current_user) && @event.creator != current_user
      redirect_to root_path, alert: "Not authorized"
    end
  end

  def new
    @event = current_user.created_events.build
  end

  def create
    @event = current_user.created_events.build(event_params)
    if @event.save
      redirect_to @event
    else
      render :new
    end
  end

  def edit; end

  def update
    if @event.update(event_params)
      redirect_to @event
    else
      render :edit
    end
  end

  def destroy
    @event.destroy
    redirect_to root_path
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def authorize_creator!
    redirect_to root_path unless @event.creator == current_user
  end

  def event_params
    params.require(:event)
          .permit(:title, :description, :location, :date, :private)
  end
end
