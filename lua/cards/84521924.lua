-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84521924, "GranSolfachord Coolia", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Special Summon 1 \"Solfachord\" card with an odd Pendulum Scale from your Pendulum Zone to your zone this card points to", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "field", who = "me", kind = "any", names = { "solfachord" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "negate", destroy = false }) end }
end)
