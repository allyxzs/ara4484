# Command-line demo for ARA 4484 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4484"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4484.summary(lang)
puts Ara4484.privacy_note(lang)
puts
puts "== Ideas =="
Ara4484::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4484.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4484.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4484.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4484::Task.new("venue", true), Ara4484::Task.new("cake")]
guests = [Ara4484::Guest.new("Ana", 1, true), Ara4484::Guest.new("Bob", 1)]
moments = [Ara4484::Moment.new("19:00", "arrival"), Ara4484::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4484.tasks_done(tasks)}/#{tasks.size} (#{Ara4484.progress(Ara4484.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4484.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4484.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4484.budget_share(195.5, guests.size)}"
puts Ara4484.retrospective(moments, lang)
puts Ara4484.welcome("Allyson", lang)
