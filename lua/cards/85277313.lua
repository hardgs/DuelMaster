-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85277313, "Signs of the Tistina", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as an Effect Monster (Aqua/LIGHT/Level 10/ATK 0/DEF 0) with the following effect (this card is also still a Trap).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, description = "destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:quick{ range = { "monster" }, description = "destroy that target.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
