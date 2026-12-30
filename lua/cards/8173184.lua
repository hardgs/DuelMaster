-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8173184, "Repair Genex Controller", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Genex\" monster from your GY to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "genex" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
