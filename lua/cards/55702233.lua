-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55702233, "Ret-time Reviver Emit-ter", function(c)
  c:ignition{ range = { "hand" }, description = "change them to face-down Defense Position, and if you do, Special Summon this card, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
