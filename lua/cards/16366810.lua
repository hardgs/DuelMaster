-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16366810, "Yellow Duston", function(c)
  c:trigger{ range = { "grave" }, description = "shuffle that target into the Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
