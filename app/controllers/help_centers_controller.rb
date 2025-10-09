class HelpCentersController < ApplicationController
  before_action :set_help_center, only: %i[ show edit update destroy ]

  def index
    @help_centers = HelpCenter.all
    @markers = @help_centers.geocoded.map do |center|
    {
      lat: center.latitude,
      lng: center.longitude
    }
end
  end

  def show
    @markers = [ {
      lat: @help_center.latitude,
      lng: @help_center.longitude
    } ]
  end

  def new
    @help_center = HelpCenter.new
  end

  def edit
  end

  def create
    @help_center = HelpCenter.new(help_center_params)

    respond_to do |format|
      if @help_center.save
        format.html { redirect_to help_center_url(@help_center), notice: "Help center was successfully created." }
        format.json { render :show, status: :created, location: @help_center }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @help_center.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @help_center.update(help_center_params)
        format.html { redirect_to help_center_url(@help_center), notice: "Help center was successfully updated." }
        format.json { render :show, status: :ok, location: @help_center }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @help_center.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @help_center.destroy!

    respond_to do |format|
      format.html { redirect_to help_centers_url, notice: "Help center was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    def set_help_center
      @help_center = HelpCenter.find(params[:id])
    end

    def help_center_params
      params.require(:help_center).permit(:name, :address, :phone, :religious_association, :opening_hours, :help_types, :contact_name, :description, :latitude, :longitude)
    end
end
