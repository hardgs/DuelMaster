-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69680031, "Dogmatika Fleurdelis, the Knighted", function(c)
  c:quick{ range = { "monster" }, description = "You can Special Summon this card from your hand, then, if you control another \"Dogmatika\" monster", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can negate the effects of 1 face-up monster on the field, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
