-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100465016, "White Nightmare", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 WATER monster from your GY in Defense Position, and if you do, it is treated as a Tuner.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", attribute = "WATER", typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
