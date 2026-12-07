# frozen_string_literal: true

# Give jekyll-seo-tag a page summary after jekyll-archives creates its pages.
Jekyll::Hooks.register :site, :pre_render do |site, _payload|
  site.pages.grep(Jekyll::Archives::Archive).each do |archive|
    next unless %w[category tag].include?(archive.type)

    sample = archive.posts.max_by(&:date)
    next unless sample

    archive.data["description"] ||= "Browse Subodh Patil's #{archive.type} archive for #{archive.title}, including “#{sample.data['title']}”."
  end
end
