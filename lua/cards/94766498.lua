-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94766498, "Chronomaly Aztec Mask Golem", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
