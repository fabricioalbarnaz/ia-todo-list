require "rails_helper"

RSpec.describe List, type: :model do
  describe "validations" do
    it "is valid with a name" do
      expect(List.new(name: "Groceries")).to be_valid
    end

    it "is invalid without a name" do
      expect(List.new(name: nil)).not_to be_valid
    end

    it "is invalid with a blank name" do
      expect(List.new(name: "")).not_to be_valid
    end
  end

  describe "associations" do
    it "destroys associated items when deleted" do
      list = List.create!(name: "Shopping")
      list.items.create!(title: "Milk")
      expect { list.destroy }.to change(Item, :count).by(-1)
    end
  end
end
