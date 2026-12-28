# Command-line demo for ARA 5795 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5795"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5795.summary(lang)
puts Ara5795.privacy_note(lang)
puts
puts "== Ideas =="
Ara5795::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5795.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5795.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5795.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5795::Task.new("venue", true), Ara5795::Task.new("cake")]
guests = [Ara5795::Guest.new("Ana", 1, true), Ara5795::Guest.new("Bob", 1)]
moments = [Ara5795::Moment.new("19:00", "arrival"), Ara5795::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5795.tasks_done(tasks)}/#{tasks.size} (#{Ara5795.progress(Ara5795.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5795.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5795.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5795.budget_share(195.5, guests.size)}"
puts Ara5795.retrospective(moments, lang)
puts Ara5795.welcome("Allyson", lang)
