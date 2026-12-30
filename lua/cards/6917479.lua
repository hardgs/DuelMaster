-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6917479, "Vampire Red Baron", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon them from the GYs to your field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
