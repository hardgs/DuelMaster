-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41858121, "Vylon Matter", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Return them to the Deck and apply 1 of these effects:", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
