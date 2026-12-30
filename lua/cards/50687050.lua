-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50687050, "Arktos XII - Chronochasm Vaylantz", function(c)
  c:ignition{ range = { "spell" }, description = "Special Summon this card to your Main Monster Zone in its same column.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
