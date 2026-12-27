# Command-line demo for ARA 5487 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5487"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5487.summary(lang)
puts Ara5487.privacy_note(lang)
puts
puts "== Ideas =="
Ara5487::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5487.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5487.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5487.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5487::Task.new("venue", true), Ara5487::Task.new("cake")]
guests = [Ara5487::Guest.new("Ana", 1, true), Ara5487::Guest.new("Bob", 1)]
moments = [Ara5487::Moment.new("19:00", "arrival"), Ara5487::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5487.tasks_done(tasks)}/#{tasks.size} (#{Ara5487.progress(Ara5487.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5487.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5487.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5487.budget_share(195.5, guests.size)}"
puts Ara5487.retrospective(moments, lang)
puts Ara5487.welcome("Allyson", lang)
