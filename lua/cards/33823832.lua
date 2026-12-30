-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33823832, "Performapal Fire Mufflerlion", function(c)
  c:ignition{ range = { "spell" }, description = "You can Special Summon this card from your Pendulum Zone.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
