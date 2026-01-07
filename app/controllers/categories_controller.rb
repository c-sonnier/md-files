class CategoriesController < ApplicationController
  def show
    unless current_category
      redirect_to main_domain_url, alert: "Category not found."
      return
    end

    @recent_files = current_category.md_files.includes(:user, :tags).recent.limit(10)
    @popular_files = current_category.md_files.includes(:user, :tags).popular.limit(5)
    preload_user_stars(@recent_files, @popular_files)
  end
end
