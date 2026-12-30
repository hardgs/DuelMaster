-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67115133, "Radiant Typhoon Chant", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 4 or lower \"Radiant Typhoon\" monster from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "radiant typhoon" }, levelMax = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
