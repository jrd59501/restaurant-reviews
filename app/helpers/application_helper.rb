module ApplicationHelper
  # Shows stars visually, but screen readers hear "4.5 out of 5 stars"
  def stars(rating)
    full = rating.round
    symbols = ("★" * full) + ("☆" * (5 - full))
    content_tag(:span, symbols, role: "img", "aria-label": "#{rating} out of 5 stars")
  end
end
