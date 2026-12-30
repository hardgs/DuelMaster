-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51124303, "Nekroz Kaleidoscope", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Nekroz\" Spell from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "nekroz" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
