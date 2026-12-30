-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73413514, "Neverending Nightmare Absorber", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon this card from your GY (if it was there when they activated) or hand (even if not), but destroy it during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
