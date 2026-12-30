-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25343280, "Spirit of the Pharaoh", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon up to 4 Level 2 or lower Zombie-Type Normal Monsters from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Zombie", levelMax = 2, isNormal = true }, n = { min = 0, max = 4 } }, pos = "attack" }) end }
end)
