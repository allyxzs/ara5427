require "spec"
require "../src/ara5427"

describe Ara5427 do
  it "identifies itself in three languages" do
    Ara5427.summary("en").should contain("ARA 5427")
    Ara5427.summary("pt").should contain("ARA 5427")
    Ara5427.summary("es").should contain("ARA 5427")
  end

  it "has ideas in EN, PT and ES" do
    Ara5427::IDEAS.size.should eq(4)
    Ara5427::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5427.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5427::Task.new("a", true), Ara5427::Task.new("b")]
    Ara5427.tasks_done(tasks).should eq(1)
    guests = [Ara5427::Guest.new("Ana", 1, true), Ara5427::Guest.new("Bob", 2)]
    Ara5427.confirmed_count(guests).should eq(1)
    Ara5427.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5427.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5427::Moment.new("20:00", "toast"), Ara5427::Moment.new("19:00", "arrival")]
    Ara5427.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5427.search_ideas("", "en").size.should eq(4)
    Ara5427.privacy_note("en").should contain("device")
    Ara5427.privacy_note("pt").should contain("aparelho")
    Ara5427.privacy_note("es").should contain("dispositivo")
  end
end
