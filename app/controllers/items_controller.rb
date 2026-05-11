class ItemsController < ApplicationController
  before_action :set_list
  before_action :set_item, only: %i[edit update destroy toggle]

  def new
    @item = @list.items.build
  end

  def create
    @item = @list.items.build(item_params)
    if @item.save
      redirect_to @list, notice: "Item was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @item.update(item_params)
      redirect_to @list, notice: "Item was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @item.destroy
    redirect_to @list, notice: "Item was successfully deleted."
  end

  def toggle
    @item.update!(done: !@item.done)
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @list }
    end
  end

  private

  def set_list
    @list = List.find(params[:list_id])
  end

  def set_item
    @item = @list.items.find(params[:id])
  end

  def item_params
    params.require(:item).permit(:title, :description, :done)
  end
end
