-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12197223, "Shiina, Twin Tempests of Celestial Thunder", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon this card from your hand, then apply the following effect based on what was activated.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
