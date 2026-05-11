require "rails_helper"

RSpec.describe "Lists", type: :request do
  let!(:list) { List.create!(name: "Shopping") }

  describe "GET /lists" do
    it "returns http success" do
      get lists_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /lists/:id" do
    it "returns http success" do
      get list_path(list)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "GET /lists/new" do
    it "returns http success" do
      get new_list_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /lists" do
    context "with valid params" do
      it "creates a list and redirects" do
        expect {
          post lists_path, params: { list: { name: "Work" } }
        }.to change(List, :count).by(1)
        expect(response).to redirect_to(list_path(List.last))
      end
    end

    context "with invalid params" do
      it "does not create a list and renders new" do
        expect {
          post lists_path, params: { list: { name: "" } }
        }.not_to change(List, :count)
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "GET /lists/:id/edit" do
    it "returns http success" do
      get edit_list_path(list)
      expect(response).to have_http_status(:ok)
    end
  end

  describe "PATCH /lists/:id" do
    context "with valid params" do
      it "updates the list and redirects" do
        patch list_path(list), params: { list: { name: "Updated" } }
        expect(list.reload.name).to eq("Updated")
        expect(response).to redirect_to(list_path(list))
      end
    end

    context "with invalid params" do
      it "does not update the list and renders edit" do
        patch list_path(list), params: { list: { name: "" } }
        expect(list.reload.name).to eq("Shopping")
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe "DELETE /lists/:id" do
    it "destroys the list and redirects" do
      expect {
        delete list_path(list)
      }.to change(List, :count).by(-1)
      expect(response).to redirect_to(lists_path)
    end
  end
end
