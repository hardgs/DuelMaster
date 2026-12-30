-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34796454, "Triple Star Trion", function(c)
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
