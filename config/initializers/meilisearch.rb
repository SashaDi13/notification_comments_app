return if Rails.env.test?
return if ENV["MEILISEARCH_URL"].blank?

Meilisearch::Rails.configuration = {
  meilisearch_url: ENV.fetch("MEILISEARCH_URL"),
  meilisearch_api_key: ENV.fetch("MEILISEARCH_API_KEY")
}
