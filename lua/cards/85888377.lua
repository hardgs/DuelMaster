-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85888377, "Apophis the Swamp Deity", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card as a Normal Monster (Reptile/EARTH/Level 6/ATK 2000/DEF 2200) (this card is also still a Trap), then", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:activate{ description = "you can negate the effects of face-up cards your opponent controls, up to the number of other Continuous Traps you control, until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
