-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62434031, "Sylvan Flowerknight", function(c)
  c:trigger{ range = { "monster" }, description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
