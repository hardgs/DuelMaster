-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(652362, "Alien Ammonite", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower \"Alien\" monster from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "alien" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
