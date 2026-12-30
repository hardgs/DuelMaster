-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15001619, "Puppet Queen", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 7 EARTH Warrior monster from your hand or GY, and if you Special Summoned \"Puppet King\" by this effect, all EARTH Warrior monsters you currently control gain 1000 ATK until the end of the next turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior", attribute = "EARTH", names = { "puppet king" }, level = 7 }, n = { min = 1, max = 99, all = true } }, pos = "attack" }) end }
end)
