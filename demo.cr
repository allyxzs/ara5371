# Command-line demo for ARA 5371 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5371"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5371.summary(lang)
puts Ara5371.privacy_note(lang)
puts
puts "== Ideas =="
Ara5371::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5371.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5371.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5371.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5371::Task.new("venue", true), Ara5371::Task.new("cake")]
guests = [Ara5371::Guest.new("Ana", 1, true), Ara5371::Guest.new("Bob", 1)]
moments = [Ara5371::Moment.new("19:00", "arrival"), Ara5371::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5371.tasks_done(tasks)}/#{tasks.size} (#{Ara5371.progress(Ara5371.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5371.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5371.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5371.budget_share(195.5, guests.size)}"
puts Ara5371.retrospective(moments, lang)
puts Ara5371.welcome("Allyson", lang)
