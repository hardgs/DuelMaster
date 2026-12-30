-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50277973, "Swamp Mirrorer", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as a Normal Monster (Level 4/ATK 1800/DEF 1000) with that Type and Attribute.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
