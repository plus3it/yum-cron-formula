yum-cron:
  notify-channel: 'smtp'

  update-behavior:
    el7:
      update-profile: 'default'
      update-message: 'yes'
      update-staging: 'yes'
      update-apply: 'no'
      update-hosntame:
      update-emitters: 'stio,email'
      email-from: 'patch-alerts'
      smtp-relay: 'localhost'
      addr-recipient: 'monitor@xyzzy.us'

  smtp:
    addr-sender: 'patch-alerts'
    sasl-user: '<SES_SMTP_USERNAME>'
    sasl-passwd: '<SES_SMTP_PASSWORD>'
    smart-relay: 'email-smtp.us-west-2.amazonaws.com'
    smart-relay-port: '587'
