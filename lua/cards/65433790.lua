-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65433790, "Battle Royal Mode - Joining", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 4 or lower monster from your hand or Deck, but lose 2000 LP.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
