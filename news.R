cat("news.R started\n", file = stderr())

library(httr2)



req <- request("https://newsapi.org/v2/everything") |>
  req_url_query(
    q = '`"data science"`',
    from = Sys.Date() - 1,
    pageSize = 10,
    apiKey = Sys.getenv("NEWS_API_KEY")
  )

cat("new request\n", file = stderr())
req_perform(req, path = paste0("data/", Sys.Date(), ".json"))
cat("request returned\n", file = stderr())
