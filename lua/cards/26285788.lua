-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26285788, "Trial and Tribulation", function(c)
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Add 2 monsters from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "graveyard" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
