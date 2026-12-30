-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18828179, "Cranium Fish", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card by Tributing 1 \"Ocean's Keeper\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
