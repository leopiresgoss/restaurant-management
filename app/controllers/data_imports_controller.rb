class DataImportsController < ApplicationController
  def create
    @data_import = DataImport.new(data_import_params)

    if @data_import.save
      render json: { message: "Data import created successfully" }, status: :created
    else
      render json: { errors: @data_import.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def data_import_params
    params.require(:data_import).permit(:file)
  end
end
