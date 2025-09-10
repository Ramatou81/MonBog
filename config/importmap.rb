
# config/importmap.rb
pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"



pin "application"
# pin "controllers"  ← supprime ceci si tu n'as pas installé Stimulus
pin "@rails/ujs", to: "@rails--ujs.js" # @7.1.3
