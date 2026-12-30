-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76232522, "Recovery Sorcerer", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon it, but it has its effects negated", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Cyberse", isLink = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
