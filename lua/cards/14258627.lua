-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14258627, "Gaia Plate the Earth Giant", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card by removing from play any 2 Rock-Type monsters in your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
