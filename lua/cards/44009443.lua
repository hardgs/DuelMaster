-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44009443, "Orbital Hydralander", function(c)
  c:quick{ range = { "monster" }, description = "You can send the top 3 cards of your Deck to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
