-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95453143, "Hundred Eyes Dragon", function(c)
  c:trigger{ range = { "grave" }, description = "Add 1 \"Earthbound Immortal\" monster from your Deck to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "earthbound immortal" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
