-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18591904, "Final Destiny", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 5 cards from your hand.", operation = function(g) kit.op(g, { op = "discard", n = 5, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
