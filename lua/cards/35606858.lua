-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35606858, "Masterking Archfiend", function(c)
  c:ignition{ range = { "monster" }, description = "Add it to your hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
