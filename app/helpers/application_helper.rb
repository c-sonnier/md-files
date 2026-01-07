module ApplicationHelper
  def markdown(text)
    return "" if text.blank?

    renderer = Redcarpet::Render::HTML.new(
      hard_wrap: true,
      safe_links_only: true,
      escape_html: true
    )
    markdown = Redcarpet::Markdown.new(renderer,
      autolink: true,
      fenced_code_blocks: true,
      tables: true,
      strikethrough: true,
      highlight: true,
      superscript: true
    )
    markdown.render(text).html_safe
  end

  def page_title(title = nil)
    base = "md-files.com"
    title.present? ? "#{title} - #{base}" : base
  end
end
