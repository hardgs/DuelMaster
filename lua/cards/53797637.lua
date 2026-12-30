-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53797637, "Burner, Dragon Ruler of Sparks", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Blaster, Dragon Ruler of Infernos\" from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "blaster, dragon ruler of infernos" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
