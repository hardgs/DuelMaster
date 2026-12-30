-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79868386, "Fist of Fate", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effects of 1 Effect Monster your opponent controls", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "obelisk the tormentor" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
