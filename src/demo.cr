# Command-line demo for ARA 5606 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5606"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5606.summary(lang)
puts Ara5606.privacy_note(lang)
puts
puts "== Ideas =="
Ara5606::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5606.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5606.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5606.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5606::Task.new("venue", true), Ara5606::Task.new("cake")]
guests = [Ara5606::Guest.new("Ana", 1, true), Ara5606::Guest.new("Bob", 1)]
moments = [Ara5606::Moment.new("19:00", "arrival"), Ara5606::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5606.tasks_done(tasks)}/#{tasks.size} (#{Ara5606.progress(Ara5606.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5606.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5606.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5606.budget_share(195.5, guests.size)}"
puts Ara5606.retrospective(moments, lang)
puts Ara5606.welcome("Allyson", lang)
