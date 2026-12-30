-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44822037, "Angel Statue - Azurune", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as an Effect Monster (Fairy/LIGHT/Level 4/ATK 1800/DEF 1800).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:activate{ description = "You can destroy the monster that destroyed this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
