-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60292055, "Elphase", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it, but for the rest of this turn, its effects (if any) are negated and it cannot be used as Link Material.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Cyberse", levelMax = 4 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
