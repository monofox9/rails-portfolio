class Admin::DashboardController < Admin::BaseController
  layout "admin"
  def index
    @projects_count = Project.count
    @skills_count = Skill.count
    @experiences_acount = Experience.count
  end
end
