# frozen_string_literal: true

class TodosController < ApplicationController
  def index
    @todos = Current.user.todos.order(created_at: :asc)
    @todo = Current.user.todos.build
  end

  def create
    @todo = Current.user.todos.build(todo_params)
    if @todo.save
      redirect_to root_path, notice: "Todo added."
    else
      @todos = Current.user.todos.order(created_at: :asc)
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @todo = Current.user.todos.find(params[:id])
    if @todo.update(todo_params)
      redirect_to root_path, notice: "Todo updated."
    else
      redirect_to root_path, alert: "Could not update todo."
    end
  end

  def destroy
    @todo = Current.user.todos.find(params[:id])
    @todo.destroy
    redirect_to root_path, notice: "Todo removed."
  end

  def toggle
    @todo = Current.user.todos.find(params[:id])
    @todo.update!(completed: !@todo.completed?)
    redirect_to root_path
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end
