-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94626050, "Fish Rain", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 3 or lower Fish, Sea Serpent, or Aqua-Type monster from your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = "banished" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Aqua", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
