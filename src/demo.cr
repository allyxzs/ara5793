# Command-line demo for ARA 5793 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5793"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5793.summary(lang)
puts Ara5793.privacy_note(lang)
puts
puts "== Ideas =="
Ara5793::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5793.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5793.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5793.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5793::Task.new("venue", true), Ara5793::Task.new("cake")]
guests = [Ara5793::Guest.new("Ana", 1, true), Ara5793::Guest.new("Bob", 1)]
moments = [Ara5793::Moment.new("19:00", "arrival"), Ara5793::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5793.tasks_done(tasks)}/#{tasks.size} (#{Ara5793.progress(Ara5793.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5793.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5793.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5793.budget_share(195.5, guests.size)}"
puts Ara5793.retrospective(moments, lang)
puts Ara5793.welcome("Allyson", lang)
