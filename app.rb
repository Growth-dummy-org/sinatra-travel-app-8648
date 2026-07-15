# Ruby Sinatra travel app (build variant 5)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-travel-123"

ITEMS = []

get "/travels" do
  ITEMS.join("\n")
end

post "/travels" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
