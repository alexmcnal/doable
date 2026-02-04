class Project < ApplicationRecord
  include ActionView::RecordIdentifier

  validates :name, presence: :true # to change the error message replace true/false with { message: "..."}
  has_many :todos, dependent: :destroy
  belongs_to :bucket
  after_create :broadcast_message
  after_update_commit :broadcast_replace

  # def broadcast_update
  #   broadcast_replace
  #   # broadcast_replace_to(
  #   #  [ self, "update" ],
  #   #  target: dom_id(self),
  #   #  partial: "projects/project",
  #   #  locals: { project: self }
  #   # )
  # end

  def broadcast_message
    broadcast_append_to(
      [ "projects" ],
      target: "projects",
      partial: "projects/project",
      locals: { project: self }
    )
  end
end
