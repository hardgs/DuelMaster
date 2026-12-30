-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93377803, "Solitary Sword of Poison", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "send this card to the GY.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
