class ProfessionalsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]

  def index
    @professionals = Professional.active.includes(photo_attachment: :blob, availabilities: [], appointments_as_professional: [])

    if params[:query].present?
      @professionals = @professionals.where("lower(users.name) LIKE lower(?)", "%#{params[:query]}%")
    end

    if params[:approach].present?
      @professionals = @professionals.where("lower(users.approaches) LIKE lower(?)", "%#{params[:approach]}%")
    end
  end

  def show
    @professional = Professional.active.find(params[:id])
    @free_hours = @professional.free_hours
    @days = @free_hours.keys
  end
end
