-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50684552, "Wonder Garage", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you can Special Summon 1 Level 4 or lower Machine-Type \"roid\" monster from your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Machine", names = { "roid" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
