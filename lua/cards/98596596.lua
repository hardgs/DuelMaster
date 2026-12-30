-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98596596, "Graveyard of Wandering Souls", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Fireball Token\" (Pyro/FIRE/Level 1/ATK 100/DEF 100).", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "FIRE", names = { "fireball token" }, level = 1, atk = 100, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
