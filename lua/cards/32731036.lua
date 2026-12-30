-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32731036, "The Bystial Lubellion", function(c)
  c:ignition{ range = { "monster" }, description = "You can send this card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "sendSelfGrave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "bystial" }, exclude = "the bystial lubellion" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
