# Command-line demo for ARA 4099 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4099"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4099.summary(lang)
puts Ara4099.privacy_note(lang)
puts
puts "== Ideas =="
Ara4099::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4099.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4099.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4099.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4099::Task.new("venue", true), Ara4099::Task.new("cake")]
guests = [Ara4099::Guest.new("Ana", 1, true), Ara4099::Guest.new("Bob", 1)]
moments = [Ara4099::Moment.new("19:00", "arrival"), Ara4099::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4099.tasks_done(tasks)}/#{tasks.size} (#{Ara4099.progress(Ara4099.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4099.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4099.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4099.budget_share(195.5, guests.size)}"
puts Ara4099.retrospective(moments, lang)
puts Ara4099.welcome("Allyson", lang)
