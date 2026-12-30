-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5592689, "Samsara Lotus", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card from your Graveyard in face-up Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
