-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11682713, "Sylvan Bladefender", function(c)
  c:trigger{ range = { "grave" }, description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
