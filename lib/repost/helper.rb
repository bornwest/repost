module Repost
  module Helper
    def repost(url, params: {}, options: {})
      status = options.delete(:status) || :ok
      authenticity_token = if ['auto', :auto].include?(options[:authenticity_token])
                            form_authenticity_token
                          else
                            options[:authenticity_token]
                          end
      autosubmit_nonce = if respond_to?(:content_security_policy_nonce)
                          content_security_policy_nonce
                        else
                          options[:autosubmit_nonce]
                        end

      html_payload = Repost::Senpai.perform(
        url,
        params: params,
        options: options.merge({
                                authenticity_token: authenticity_token,
                                autosubmit_nonce: autosubmit_nonce
                              }.compact)
      )

      render html: html_payload.html_safe, status: status
    end

    alias :redirect_post :repost
  end
end
