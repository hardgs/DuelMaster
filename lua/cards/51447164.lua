-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51447164, "T.G. Blade Blaster", function(c)
  c:quick{ range = { "monster" }, description = "You can send 1 card from your hand to the Graveyard;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "negate", destroy = false }) end }
  c:quick{ range = { "monster" }, description = "Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
