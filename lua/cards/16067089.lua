-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16067089, "Rise of the Snake Deity", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Vennominaga the Deity of Poisonous Snakes\" from your hand or Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "vennominaga the deity of poisonous snakes" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
