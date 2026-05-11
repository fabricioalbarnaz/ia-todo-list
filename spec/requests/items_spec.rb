require "rails_helper"

RSpec.describe "Items", type: :request do
  let!(:list) { List.create!(name: "Shopping") }
  let!(:item) { list.items.create!(title: "Milk", description: "2 liters") }

  describe "GET /lists/:list_id/items/new" do
    it "returns http success" do
      get new_list_item_path(list)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /lists/:list_id/items" do
    context "with valid params" do
      it "creates an item and redirects to the list" do
        expect {
          post list_items_path(list), params: { item: { title: "Eggs" } }
        }.to change(Item, :count).by(1)
        expect(response).to redirect_to(list_path(list))
      end
    end

    context "with invalid params" do
      it "does not create an item and renders new" do
        expect {
          post list_items_path(list), params: { item: { title: "" } }
        }.not_to change(Item, :count)
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "GET /lists/:list_id/items/:id/edit" do
    it "returns http success" do
      get edit_list_item_path(list, item)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "PATCH /lists/:list_id/items/:id" do
    context "with valid params" do
      it "updates the item and redirects to the list" do
        patch list_item_path(list, item), params: { item: { title: "Butter" } }
        expect(item.reload.title).to eq("Butter")
        expect(response).to redirect_to(list_path(list))
      end
    end

    context "with invalid params" do
      it "does not update the item and renders edit" do
        patch list_item_path(list, item), params: { item: { title: "" } }
        expect(item.reload.title).to eq("Milk")
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE /lists/:list_id/items/:id" do
    it "destroys the item and redirects to the list" do
      expect {
        delete list_item_path(list, item)
      }.to change(Item, :count).by(-1)
      expect(response).to redirect_to(list_path(list))
    end
  end

  describe "PATCH /lists/:list_id/items/:id/toggle" do
    it "toggles done from false to true" do
      patch toggle_list_item_path(list, item)
      expect(item.reload.done).to be true
    end

    it "toggles done from true to false" do
      item.update!(done: true)
      patch toggle_list_item_path(list, item)
      expect(item.reload.done).to be false
    end
  end
end
