class PagesController < ApplicationController
  def home
    @featured_projects = Project.where(featured: true).limit(3)
  end

  def about
    @skills = Skill.all.group_by(&:category)
    @experiences = Experience.order(start_date: :desc)
  end

  def contact
  end
end
