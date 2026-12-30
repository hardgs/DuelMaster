-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15574615, "D.D. Jet Iron", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon those targets.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
