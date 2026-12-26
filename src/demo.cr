# Command-line demo for ARA 4429 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4429"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4429.summary(lang)
puts Ara4429.privacy_note(lang)
puts
puts "== Ideas =="
Ara4429::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4429.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4429.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4429.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4429::Task.new("venue", true), Ara4429::Task.new("cake")]
guests = [Ara4429::Guest.new("Ana", 1, true), Ara4429::Guest.new("Bob", 1)]
moments = [Ara4429::Moment.new("19:00", "arrival"), Ara4429::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4429.tasks_done(tasks)}/#{tasks.size} (#{Ara4429.progress(Ara4429.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4429.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4429.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4429.budget_share(195.5, guests.size)}"
puts Ara4429.retrospective(moments, lang)
puts Ara4429.welcome("Allyson", lang)
