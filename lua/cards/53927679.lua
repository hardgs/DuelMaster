-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53927679, "Fire Trooper", function(c)
  c:ignition{ range = { "monster" }, description = "you can send it to the Graveyard to inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
