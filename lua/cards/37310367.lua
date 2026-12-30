-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37310367, "Lockout Gardna", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in Attack Position, and if you do, it cannot be destroyed by battle this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can negate the effects of both that Cyberse monster you control and that opponent's monster until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
