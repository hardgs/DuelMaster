-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43959432, "Metamorphortress", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as an Effect Monster (Rock-Type/EARTH/Level 4/ATK 1000/DEF 1000)", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
