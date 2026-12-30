-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19743887, "VARefar, the Judge of Ball", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
