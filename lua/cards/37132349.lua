-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37132349, "Ojama Red", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 4 \"Ojama\" monsters from your hand in Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "attack", names = { "ojama" } }, n = { min = 0, max = 4 } }, pos = "attack" }) end }
end)
