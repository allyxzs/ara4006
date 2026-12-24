# Command-line demo for ARA 4006 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4006"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4006.summary(lang)
puts Ara4006.privacy_note(lang)
puts
puts "== Ideas =="
Ara4006::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4006.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4006.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4006.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4006::Task.new("venue", true), Ara4006::Task.new("cake")]
guests = [Ara4006::Guest.new("Ana", 1, true), Ara4006::Guest.new("Bob", 1)]
moments = [Ara4006::Moment.new("19:00", "arrival"), Ara4006::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4006.tasks_done(tasks)}/#{tasks.size} (#{Ara4006.progress(Ara4006.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4006.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4006.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4006.budget_share(195.5, guests.size)}"
puts Ara4006.retrospective(moments, lang)
puts Ara4006.welcome("Allyson", lang)
