class HomeController < ApplicationController
  def index
    @categories = Category.ordered
    @recent_files = MdFile.includes(:user, :category).recent.limit(10)
    @popular_files = MdFile.includes(:user, :category).popular.limit(10)
    preload_user_stars(@recent_files, @popular_files)
  end
end
