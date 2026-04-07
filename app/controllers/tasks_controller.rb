class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def show
  @task = Task.find(params[:id])
  end

  def new
  @task = Task.new # Wir erstellen ein leeres Objekt für das Formular
  end

  def create
  @task = Task.new(task_params)
  @task.save
  # Nach dem Speichern schicken wir den User zurück zur Liste
  redirect_to tasks_path
  end

private

  def task_params
    params.require(:task).permit(:title, :details)
  end
end
