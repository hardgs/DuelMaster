-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35311929, "Fengli the Soldrapom", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card, then, if you control another Plant monster", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
