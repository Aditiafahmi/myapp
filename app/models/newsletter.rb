class Newsletter < ApplicationRecord
  validates :subject, :body, presence: true

  enum status: { pending: 0, queued: 1, sent: 2 }

  after_initialize :set_default_status, if: :new_record?

  def set_default_status
    self.status ||= :pending
  end
end