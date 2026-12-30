-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15495787, "Superheavy Samurai Prepped Defense", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, and if you do, it cannot be destroyed by battle or card effects this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
