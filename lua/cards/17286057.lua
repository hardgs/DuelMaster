-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17286057, "Helios Trice Megistus", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card by Tributing 1 \"Helios Duo Megistus\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
