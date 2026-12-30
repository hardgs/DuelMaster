-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5672432, "Performapal Revival", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Performapal\" monster from your hand or Graveyard.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "performapal" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
