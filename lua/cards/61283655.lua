-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61283655, "Trickstar Candina", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Trickstar\" card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "trickstar" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "inflict 200 damage to them immediately after it resolves.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
