-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27104921, "Forge a New Future", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Level 4 or lower monster from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Send this card to the GY, and if you do, Special Summon 1 Link-4 monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
