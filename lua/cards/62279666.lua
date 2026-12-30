-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62279666, "World Legacy's Corruption", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"World Legacy\" monster from your hand or Deck in Defense Position.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "world legacy" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
