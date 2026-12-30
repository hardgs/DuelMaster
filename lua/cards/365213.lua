-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(365213, "Arrive in Light", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
