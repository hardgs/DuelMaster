-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61052897, "R-Genex Turing", function(c)
  c:quick{ range = { "monster" }, description = "You can Special Summon this card from your hand, then, immediately after this effect resolves", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
