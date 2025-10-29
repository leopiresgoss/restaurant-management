class DataImportsController < ApplicationController
  def create
    @data_import = DataImport.new(data_import_params)

    if @data_import.save
      file = @data_import.file.download
      importer = RestaurantDataImport.new(file, data_import_id: @data_import.id)
      importer.import

      render json: { menu_items: importer.menu_items_results }, status: :created
    else
      render json: { errors: @data_import.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def data_import_params
    params.require(:data_import).permit(:file)
  end
end
