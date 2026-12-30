-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52566270, "Epsilon The Magnet Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Magnet Warrior\" or \"Magna Warrior\" monster from your GY with a different name than the cards you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "magnet warrior" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
