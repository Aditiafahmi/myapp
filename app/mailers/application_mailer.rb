class ApplicationMailer < ActionMailer::Base
  default from: ENV['NEWSLETTER_SENDER_EMAIL']
  
  layout 'mailer'
end
