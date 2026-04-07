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

  def edit
    @task = Task.find(params[:id])
  end

  def update
    @task = Task.find(params[:id])
    @task.update(task_params) # Wir nutzen wieder unsere "Strong Params" von vorhin!
    redirect_to task_path(@task) # Schicke den User zur Detailseite der Aufgabe
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
    redirect_to tasks_path, status: :see_other # Wichtig für moderne Rails-Versionen (Turbo)
  end

private

  def task_params
    params.require(:task).permit(:title, :details, :completed)
  end
end
