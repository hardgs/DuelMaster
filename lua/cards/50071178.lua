-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50071178, "King of Yamimado", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "any", faceUp = false }, n = { min = 1, max = 1 } }, { t = "selfLocation", where = "hand" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can destroy that monster.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
