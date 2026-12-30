-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84171830, "Domain of the True Monarchs", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "your opponent cannot Special Summon monsters from the Extra Deck.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "extra", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
end)
