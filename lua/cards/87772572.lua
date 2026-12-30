-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87772572, "Quantum Cat", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as a Normal Monster (Level 4/ATK 0/DEF 2200) with that Type and Attribute.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
