-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35262428, "Wiseman's Chalice", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
