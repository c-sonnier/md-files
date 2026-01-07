class ApplicationController < ActionController::Base
  include Authentication
  include SubdomainHelper
  include Pagy::Method

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private

  # Preload current user's stars for a collection of files to avoid N+1 queries
  def preload_user_stars(*file_collections)
    return unless current_user

    file_ids = file_collections.flatten.compact.map(&:id)
    return if file_ids.empty?

    @user_stars = current_user.stars.where(md_file_id: file_ids).index_by(&:md_file_id)
  end
  helper_method :user_star_for

  # Helper method to get the user's star for a file (used in views)
  # Falls back to query if stars weren't preloaded (e.g., single file views)
  def user_star_for(md_file)
    return nil unless current_user

    if @user_stars
      @user_stars[md_file.id]
    else
      current_user.stars.find_by(md_file_id: md_file.id)
    end
  end
end
