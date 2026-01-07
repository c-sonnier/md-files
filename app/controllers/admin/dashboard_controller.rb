module Admin
  class DashboardController < BaseController
    def index
      @total_users = User.count
      @total_files = MdFile.count
      @total_stars = Star.count
      @recent_files = MdFile.includes(:user, :category).order(created_at: :desc).limit(10)
      @recent_users = User.order(created_at: :desc).limit(10)
    end
  end
end
