-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70088809, "Fydraulis Harmonia", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 monster your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
