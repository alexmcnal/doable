class BucketMember < ApplicationRecord
  belongs_to :member
  belongs_to :bucket
end
