require 'swagger_helper'

RSpec.describe 'API V1', type: :request do
  path '/api/v1/pets' do
    get 'Lista de mascotas del usuario' do
      tags 'Pets'
      produces 'application/json'

      response '200', 'mascotas encontradas' do
        schema type: :object,
               properties: {
                 data: {
                   type: :array,
                   items: { type: :object }
                 }
               }
        run_test!
      end
    end
  end

  path '/api/v1/pets/{id}' do
    parameter name: :id, in: :path, type: :string

    get 'Detalle de una mascota' do
      tags 'Pets'
      produces 'application/json'

      response '200', 'mascota encontrada' do
        schema type: :object
        run_test!
      end
    end
  end

  path '/api/v1/vaccines' do
    get 'Lista de vacunas' do
      tags 'Vaccines'
      produces 'application/json'

      response '200', 'vacunas encontradas' do
        schema type: :object
        run_test!
      end
    end
  end
end
