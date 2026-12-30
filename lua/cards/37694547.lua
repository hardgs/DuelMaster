-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37694547, "Geartown", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"Ancient Gear\" monster from your hand, Deck, or Graveyard.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ancient gear" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
