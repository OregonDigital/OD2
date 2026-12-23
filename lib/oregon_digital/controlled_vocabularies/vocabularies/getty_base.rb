# frozen_string_literal: true

module OregonDigital
  module ControlledVocabularies::Vocabularies
    # Receives information pulled from the endpoint and can parse and generate queries
    class GettyBase
      def self.label(data)
        labels = find_all_labels(data)
        return if labels.blank?

        # Find an english label
        english_labels = select_english_label(labels)
        english_labels.count.positive? ? english_labels.first['content'] : labels.first['content']
      end

      def self.select_english_label(labels)
        labels.select do |label|
          label['language'].any? { |t| t['id'].in? %i[http://vocab.getty.edu/language/en http://vocab.getty.edu/language/en-us] } unless label['language'].blank?
        end
      end

      def self.find_all_labels(data)
        return [] if data.blank? || data.first['identified_by'].blank?

        # Find all possible labels
        data.first['identified_by'].select do |identifier|
          next if identifier['classified_as'].blank?

          identifier['classified_as'].any? do |classification|
            classification['id'] == 'http://vocab.getty.edu/aat/300404670'
          end
        end
      end

      def self.as_query(q)
        q + '.json'
      end
    end
  end
end
