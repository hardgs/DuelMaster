-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90616316, "The Fabled Peggulsus", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
