-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4215636, "Shrine of Mist Valley", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 Level 3 or lower WIND monster from your hand or Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "WIND", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "permanent" }) end }
end)
