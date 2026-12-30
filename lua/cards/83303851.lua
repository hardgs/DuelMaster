-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83303851, "D/D/D Chaos King Apocalypse", function(c)
  c:ignition{ range = { "spell" }, description = "Special Summon this card from your Pendulum Zone.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
