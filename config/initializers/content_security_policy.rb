# Content Security Policy: tells the browser which sources it is allowed to load.
# Blocks injected scripts from other sites even if something slips through.
Rails.application.configure do
  config.content_security_policy do |policy|
    policy.default_src     :self
    policy.font_src        :self, "https://fonts.gstatic.com"
    policy.img_src         :self, :data
    policy.object_src      :none
    policy.script_src      :self
    policy.style_src       :self, :unsafe_inline, "https://fonts.googleapis.com"
    policy.connect_src     :self
    policy.base_uri        :self
    policy.form_action     :self
    policy.frame_ancestors :none
  end

  # Lets Rails' own scripts (importmap, Turbo) run with a one-time code
  config.content_security_policy_nonce_generator = ->(request) { SecureRandom.base64(16) }
  config.content_security_policy_nonce_directives = %w[script-src]

  # Only report problems in development so live reload and the dev tools keep working
  config.content_security_policy_report_only = Rails.env.development?
end
