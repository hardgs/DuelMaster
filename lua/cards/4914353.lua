-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4914353, "Space Insulator", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card to your zone that monster points to, but it cannot be used as Link Material", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
