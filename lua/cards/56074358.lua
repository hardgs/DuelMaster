-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56074358, "Morphtronic Map", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 \"Morphtronic\" monster from your Graveyard.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "morphtronic" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
