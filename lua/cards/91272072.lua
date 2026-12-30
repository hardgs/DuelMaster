-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91272072, "Trickstar Band Sweet Guitar", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Trickstar\" monster from your GY to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "trickstar" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
