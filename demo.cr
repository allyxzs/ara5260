# Command-line demo for ARA 5260 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5260"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5260.summary(lang)
puts Ara5260.privacy_note(lang)
puts
puts "== Ideas =="
Ara5260::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5260.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5260.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5260.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5260::Task.new("venue", true), Ara5260::Task.new("cake")]
guests = [Ara5260::Guest.new("Ana", 1, true), Ara5260::Guest.new("Bob", 1)]
moments = [Ara5260::Moment.new("19:00", "arrival"), Ara5260::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5260.tasks_done(tasks)}/#{tasks.size} (#{Ara5260.progress(Ara5260.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5260.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5260.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5260.budget_share(195.5, guests.size)}"
puts Ara5260.retrospective(moments, lang)
puts Ara5260.welcome("Allyson", lang)
