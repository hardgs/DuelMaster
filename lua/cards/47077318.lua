-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47077318, "Sylvan Mikorange", function(c)
  c:trigger{ range = { "grave" }, description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
