-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25988873, "Dragunity Partisan", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Winged Beast-Type \"Dragunity\" monster from your hand, then equip it with this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Beast", names = { "dragunity" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
