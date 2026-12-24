require "spec"
require "../src/ara4006"

describe Ara4006 do
  it "identifies itself in three languages" do
    Ara4006.summary("en").should contain("ARA 4006")
    Ara4006.summary("pt").should contain("ARA 4006")
    Ara4006.summary("es").should contain("ARA 4006")
  end

  it "has celebration ideas in EN, PT and ES" do
    Ara4006::IDEAS.size.should eq(4)
    Ara4006::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4006.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4006::Task.new("a", true), Ara4006::Task.new("b")]
    Ara4006.tasks_done(tasks).should eq(1)
    guests = [Ara4006::Guest.new("Ana", 1, true), Ara4006::Guest.new("Bob", 2)]
    Ara4006.confirmed_count(guests).should eq(1)
    Ara4006.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4006.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4006::Moment.new("20:00", "toast"), Ara4006::Moment.new("19:00", "arrival")]
    Ara4006.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4006.search_ideas("", "en").size.should eq(4)
    Ara4006.privacy_note("en").should contain("device")
    Ara4006.privacy_note("pt").should contain("aparelho")
    Ara4006.privacy_note("es").should contain("dispositivo")
  end
end
