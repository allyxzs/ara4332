# Command-line demo for ARA 4332 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4332"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4332.summary(lang)
puts Ara4332.privacy_note(lang)
puts
puts "== Ideas =="
Ara4332::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4332.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4332.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4332.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4332::Task.new("venue", true), Ara4332::Task.new("cake")]
guests = [Ara4332::Guest.new("Ana", 1, true), Ara4332::Guest.new("Bob", 1)]
moments = [Ara4332::Moment.new("19:00", "arrival"), Ara4332::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4332.tasks_done(tasks)}/#{tasks.size} (#{Ara4332.progress(Ara4332.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4332.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4332.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4332.budget_share(195.5, guests.size)}"
puts Ara4332.retrospective(moments, lang)
puts Ara4332.welcome("Allyson", lang)
