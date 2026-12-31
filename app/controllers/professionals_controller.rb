class ProfessionalsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @professionals = User.professional.active.includes(photo_attachment: :blob)

    if params[:query].present?
      @professionals = @professionals.where("users.name ILIKE ?", "%#{params[:query]}%")
    end

    if params[:approach].present?
      @professionals = @professionals.where("users.approaches ILIKE ?", "%#{params[:approach]}%")
    end
  end

  def show
    @professional = User.professional.active.find(params[:id])
    @free_hours = @professional.free_hours
    @days = @free_hours.keys
  end
end
