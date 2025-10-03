class Avo::Resources::City < Avo::BaseResource
  self.title = :city
  self.includes = []
  self.model_class = "::City"
  # self.search = {
  #   query: -> { query.ransack(id_eq: params[:q], m: "or").result(distinct: false) }
  # }

  def fields
    field :id, as: :id, hide_on: [ :forms ]
    field :city, as: :text
    field :state, as: :text
    field :latitude, as: :number, hide_on: [ :forms ]
    field :longitude, as: :number, hide_on: [ :forms ]
  end
end
