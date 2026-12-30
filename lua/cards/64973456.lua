-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64973456, "Viper's Rebirth", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
