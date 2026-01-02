class Admin::ExperiencesController < Admin::BaseController
  before_action :set_experience, only: [ :edit, :update, :destroy ]

  def index
    @experiences = Experience.all.order(start_date: :desc)
  end

  def new
    @experience = Experience.new
  end

  def create
    @experience = Experience.new(experience_params)

    if @experience.save
      redirect_to admin_experiences_path, notice: "Experience was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @experience.update(experience_params)
      redirect_to admin_experiences_path, notice: "Experience was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @experience.destroy
    redirect_to admin_experiences_path, notice: "Experience was successfully deleted."
  end

  private

  def set_experience
    @experience = Experience.find(params[:id])
  end

  def experience_params
    params.require(:experience).permit(:title, :company, :start_date, :end_date, :description, :current)
  end
end
