# frozen_string_literal:true
OD2_USER_AGENT = "OregonDigital/2.0 (https://oregondigital.org; #{ENV.fetch('USER_AGENT_CONTACT_EMAIL', '')})".freeze

# ruby-rdf automatically sets the headers for the user agent itself.
# https://github.com/ruby-rdf/rdf/blob/3.3.2/lib/rdf/util/file.rb#L34-L36
# You could override it at individual calls or this adapter overrides it globally.
class OD2RdfHttpAdapter < RDF::Util::File::NetHttpAdapter
  def self.default_user_agent
    OD2_USER_AGENT
  end
end

RDF::Util::File.http_adapter = OD2RdfHttpAdapter
