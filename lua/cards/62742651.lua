-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62742651, "Armored Axon Kicker", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 monster from your Graveyard with ATK less than or equal to the damage you took.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
