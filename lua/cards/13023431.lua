-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13023431, "Chevreuil, Hunting Scout of the Deep Forest", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 EARTH Warrior monster from your GY or banishment.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", attribute = "EARTH" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
