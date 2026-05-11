require "rails_helper"

RSpec.describe Item, type: :model do
  let(:list) { List.create!(name: "Shopping") }

  describe "validations" do
    it "is valid with a title" do
      expect(list.items.build(title: "Milk")).to be_valid
    end

    it "is invalid without a title" do
      expect(list.items.build(title: nil)).not_to be_valid
    end

    it "is invalid with a blank title" do
      expect(list.items.build(title: "")).not_to be_valid
    end
  end

  describe "defaults" do
    it "defaults done to false" do
      item = list.items.create!(title: "Milk")
      expect(item.done).to be false
    end
  end

  describe "associations" do
    it "belongs to a list" do
      item = list.items.create!(title: "Milk")
      expect(item.list).to eq(list)
    end
  end
end
