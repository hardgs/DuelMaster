-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55063751, "Gameciel, the Sea Turtle Kaiju", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) to your opponent's field in Attack Position, by Tributing 1 monster they control.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card (from your hand) in Attack Position.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", names = { "kaiju" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "negate the activation", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
