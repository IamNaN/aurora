module ApplicationHelper
  def time_ago_in_words_with_seconds(time)
    return "just now" if time > Time.now

    seconds = (Time.now - time).to_i
    minutes = seconds / 60
    hours = minutes / 60
    days = hours / 24

    if seconds < 60
      "#{seconds}s ago"
    elsif minutes < 60
      "#{minutes}m ago"
    elsif hours < 24
      "#{hours}h ago"
    else
      "#{days}d ago"
    end
  end
end
