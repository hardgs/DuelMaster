-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72580321, "Block Golem", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon those targets, but their effects that activate on the field cannot be activated this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
