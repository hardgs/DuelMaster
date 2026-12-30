-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37169670, "Hyper Psychic Blaster/Assault Mode", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Hyper Psychic Blaster\" from your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Psychic", names = { "hyper psychic blaster" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
