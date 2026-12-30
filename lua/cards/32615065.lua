-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32615065, "Shura the Combat Star", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Idaten the Conqueror Star\" from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "idaten the conqueror star" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
