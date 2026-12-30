-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51549976, "Final Inzektion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy all cards your opponent controls, also, during the Battle Phase of this turn", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
